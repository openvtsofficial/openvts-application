import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../core/access/workspace_scope_provider.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../core/providers/core_providers.dart';
import '../../../core/utils/date_time_formatter.dart';
import '../../../shared/helpers/widget_localizations.dart';
import '../../../shared/models/vehicle_camera.dart';
import '../../../shared/widgets/open_vts_date_time_range_selector.dart';
import '../../../shared/widgets/open_vts_page_scaffold.dart';
import '../models/video_replay.dart';
import '../services/live_video_service.dart';
import 'live_video_document.dart';

/// No viewer or camera traffic is created while scrolling a vehicle list.
class VehicleCameras extends StatelessWidget {
  const VehicleCameras(
      {required this.vehicleId,
      required this.channels,
      this.iconOnly = false,
      this.replay = false,
      this.onOpening,
      super.key});
  final bool iconOnly;
  final bool replay;
  final VoidCallback? onOpening;
  final String vehicleId;
  final List<VehicleCamera> channels;
  @override
  Widget build(BuildContext context) {
    final id = int.tryParse(vehicleId);
    if (channels.isEmpty ||
        id == null ||
        id <= 0 ||
        kIsWeb ||
        !{TargetPlatform.android, TargetPlatform.iOS}
            .contains(defaultTargetPlatform)) {
      return const SizedBox.shrink();
    }
    final l = context.widgetL10n;
    Future<void> open() async {
      final container = ProviderScope.containerOf(context, listen: false);
      final scope = container.read(workspaceDataScopeProvider);
      onOpening?.call();
      final channel = channels.length == 1
          ? channels.first
          : await showModalBottomSheet<VehicleCamera>(
              context: context,
              useSafeArea: true,
              builder: (ctx) => SafeArea(
                  child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: channels.length,
                      itemBuilder: (ctx, i) {
                        final item = channels[i];
                        return ListTile(
                            leading: const Icon(Icons.videocam_outlined),
                            title: Text(item.name.isEmpty
                                ? '${l.cameraChannel} ${item.number}'
                                : item.name),
                            onTap: () => Navigator.pop(ctx, item));
                      })));
      if (!context.mounted ||
          channel == null ||
          scope != container.read(workspaceDataScopeProvider)) {
        return;
      }
      await Navigator.of(context).push(MaterialPageRoute<void>(
          builder: (ctx) => Consumer(builder: (ctx, ref, _) {
                final same = ref.watch(workspaceDataScopeProvider) == scope;
                if (!same) {
                  return OpenVtsPageScaffold(
                      title: l.cameraLive,
                      body: Center(child: Text(l.cameraFailed)));
                }
                final client = ref.watch(apiClientProvider);
                return _Viewer(
                    id, channel, channels, replay, LiveVideoService(client),
                    key: ObjectKey(client));
              })));
    }

    if (iconOnly) {
      return IconButton(
        key: ValueKey(replay ? 'map-dashcam-replay' : 'map-dashcam'),
        style: IconButton.styleFrom(minimumSize: const Size.square(48)),
        tooltip: replay ? l.cameraReplay : l.cameraLive,
        icon: Icon(
            replay ? Icons.video_library_outlined : Icons.videocam_outlined),
        onPressed: open,
      );
    }
    return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: OutlinedButton.icon(
            icon: const Icon(Icons.videocam_outlined),
            label: Text('${l.cameraLive} · ${channels.length}'),
            onPressed: open));
  }
}

class _Viewer extends ConsumerStatefulWidget {
  const _Viewer(
      this.vehicle, this.initial, this.channels, this.replay, this.service,
      {super.key});
  final int vehicle;
  final VehicleCamera initial;
  final List<VehicleCamera> channels;
  final bool replay;
  final LiveVideoService service;
  @override
  ConsumerState<_Viewer> createState() => _ViewerState();
}

enum _State {
  connecting,
  playing,
  paused,
  background,
  ended,
  failed,
  busy,
  unavailable
}

