import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

import '../../../core/access/workspace_scope_provider.dart';
import '../../../core/api/transient_failure.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../core/providers/core_providers.dart';
import '../../../core/utils/date_time_formatter.dart';
import '../../../shared/helpers/widget_localizations.dart';
import '../../../shared/models/vehicle_camera.dart';
import '../../../shared/widgets/open_vts_date_time_range_selector.dart';
import '../../../shared/widgets/open_vts_page_scaffold.dart';
import '../models/video_replay.dart';
import '../services/live_video_service.dart';
import 'floating_camera_frame.dart';
import 'live_video_document.dart';

part 'camera_controls.dart';
part 'camera_talk.dart';
part 'map_camera_windows.dart';

class CameraChoice {
  const CameraChoice(this.vehicle, this.initial, this.channels, this.label,
      {this.pictureInPicture = false});
  final int vehicle;
  final VehicleCamera initial;
  final List<VehicleCamera> channels;
  final String label;
  final bool pictureInPicture;
}

Future<VideoReplay?> _chooseVideoRange(
    BuildContext context, VideoReplay range) async {
  final l = context.widgetL10n;
  final now = DateTime.now();
  final result = await OpenVtsDateTimeRangeSelector.show(
    context: context,
    title: l.cameraReplay,
    dateTimeEnabled: true,
    lastDate: now,
    now: now,
    initialValue: OpenVtsDateTimeRange(
        start: range.from.toLocal(), end: range.to.toLocal()),
    rangeValidator: (value) => value.isComplete &&
            !value.end!.isAfter(now) &&
            VideoReplay.validRange(value.start!, value.end!)
        ? null
        : l.cameraRange,
  );
  if (result == null || !result.isComplete) return null;
  return VideoReplay(result.start!, result.end!,
      speed: range.speed, hd: range.hd);
}