class _ViewerState extends ConsumerState<_Viewer> with WidgetsBindingObserver {
  late final _lease = VideoViewerLease(widget.service);
  late VehicleCamera _channel = widget.initial;
  VideoReplay? _replay;
  VideoWindow? _window;
  WebViewController? _web;
  LiveVideoSession? _session;
  Timer? _deadline, _renewal;
  final _clock = Stopwatch()..start();
  int _generation = 0, _nextSeek = 0;
  int? _lastFrame, _drag;
  bool _sent = false, _working = false, _full = false;
  bool _qualityPinned = false, _pauseOnFrame = false;
  _State _state = _State.connecting;
  bool _current(int version) => mounted && _generation == version;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (widget.replay) _replay = _recent();
    unawaited(_start());
  }

  VideoReplay _recent() =>
      VideoReplay.recent(DateTime.now(), hd: _channel.isTeltonika);

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _release();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if ((state == AppLifecycleState.paused ||
            state == AppLifecycleState.hidden ||
            state == AppLifecycleState.detached) &&
        (_web != null || _state == _State.connecting)) {
      _stop(_State.background);
    }
  }

  void _release() {
    _generation++;
    _deadline?.cancel();
    _renewal?.cancel();
    final old = _web;
    _session = null;
    _window = null;
    _web = null;
    _sent = _working = _pauseOnFrame = false;
    _lastFrame = _drag = null;
    if (old != null) {
      unawaited(old.runJavaScript('release()').catchError((Object _) {}));
    }
    unawaited(_lease.release());
  }

  void _stop(_State state) {
    _release();
    setState(() => _state = state);
  }

  void _fail(int version, [Object? error]) {
    if (!_current(version)) return;
    final code = error == null ? null : ErrorMapper.from(error).code;
    if (kDebugMode) {
      debugPrint(
          '[dashcam] viewer stopped: ${code ?? error?.runtimeType ?? "media"}');
    }
    _stop(code == '409'
        ? _State.busy
        : _replay != null && (error == null || code == '404' || code == '503')
            ? _State.unavailable
            : _State.failed);
  }

  void _watch(int version, int seconds) {
    _deadline?.cancel();
    _deadline = Timer(Duration(seconds: seconds), () => _fail(version));
  }

  Future<void> _start() async {
    _release();
    final version = _generation;
    setState(() {
      _state = _State.connecting;
      if (_replay?.ended == true) _replay = _replay!.at(0);
    });
    _watch(version, 65);
    try {
      final controller = WebViewController();
      await controller.setJavaScriptMode(JavaScriptMode.unrestricted);
      await controller.setNavigationDelegate(NavigationDelegate(
          onNavigationRequest: (request) => request.url == 'about:blank' ||
                  request.url.startsWith('data:text/html')
              ? NavigationDecision.navigate
              : NavigationDecision.prevent));
      await controller.addJavaScriptChannel('OpenVtsCamera',
          onMessageReceived: (message) =>
              unawaited(_handle(version, message.message)));
      if (!_current(version)) return;
      setState(() => _web = controller);
      await controller.loadHtmlString(liveCameraDocument);
    } catch (error) {
      _fail(version, error);
    }
  }

  Future<void> _handle(int version, String text) async {
    if (!_current(version) || text.length > 163840) return;
    try {
      final message = jsonDecode(text) as Map;
      switch (message['kind']) {
        case 'failed':
          _fail(version);
          return;
        case 'frames':
          if (_session != null && !_working && _state != _State.paused) {
            _frames(version, message);
          }
          return;
        case 'offer':
          if (_sent) return;
          _sent = true;
          final opened = await _open(version, message['sdp'] as String);
          if (!_current(version) || opened == null) return;
          _session = opened;
          _window = opened.window;
          _nextSeek = _clock.elapsedMilliseconds + 2100;
          _watch(version, 30);
          await _web!.runJavaScript('answer(${jsonEncode(opened.answer)})');
          if (_current(version)) _renew(version, opened);
      }
    } catch (error) {
      _fail(version, error);
    }
  }

  Future<LiveVideoSession?> _open(int version, String offer) async {
    final selection = _replay;
    Future<LiveVideoSession?> request() =>
        _lease.open(widget.vehicle, _channel.number, offer, replay: _replay);
    try {
      return await request();
    } catch (error) {
      if (!_current(version)) return null;
      // KeepCam and ProCam may store just one of the two encodings.
      // Only retry an explicit empty recording. Never retry a permissions
      // failure, a busy camera or a generic 404 as another quality.
      if (selection == null ||
          !_channel.isTeltonika ||
          _qualityPinned ||
          !widget.service.emptyRecording(error)) {
        rethrow;
      }
      setState(
          () => _replay = selection.at(selection.offset, hd: !selection.hd));
      return request();
    }
  }

  void _renew(int version, LiveVideoSession active) {
    _renewal = Timer(const Duration(seconds: 30), () async {
      if (!_current(version)) return;
      try {
        await widget.service.renew(active);
        if (_current(version)) {
          if (kDebugMode) debugPrint('[dashcam] lease renewed');
          _renew(version, active);
        }
      } catch (error) {
        _fail(version, error);
      }
    });
  }

  // Advance only while new frames are being rendered. Buffering, background
  // time and manual pauses must not consume the selected device recording.
  void _frames(int version, Map message) {
    final now = _clock.elapsedMilliseconds;
    final elapsed = _lastFrame == null ? 0 : (now - _lastFrame!).clamp(0, 1100);
    _lastFrame = now;
    _watch(version, 15);
    if (_state != _State.playing && kDebugMode) {
      debugPrint(
          '[dashcam] ${_replay == null ? "live" : "replay"} ch=${_channel.number} '
          '${message["width"]}x${message["height"]} frames=${message["count"]}');
    }
    final replay = _replay;
    if (replay == null) {
      if (_state != _State.playing) setState(() => _state = _State.playing);
      return;
    }
    final advanced = replay.at(replay.offset + elapsed * replay.speed);
    setState(() {
      _state = _State.playing;
      _replay = advanced;
    });
    if (advanced.ended) {
      _stop(_State.ended);
    } else if (_pauseOnFrame) {
      _pauseOnFrame = false;
      unawaited(_pause());
    } else if (_drag == null &&
        now >= _nextSeek &&
        _window!.needsNext(advanced)) {
      unawaited(_seek(advanced, force: false));
    }
  }

  Future<void> _pause() async {
    final session = _session;
    if (session == null || _working) return;
    final version = _generation;
    _working = true;
    _deadline?.cancel();
    setState(() => _state = _State.paused);
    try {
      await _web!.runJavaScript('pauseVideo()');
      if (!_current(version)) return;
      await widget.service.pause(session);
      if (_current(version)) setState(() => _working = false);
    } catch (error) {
      _fail(version, error);
    }
  }

  Future<void> _seek(VideoReplay target,
      {bool force = true, bool resume = false}) async {
    if (_working) return;
    final session = _session;
    final version = _generation;
    final wasPaused = _state == _State.paused;
    _drag = null;
    _replay = target;
    if (session == null || target.ended) {
      if (target.ended) {
        _stop(_State.ended);
      } else {
        await _start();
      }
      return;
    }
    setState(() {
      _working = true;
      if (force) _state = _State.connecting;
    });
    _watch(version, 65);
    try {
      // V2 enforces a minimum interval between device window commands.
      final remaining = _nextSeek - _clock.elapsedMilliseconds;
      if (remaining > 0) {
        await Future<void>.delayed(Duration(milliseconds: remaining));
      }
      if (!_current(version)) return;
      final next = resume
          ? await widget.service.resume(session, target)
          : await widget.service.seek(session, target, force: force);
      if (!_current(version)) return;
      _window = next;
      _nextSeek = _clock.elapsedMilliseconds + 2100;
      _lastFrame = null;
      if (kDebugMode) {
        debugPrint(
            '[dashcam] replay window ready, speed=${target.speed}, manual=$force');
      }
      _pauseOnFrame = wasPaused && !resume;
      if (wasPaused) await _web!.runJavaScript('playVideo()');
      if (!_current(version)) return;
      setState(() => _working = false);
      _watch(version, 20);
    } catch (error) {
      _fail(version, error);
    }
  }

  Future<void> _range() async {
    final version = _generation;
    final l = context.widgetL10n;
    final range = _replay!;
    final now = DateTime.now();
    final result = await OpenVtsDateTimeRangeSelector.show(
      context: context,
      title: l.cameraReplay,
      dateTimeEnabled: true,
      lastDate: now,
      now: now,
      initialValue: OpenVtsDateTimeRange(start: range.from, end: range.to),
      rangeValidator: (value) => value.isComplete &&
              !value.end!.isAfter(now) &&
              VideoReplay.validRange(value.start!, value.end!)
          ? null
          : l.cameraRange,
    );
    if (!mounted ||
        result == null ||
        !result.isComplete ||
        _replay == null ||
        (version != _generation && _state == _State.background)) {
      return;
    }
    _replay = VideoReplay(result.start!, result.end!,
        speed: range.speed, hd: range.hd);
    await _start();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.widgetL10n;
    final replay = _replay;
    final scheme = Theme.of(context).colorScheme;
    String label(VehicleCamera c) =>
        c.name.isEmpty ? '${l.cameraChannel} ${c.number}' : c.name;
    return PopScope(
      canPop: !_full,
      onPopInvokedWithResult: (popped, _) {
        if (!popped && _full) setState(() => _full = false);
      },
      child: Scaffold(
        backgroundColor: _full ? Colors.black : scheme.surface,
        appBar: _full
            ? null
            : AppBar(
                title: Text(label(_channel),
                    maxLines: 1, overflow: TextOverflow.ellipsis),
                actions: [
                  if (widget.channels.length > 1)
                    PopupMenuButton<VehicleCamera>(
                      tooltip: l.cameraChannel,
                      icon: const Icon(Icons.cameraswitch_outlined),
                      initialValue: _channel,
                      onSelected: (value) {
                        if (value == _channel) return;
                        _channel = value;
                        unawaited(_start());
                      },
                      itemBuilder: (_) => [
                        for (final camera in widget.channels)
                          PopupMenuItem(
                              value: camera, child: Text(label(camera))),
                      ],
                    ),
                ],
              ),
        body: SafeArea(child: LayoutBuilder(builder: (context, bounds) {
          final compact = bounds.maxHeight < 390;
          return Column(children: [
            Offstage(
                offstage: _full,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                      12, compact ? 0 : 8, 12, compact ? 4 : 12),
                  child: SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<bool>(
                        showSelectedIcon: false,
                        segments: [
                          ButtonSegment(
                              value: false,
                              icon: const Icon(Icons.videocam_outlined),
                              label: Text(l.cameraLive,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis)),
                          ButtonSegment(
                              value: true,
                              icon: const Icon(Icons.video_library_outlined),
                              label: Text(l.cameraReplay,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis)),
                        ],
                        selected: {replay != null},
                        onSelectionChanged: (choice) {
                          _qualityPinned = false;
                          _replay = choice.single ? _recent() : null;
                          unawaited(_start());
                        },
                      )),
                )),
            Expanded(child: _surface()),
            if (!_full && replay != null)
              ConstrainedBox(
                constraints: BoxConstraints(maxHeight: bounds.maxHeight * .47),
                child: SingleChildScrollView(child: _controls(replay, compact)),
              ),
          ]);
        })),
      ),
    );
  }

  Widget _surface() {
    final l = context.widgetL10n;
    final message = switch (_state) {
      _State.background => l.cameraPaused,
      _State.failed => _replay == null ? l.cameraFailed : l.cameraNoVideo,
      _State.unavailable => l.cameraNoVideo,
      _State.busy => l.cameraBusy,
      _State.ended => l.cameraReplayEnd,
      _ => null,
    };
    return ColoredBox(
        color: Colors.black,
        child: Stack(fit: StackFit.expand, children: [
          if (_web != null)
            WebViewWidget(key: ObjectKey(_web), controller: _web!),
          if (_state == _State.connecting || message != null)
            Center(
                child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      if (message == null)
                        const CircularProgressIndicator(color: Colors.white)
                      else
                        Icon(
                            _state == _State.ended
                                ? Icons.replay
                                : Icons.videocam_off_outlined,
                            color: Colors.white,
                            size: 32),
                      const SizedBox(height: 10),
                      Text(message ?? l.cameraWait,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.white)),
                      if (message != null) ...[
                        const SizedBox(height: 12),
                        FilledButton.icon(
                            onPressed: _start,
                            icon: const Icon(Icons.refresh_rounded),
                            label: Text(_state == _State.ended
                                ? l.cameraPlay
                                : l.retry)),
                      ],
                    ]))),
          if (_working && _state == _State.playing)
            const Align(
                alignment: Alignment.topCenter,
                child: LinearProgressIndicator(minHeight: 2)),
          Align(
              alignment: AlignmentDirectional.bottomEnd,
              child: IconButton(
                tooltip: _full ? l.cameraShrink : l.cameraExpand,
                onPressed: () => setState(() => _full = !_full),
                style: IconButton.styleFrom(
                    backgroundColor: Colors.black54,
                    foregroundColor: Colors.white),
                icon: Icon(_full ? Icons.fullscreen_exit : Icons.fullscreen),
              )),
          if (_full && _replay != null && _session != null)
            Align(
                alignment: AlignmentDirectional.bottomStart,
                child: _pauseButton(_replay!)),
        ]));
  }

  Widget _pauseButton(VideoReplay replay) {
    final l = context.widgetL10n;
    final playing = _state == _State.playing;
    return IconButton.filled(
      tooltip: playing ? l.mobilePause : l.mobileResume,
      onPressed: _working || !playing && _state != _State.paused
          ? null
          : playing
              ? _pause
              : () => _seek(replay, resume: true),
      icon: Icon(playing ? Icons.pause_rounded : Icons.play_arrow_rounded),
    );
  }

  Widget _controls(VideoReplay replay, bool compact) {
    final l = context.widgetL10n;
    final fmt = ref.watch(appDateFormatterProvider);
    final shown = _drag == null ? replay.cursor : replay.at(_drag!).cursor;
    final canSeek = !_working && _state != _State.connecting;
    final rangeLabel = '${fmt.formatDateTime(replay.from)} – '
        '${DateUtils.isSameDay(replay.from, replay.to) ? fmt.formatTime(replay.to) : fmt.formatDateTime(replay.to)}';
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Row(children: [
            _pauseButton(replay),
            Expanded(
                child: Slider(
              value: (_drag ?? replay.offset).toDouble(),
              max: replay.length.toDouble(),
              semanticFormatterCallback: (v) =>
                  fmt.formatTimeWithSeconds(replay.at(v.round()).cursor),
              onChanged:
                  canSeek ? (v) => setState(() => _drag = v.round()) : null,
              onChangeEnd: (v) => _seek(replay.at(v.round())),
            )),
            Text(fmt.formatTimeWithSeconds(shown),
                style: Theme.of(context).textTheme.labelLarge),
          ]),
          Row(children: [
            Expanded(
                child: TextButton.icon(
              onPressed: _range,
              icon: const Icon(Icons.calendar_month_outlined),
              label: Text(rangeLabel,
                  maxLines: 2, overflow: TextOverflow.ellipsis),
            )),
            PopupMenuButton<int>(
              enabled: canSeek,
              initialValue: replay.speed,
              onSelected: (v) => _seek(_replay!.at(_replay!.offset, speed: v)),
              itemBuilder: (_) => [
                for (final v in VideoReplay.speeds)
                  PopupMenuItem(value: v, child: Text('$v×'))
              ],
              child: SizedBox.square(
                  dimension: 48,
                  child: Center(child: Text('${replay.speed}×'))),
            ),
            PopupMenuButton<bool>(
              tooltip: l.cameraQuality,
              enabled: canSeek,
              initialValue: replay.hd,
              icon: Icon(replay.hd ? Icons.hd_rounded : Icons.sd_outlined),
              onSelected: (value) {
                _qualityPinned = true;
                final position = _replay!;
                unawaited(_seek(position.at(position.offset, hd: value)));
              },
              itemBuilder: (_) => [
                PopupMenuItem(value: false, child: Text(l.cameraOptimized)),
                const PopupMenuItem(value: true, child: Text('HD')),
              ],
            ),
          ]),
          if (!compact) const SizedBox(height: 8),
        ]));
  }
}