/// No viewer or camera traffic is created while scrolling a vehicle list.
class VehicleCameras extends StatelessWidget {
  const VehicleCameras(
      {required this.vehicleId,
      required this.channels,
      this.iconOnly = false,
      this.replay = false,
      this.onSelected,
      this.label = '',
      super.key});
  final bool iconOnly;
  final bool replay;
  final ValueChanged<CameraChoice>? onSelected;
  final String label;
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
      final windows = context.findAncestorStateOfType<MapCameraWindowsState>();
      final canFloat = windows?.widget.onEnterPip != null;
      CameraChoice select(VehicleCamera channel, {bool pip = false}) =>
          CameraChoice(id, channel, channels, label, pictureInPicture: pip);
      Future<dynamic>? dismissed;
      final choice = channels.length == 1
          ? select(channels.first)
          : await showModalBottomSheet<CameraChoice>(
              context: context,
              useSafeArea: true,
              builder: (ctx) => SafeArea(
                  child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: channels.length,
                      itemBuilder: (ctx, i) {
                        final item = channels[i];
                        final opened = windows?._find(id, item.number) != null;
                        void choose({bool pip = false}) {
                          // A shrinking bottom sheet must not appear over the
                          // video during the system PiP transition.
                          if (pip) dismissed = ModalRoute.of(ctx)?.completed;
                          Navigator.pop(ctx, select(item, pip: pip));
                        }

                        return ListTile(
                            leading: const Icon(Icons.videocam_outlined),
                            trailing: windows == null
                                ? null
                                : Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                        if (canFloat)
                                          IconButton(
                                              key: ValueKey(
                                                  'camera-pip-${item.number}'),
                                              tooltip: l.cameraFloat,
                                              icon: const Icon(Icons
                                                  .picture_in_picture_alt_rounded),
                                              onPressed: () =>
                                                  choose(pip: true)),
                                        IconButton(
                                            tooltip: opened
                                                ? l.cameraShowWindow
                                                : l.cameraAddWindow,
                                            icon: Icon(opened
                                                ? Icons.flip_to_front
                                                : Icons.add_rounded),
                                            onPressed: choose),
                                      ]),
                            title: Text(item.name.isEmpty
                                ? '${l.cameraChannel} ${item.number}'
                                : item.name),
                            onTap: choose);
                      })));
      if (dismissed != null) await dismissed;
      if (!context.mounted ||
          choice == null ||
          scope != container.read(workspaceDataScopeProvider)) {
        return;
      }
      if (onSelected != null) {
        onSelected!(choice);
        return;
      }
      // Vehicle administration pages do not own a map layer.
      await Navigator.of(context).push(MaterialPageRoute<void>(
          builder: (ctx) => Consumer(builder: (ctx, ref, _) {
                final same = ref.watch(workspaceDataScopeProvider) == scope;
                if (!same) {
                  return OpenVtsPageScaffold(
                      title: l.cameraLive,
                      body: Center(child: Text(l.cameraFailed)));
                }
                final client = ref.watch(apiClientProvider);
                return Scaffold(
                    backgroundColor: Colors.black,
                    body: CameraWindow(
                      key: ObjectKey(client),
                      choice: choice,
                      standalone: true,
                      lease: VideoViewerLease(LiveVideoService(client)),
                      onClose: () => Navigator.of(ctx).pop(),
                    ));
              })));
    }

    if (iconOnly) {
      return IconButton(
        key: ValueKey(replay ? 'map-dashcam-replay' : 'map-dashcam'),
        style: IconButton.styleFrom(minimumSize: const Size.square(48)),
        tooltip: replay ? l.cameraReplay : l.cameraLive,
        icon: Icon(
            replay ? Icons.video_library_outlined : Icons.videocam_outlined,
            size: replay ? null : 22),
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

class CameraWindow extends ConsumerStatefulWidget {
  const CameraWindow({
    super.key,
    required this.choice,
    required this.lease,
    required this.onClose,
    this.initialReplay,
    this.onProgress,
    this.autoplay = true,
    this.standalone = false,
    this.windows,
    this.slot = 0,
    this.pictureInPicture = false,
  });
  final CameraChoice choice;
  final VideoViewerLease lease;
  LiveVideoService get service => lease.service;
  final VoidCallback onClose;
  final VideoReplay? initialReplay;
  final void Function(VideoReplay, bool playing)? onProgress;
  final bool autoplay, standalone;
  final bool pictureInPicture;
  final MapCameraWindowsState? windows;
  final int slot;

  @override
  CameraWindowState createState() => CameraWindowState();
}

enum _State {
  connecting,
  playing,
  paused,
  background,
  ended,
  failed,
  busy,
  offline,
  unavailable,
  noFrames,
  reconnecting
}

class CameraWindowState extends ConsumerState<CameraWindow>
    with WidgetsBindingObserver {
  late final _lease = widget.lease;
  late VehicleCamera _channel = widget.choice.initial;
  VideoReplay? _replay;
  VideoWindow? _window;
  WebViewController? _web;
  LiveVideoSession? _session;
  Timer? _deadline, _renewal, _seekDebounce, _hideTimer;
  final _clock = Stopwatch()..start();
  int _generation = 0, _nextSeek = 0, _retries = 0;
  int _revision = 0;
  bool _retryPaused = false;
  int? _lastFrame, _drag;
  bool _sent = false, _working = false, _full = false, _controlsVisible = true;
  bool _qualityPinned = false, _pauseOnFrame = false;
  bool _initialQuality = true;
  double _volume = 0, _audibleVolume = .8;
  _State _state = _State.connecting;
  bool _current(int version) => mounted && _generation == version;
  bool get _expanded => widget.standalone || _full || widget.pictureInPicture;
  bool get _playRequested =>
      (_state == _State.playing ||
          _state == _State.connecting ||
          _state == _State.reconnecting) &&
      !_pauseOnFrame;
  late final _talk =
      _CameraTalk(widget.service, () => _web, () => _session, () {
    if (mounted) setState(() {});
  });

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadChoice();
  }

  @override
  void didUpdateWidget(CameraWindow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.pictureInPicture != widget.pictureInPicture) {
      _controlsVisible = true;
      _scheduleHide();
    }
    if (widget.choice != oldWidget.choice ||
        widget.initialReplay != oldWidget.initialReplay) {
      _loadChoice();
    }
  }

  void _loadChoice() {
    _channel = widget.choice.initial;
    _replay = widget.initialReplay;
    _initialQuality = true;
    _qualityPinned = false;
    _volume = 0;
    _retryPaused = false;
    unawaited(_start(pause: !widget.autoplay));
  }

  void _notifyMap() {
    final selection = _replay;
    if (selection == null || widget.onProgress == null) return;
    scheduleMicrotask(() {
      if (mounted && _replay == selection) {
        widget.onProgress?.call(selection, _state == _State.playing);
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _release();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive &&
        _talk.state == _TalkState.active) {
      _talk.stop();
    }
    if ((state == AppLifecycleState.paused ||
            state == AppLifecycleState.hidden ||
            state == AppLifecycleState.detached) &&
        (_web != null ||
            _state == _State.connecting ||
            _state == _State.reconnecting)) {
      _stop(_State.background);
    }
  }

  void _release() {
    _generation++;
    _revision = 0;
    _deadline?.cancel();
    _renewal?.cancel();
    _seekDebounce?.cancel();
    _hideTimer?.cancel();
    _talk.stop(notify: false);
    _controlsVisible = true;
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
    _retryPaused = _pauseOnFrame || _state == _State.paused;
    _release();
    setState(() => _state = state);
    _notifyMap();
  }

  void _fail(int version, [Object? error, bool noFrames = false]) {
    if (!_current(version)) return;
    final code = error == null ? null : ErrorMapper.from(error).code;
    if (kDebugMode) {
      debugPrint(
          '[dashcam] viewer stopped: ${code ?? error?.runtimeType ?? "media"}');
    }
    if (error != null && widget.service.terminalOffline(error)) {
      _stop(_State.offline);
      return;
    }
    if (error != null && widget.service.emptyRecording(error)) {
      _stop(_State.unavailable);
      return;
    }
    if (error != null && widget.service.mediaTimeout(error)) {
      _stop(_State.noFrames);
      return;
    }
    final retryable = error == null ||
        isTransientFailure(error) ||
        widget.service.stillClosing(error);
    final limit = noFrames && _lastFrame == null ? 1 : 2;
    if (retryable && _retries < limit && (_session != null || error != null)) {
      final pause = _pauseOnFrame || _state == _State.paused;
      _stop(_State.reconnecting);
      _pauseOnFrame = pause;
      final current = _generation;
      _deadline = Timer(Duration(seconds: 2 << _retries++), () {
        if (_current(current)) {
          unawaited(_start(retry: true, pause: _pauseOnFrame));
        }
      });
      return;
    }
    _stop(noFrames
        ? _State.noFrames
        : code == '409'
            ? _State.busy
            : _State.failed);
  }

  void _watch(int version, int seconds, {bool frames = false}) {
    _deadline?.cancel();
    _deadline =
        Timer(Duration(seconds: seconds), () => _fail(version, null, frames));
  }

  Future<void> _start({bool pause = false, bool retry = false}) async {
    _release();
    if (!retry) _retries = 0;
    _pauseOnFrame = pause && _replay != null;
    final version = _generation;
    setState(() {
      _state = _State.connecting;
      if (_replay?.ended == true) _replay = _replay!.at(0);
    });
    _watch(version, 65);
    try {
      final params = WebViewPlatform.instance is WebKitWebViewPlatform
          ? WebKitWebViewControllerCreationParams(
              allowsInlineMediaPlayback: true,
              mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{})
          : const PlatformWebViewControllerCreationParams();
      final controller = WebViewController.fromPlatformCreationParams(params,
          onPermissionRequest: (request) {
        final allowed = _current(version) &&
            _talk.canCapture &&
            request.types.length == 1 &&
            request.types.contains(WebViewPermissionResourceType.microphone);
        unawaited(allowed ? request.grant() : request.deny());
      });
      if (controller.platform case final AndroidWebViewController android) {
        await android.setMediaPlaybackRequiresUserGesture(false);
      }
      await controller.setJavaScriptMode(JavaScriptMode.unrestricted);
      await controller.setNavigationDelegate(NavigationDelegate(
          onNavigationRequest: (request) =>
              request.url == 'about:blank' || request.url == cameraOrigin
                  ? NavigationDecision.navigate
                  : NavigationDecision.prevent));
      await controller.addJavaScriptChannel('OpenVtsCamera',
          onMessageReceived: (message) =>
              unawaited(_handle(version, message.message)));
      if (!_current(version)) return;
      setState(() => _web = controller);
      await controller.loadHtmlString(liveCameraDocument,
          baseUrl: cameraOrigin);
    } catch (error) {
      _fail(version, error);
    }
  }

  Future<void> _handle(int version, String text) async {
    if (!_current(version) || text.length > 163840) return;
    try {
      final message = jsonDecode(text) as Map;
      switch (message['kind']) {
        case 'talkOffer':
        case 'talkActive':
        case 'talkFailed':
          await _talk.handle(message);
          return;
        case 'muted':
          setState(() => _volume = 0);
          return;
        case 'blocked':
        case 'failed':
          _fail(version);
          return;
        case 'frames':
          if (_session != null &&
              !_working &&
              _state != _State.paused &&
              (message['revision'] ?? 0) == _revision) {
            _frames(version, message);
          }
          return;
        case 'offer':
          if (_sent) return;
          _sent = true;
          final selection = _replay;
          if (selection != null && _initialQuality && !_qualityPinned) {
            _initialQuality = false;
            if (!selection.hd && message['preferHd'] == true) {
              setState(
                  () => _replay = selection.at(selection.offset, hd: true));
            }
          }
          final opened = await _open(version, message['sdp'] as String);
          if (!_current(version) || opened == null) return;
          _session = opened;
          _window = opened.window;
          _nextSeek = _clock.elapsedMilliseconds + 2100;
          _watch(version, 12, frames: true);
          await _web!.runJavaScript(
              'setVolume($_volume,$_pauseOnFrame);void answer(${jsonEncode(opened.answer)})');
          if (_current(version)) _renew(version, opened);
      }
    } catch (error) {
      _fail(version, error);
    }
  }

  Future<LiveVideoSession?> _open(int version, String offer) async {
    if (_replay case final recording?) {
      // An already playing channel may have moved during ICE negotiation.
      _replay = _atClock(recording);
    }
    final selection = _replay;
    Future<LiveVideoSession?> request() => _lease
        .open(widget.choice.vehicle, _channel.number, offer, replay: _replay);
    try {
      return await request();
    } catch (error) {
      if (!_current(version)) return null;
      // A recorder may store only the main stream or only the substream.
      // Only try another quality for an explicit missing recording or an
      // acknowledged window with no media. Preserve the preferred quality if
      // both attempts fail, so Retry starts on the last working stream.
      if (selection == null ||
          _qualityPinned ||
          !(widget.service.emptyRecording(error) ||
              widget.service.mediaTimeout(error))) {
        rethrow;
      }
      setState(
          () => _replay = selection.at(selection.offset, hd: !selection.hd));
      try {
        return await request();
      } catch (second) {
        if (!_current(version)) return null;
        setState(() => _replay = selection);
        if (widget.service.mediaTimeout(error) &&
            widget.service.emptyRecording(second)) {
          throw error;
        }
        rethrow;
      }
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
  bool get _rendering =>
      _state == _State.playing &&
      _lastFrame != null &&
      _clock.elapsedMilliseconds - _lastFrame! <= 1500;

  void _frames(int version, Map message) {
    final now = _clock.elapsedMilliseconds;
    final elapsed = _lastFrame == null ? 0 : (now - _lastFrame!).clamp(0, 1100);
    _lastFrame = now;
    _watch(version, 15, frames: true);
    if (_state != _State.playing) _scheduleHide();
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
    final windows = widget.windows;
    if (windows != null && !_pauseOnFrame && _drag == null) {
      windows._frame(this, advanced);
    } else {
      _renderPosition(advanced);
    }
  }

  void _renderPosition(VideoReplay advanced, {bool follower = false}) {
    setState(() {
      _state = _State.playing;
      _replay = advanced;
    });
    if (!follower && !_pauseOnFrame && _drag == null) _notifyMap();
    if (advanced.ended) {
      _stop(_State.ended);
    } else if (_pauseOnFrame) {
      _pauseOnFrame = false;
      unawaited(_pause());
    } else if (_drag == null &&
        _clock.elapsedMilliseconds >= _nextSeek &&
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
    setState(() {
      _state = _State.paused;
      _controlsVisible = true;
    });
    _notifyMap();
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
      {bool force = true, bool resume = false, bool preview = false}) async {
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
        await _start(pause: preview || _retryPaused);
      }
      return;
    }
    _pauseOnFrame = preview || wasPaused && !resume;
    setState(() {
      _working = true;
      if (force) _state = _State.connecting;
    });
    if (force) _notifyMap();
    _watch(version, 65);
    try {
      if (force && !wasPaused) {
        await _web!.runJavaScript('pauseVideo()');
        if (!_current(version)) return;
      }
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
      if (force) {
        // A queued callback from the old interval cannot acknowledge this seek.
        _revision++;
        await _web!
            .runJavaScript('playWindow($_revision,$_pauseOnFrame,$_volume)');
      }
      if (!_current(version)) return;
      setState(() => _working = false);
      _watch(version, force ? 8 : 15, frames: true);
    } catch (error) {
      _fail(version, error);
    }
  }

  void _scrub(double value) => setState(() => _drag = value.round());

  VideoReplay _atClock(VideoReplay selection) {
    final current = widget.windows?._position;
    return current == null ? selection : selection.at(current.offset);
  }

  void _retry() {
    final clock = widget.windows?._clock?.player;
    final current = clock?._replay;
    final recording = _replay;
    if (clock != null &&
        clock != this &&
        current != null &&
        recording != null) {
      _replay = recording.at(current.offset, speed: current.speed);
      unawaited(_start(pause: !clock._playRequested));
    } else {
      unawaited(_start(pause: _retryPaused));
    }
  }

  void _setPlaying(bool play) {
    if (_state == _State.connecting ||
        _state == _State.reconnecting ||
        (_state == _State.playing && _working)) {
      _pauseOnFrame = !play;
      // The map's Play button can change the requested state while a
      // preview is buffering. Apply that intent to the pending audio too.
      if (_session != null) {
        unawaited(_web!
            .runJavaScript('setVolume($_volume,$_pauseOnFrame)')
            .catchError((Object _) {}));
      }
      return;
    }
    if (_working || (_state == _State.playing) == play) return;
    if (!play) {
      unawaited(_pause());
    } else if (_state == _State.paused) {
      unawaited(_seek(_atClock(_replay!), resume: true));
    } else {
      unawaited(_start());
    }
  }

  void togglePlayback() {
    if (widget.windows case final windows?) {
      windows.togglePlayback();
      return;
    }
    if (_working || _state == _State.connecting) return;
    _setPlaying(_state != _State.playing);
  }

  void seekToPoint(DateTime point) {
    final replay = _replay;
    if (replay == null) return;
    _seekDebounce?.cancel();
    final target = replay.atFix(point);
    if (_state == _State.offline || _state == _State.background) {
      // No seek will run until Retry, so finish the slider gesture here.
      setState(() {
        _drag = null;
        _replay = target;
        _retryPaused = true;
      });
      _notifyMap();
      return;
    }
    setState(() => _drag = target.offset);
    // The GPS slider can cross hundreds of fixes in one swipe. Only the
    // settled selection may issue a terminal command.
    _seekDebounce = Timer(const Duration(milliseconds: 320), () {
      if (_working || _state == _State.connecting) {
        _replay = target;
        unawaited(_start(pause: true));
      } else {
        unawaited(_seek(target, preview: true));
      }
    });
  }

  void changeSpeed(int speed) {
    final replay = _replay;
    if (replay == null || speed == replay.speed) return;
    final target = replay.at(_atClock(replay).offset, speed: speed);
    if (_state == _State.connecting || _working) {
      // The other channel can still be negotiating at a different rate.
      _replay = target;
      unawaited(_start(pause: !_playRequested));
    } else if (_session == null) {
      setState(() => _replay = target);
      _notifyMap();
    } else {
      unawaited(_seek(target));
    }
  }

  Future<void> _range() async {
    if (_talk.running) _talk.stop();
    final version = _generation;
    final range =
        _replay ?? VideoReplay.recent(DateTime.now(), hd: _channel.isTeltonika);
    final next = await _chooseVideoRange(context, range);
    if (!mounted ||
        next == null ||
        (version != _generation && _state == _State.background)) {
      return;
    }
    _replay = next;
    await _start();
  }

  Future<void> _jumpToTime() async {
    final version = _generation;
    final replay = _replay!;
    final time = await showTimePicker(
        context: context,
        helpText: context.widgetL10n.cameraReplay,
        initialTime: TimeOfDay.fromDateTime(replay.cursor.toLocal()));
    if (!mounted || time == null || !_current(version)) return;
    final from = replay.from.toLocal();
    var point =
        DateTime(from.year, from.month, from.day, time.hour, time.minute);
    if (point.isBefore(from)) {
      point = from.difference(point) < const Duration(minutes: 1)
          ? from
          : DateTime(
              from.year, from.month, from.day + 1, time.hour, time.minute);
    }
    if (!replay.contains(point)) {
      final fmt = ref.read(appDateFormatterProvider);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(
              '${fmt.formatDateTime(from)} – ${fmt.formatDateTime(replay.to)}')));
      return;
    }
    (widget.windows?.seekToPoint ?? seekToPoint)(point);
  }

  void _switchCamera(VehicleCamera value) {
    if (widget.windows case final windows?) {
      final choice = widget.choice;
      windows.open(
          CameraChoice(choice.vehicle, value, choice.channels, choice.label),
          replay: _replay,
          autoplay: _state == _State.playing);
      return;
    }
    if (_channel == value) return;
    _channel = value;
    _initialQuality = true;
    final pause = _state == _State.paused || _pauseOnFrame;
    _volume = 0;
    _qualityPinned = false;
    unawaited(_start(pause: pause));
  }

  void _setVolume(double value) {
    if (value > 0) _audibleVolume = value;
    setState(() => _volume = value);
    final web = _web;
    if (web != null) {
      unawaited(
          web.runJavaScript('setVolume($value)').catchError((Object _) {}));
    }
    _scheduleHide();
  }

  void _scheduleHide() {
    _hideTimer?.cancel();
    if (!_expanded || widget.pictureInPicture) return;
    _hideTimer = Timer(const Duration(seconds: 4), () {
      if (mounted &&
          _state == _State.playing &&
          !_talk.running &&
          _drag == null) {
        setState(() => _controlsVisible = false);
      }
    });
  }

  void _toggleFull() {
    setState(() {
      _full = !_full;
      _controlsVisible = true;
    });
    _scheduleHide();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.widgetL10n;
    final message = switch (_state) {
      _State.background => l.cameraPaused,
      _State.failed => _replay == null ? l.cameraFailed : l.cameraReplayFailed,
      _State.unavailable => l.cameraNoVideo,
      _State.noFrames => l.cameraNoFrames,
      _State.offline => l.cameraOffline,
      _State.busy => l.cameraBusy,
      _State.ended => l.cameraReplayEnd,
      _ => null,
    };
    final replay = _replay;
    final visible = _controlsVisible ||
        !_expanded ||
        _talk.running ||
        _state != _State.playing;
    final showStatus = _drag != null ||
        message != null ||
        _state == _State.connecting ||
        _state == _State.reconnecting;
    final pip = widget.pictureInPicture;
    final overlay = pip || _expanded && !showStatus;
    final fmt = ref.watch(appDateFormatterProvider);
    final view = FloatingCameraFrame(
      full: _expanded,
      pictureInPicture: pip,
      replay: replay != null,
      slot: widget.slot,
      slots: widget.windows?._slots ?? 1,
      child: LayoutBuilder(builder: (context, box) {
        final compact = box.maxWidth < FloatingCameraFrame.compactWidth;
        final bottom = (replay == null ? 44.0 : 84.0) +
            (compact ? FloatingCameraFrame.compactExtraHeight : 0.0);
        return Stack(fit: StackFit.expand, children: [
          Padding(
            padding: overlay
                ? EdgeInsets.zero
                : EdgeInsets.only(top: 44, bottom: bottom),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: !_expanded || pip
                  ? null
                  : () {
                      setState(() => _controlsVisible = !_controlsVisible);
                      _scheduleHide();
                    },
              child: Stack(fit: StackFit.expand, children: [
                if (_web != null)
                  IgnorePointer(
                      child: WebViewWidget(
                          key: ObjectKey(_web), controller: _web!)),
                if (showStatus) _status(message),
                if (_working && _state == _State.playing)
                  const Align(
                      alignment: Alignment.topCenter,
                      child: LinearProgressIndicator(minHeight: 2)),
                if (_talk.state == _TalkState.denied ||
                    _talk.state == _TalkState.failed)
                  Center(
                      child: ColoredBox(
                          color: Colors.black87,
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Text(
                                _talk.state == _TalkState.denied
                                    ? l.cameraMicPermission
                                    : l.cameraTalkFailed,
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: Colors.white)),
                          ))),
              ]),
            ),
          ),
          if (!pip && visible) ...[
            Align(
                alignment: Alignment.topCenter,
                child: _header(box.maxWidth, fmt)),
            Align(
                alignment: Alignment.bottomCenter,
                child: _controls(replay, compact, fmt)),
          ],
        ]);
      }),
    );
    return Listener(
      onPointerDown: (_) => widget.windows?._focusPlayer(this),
      child: view,
    );
  }
}
