part of 'live_video_screen.dart';

/// The map and its drawers stay in one slot. Each channel owns its platform
/// view and viewer lease for as long as its window is open, regardless of z-order.
class MapCameraWindows extends ConsumerStatefulWidget {
  const MapCameraWindows({
    super.key,
    required this.child,
    required this.onVisibilityChanged,
    required this.onProgress,
    this.onEnterPip,
    this.videoPip = false,
  });

  final Widget child;
  final ValueChanged<bool> onVisibilityChanged;
  final void Function(VideoReplay, bool playing) onProgress;
  final Future<bool> Function()? onEnterPip;
  final bool videoPip;

  @override
  ConsumerState<MapCameraWindows> createState() => MapCameraWindowsState();
}

class _ChannelWindow {
  _ChannelWindow(
      this.choice, this.lease, this.slot, this.replay, this.autoplay);

  final CameraChoice choice;
  final VideoViewerLease lease;
  final int slot;
  final VideoReplay? replay;
  final bool autoplay;
  final key = GlobalKey<CameraWindowState>();
  CameraWindowState? get player => key.currentState;
}

class MapCameraWindowsState extends ConsumerState<MapCameraWindows>
    with WidgetsBindingObserver {
  final _windows = <_ChannelWindow>[];
  final _closing = <int, Future<void>>{};
  // Retain empty slots until the last window closes so closing one window
  // doesn't move or resize its neighbours.
  int _slots = 0;
  _ChannelWindow? _clock;
  _ChannelWindow? _pinned;
  final _suspended = <_ChannelWindow>{};
  Size? _mapSize;
  bool get hasPipTarget => _pinned != null && _windows.contains(_pinned);
  VideoReplay? get _position => _clock?.player?._replay;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didUpdateWidget(MapCameraWindows oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.videoPip && !widget.videoPip) {
      _pinned = null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || widget.videoPip) return;
        _restoreViewers();
      });
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _restoreViewers();
    // Dismissing PiP or locking the phone is not a request to restart video.
    if (state == AppLifecycleState.hidden ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      _suspended.clear();
    }
  }

  void _restoreViewers() {
    if (widget.videoPip ||
        _pinned != null ||
        WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) {
      return;
    }
    for (final entry in _suspended) {
      final player = entry.player;
      if (player != null && player._state == _State.background) player._retry();
    }
    _suspended.clear();
  }

  void _floatPlayer(CameraWindowState player) {
    final target = _windows.where((w) => w.player == player).firstOrNull;
    if (target != null) unawaited(_float(target));
  }

  Future<void> _float(_ChannelWindow target) async {
    final enter = widget.onEnterPip;
    if (enter == null || widget.videoPip || _pinned != null) return;
    _focus(target);
    _pinned = target;
    FocusScope.of(context).unfocus();
    for (final player in _players) {
      if (player._talk.running) player._talk.stop();
    }
    final opened = await enter();
    if (!mounted || _pinned != target) return;
    if (!opened || !hasPipTarget) {
      _pinned = null;
      return;
    }
    // One Android window owns one decoder. Release hidden sessions only
    // after the OS accepts PiP. Keep their positions and volume for expansion.
    if (target.replay != null) _clock = target;
    for (final entry in _windows) {
      final player = entry.player;
      if (entry == target || player == null) continue;
      if (player._web != null ||
          player._state == _State.connecting ||
          player._state == _State.reconnecting) {
        _suspended.add(entry);
        player._stop(_State.background);
      }
    }
    final player = target.player;
    if (player == null) return;
    if (player._state == _State.background) {
      player._retry();
    } else if (target.replay != null && !player._playRequested) {
      player._setPlaying(true);
    }
  }

  _ChannelWindow? _find(int vehicle, int channel) => _windows
      .where((w) =>
          w.choice.vehicle == vehicle && w.choice.initial.number == channel)
      .firstOrNull;

  void open(CameraChoice choice, {VideoReplay? replay, bool autoplay = true}) {
    if (!mounted || widget.videoPip || _pinned != null) return;
    if (_windows.isNotEmpty &&
        (_windows.first.replay == null) != (replay == null)) {
      return;
    }
    final existing = _find(choice.vehicle, choice.initial.number);
    if (existing != null) {
      _focus(existing);
      if (choice.pictureInPicture) unawaited(_float(existing));
      return;
    }
    // V2 limits are shared with other clients. The server can also reject an
    // individual viewer below these ceilings without affecting its siblings.
    final limit = replay == null ? 16 : 2;
    if (_windows.length >= limit) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.widgetL10n.cameraWindowLimit(limit))));
      return;
    }
    if (_windows.isNotEmpty) _unfocusFront();
    final clock = _clock?.player;
    final current = _position;
    if (replay != null && clock != null && current != null) {
      replay = current.at(clock._drag ?? current.offset,
          hd: choice.initial.isTeltonika);
      autoplay = clock._playRequested;
    }
    var slot = 0;
    while (_windows.any((w) => w.slot == slot)) {
      slot++;
    }
    final lease = VideoViewerLease(
        LiveVideoService(ref.read(apiClientProvider)),
        after: _closing[choice.vehicle]);
    final entry = _ChannelWindow(
        choice, lease, slot, replay, autoplay || choice.pictureInPicture);
    setState(() {
      _windows.add(entry);
      if (slot >= _slots) _slots = slot + 1;
      if (replay != null) _clock ??= entry;
    });
    if (_windows.length == 1) widget.onVisibilityChanged(true);
    if (choice.pictureInPicture) unawaited(_float(entry));
  }

  void _unfocusFront() {
    final player = _windows.last.player;
    if (player == null) return;
    // A covered window must never keep transmitting microphone audio.
    if (player._talk.running) player._talk.stop();
    if (player._full) player._toggleFull();
  }

  void _focusPlayer(CameraWindowState player) {
    if (_windows.isEmpty || _windows.last.player == player) return;
    final target = _windows.where((w) => w.player == player).firstOrNull;
    if (target != null) _focus(target);
  }

  void _focus(_ChannelWindow target) {
    if (_windows.last == target) return;
    _unfocusFront();
    setState(() {
      _windows.remove(target);
      _windows.add(target);
    });
  }

  void _close(_ChannelWindow entry) {
    if (!_windows.remove(entry)) return;
    _suspended.remove(entry);
    // Reopening a channel or entering recording mode must wait for all
    // outstanding releases on that vehicle, never for another live viewer.
    final id = entry.choice.vehicle;
    final prior = _closing[id];
    final done = Future.wait<void>([
      if (prior != null) prior,
      entry.lease.release(),
    ]).then<void>((_) {});
    _closing[id] = done;
    unawaited(done.whenComplete(() {
      if (_closing[id] == done) _closing.remove(id);
    }));
    if (_windows.isEmpty) {
      _slots = 0;
      _clock = null;
      widget.onVisibilityChanged(false);
    } else if (entry == _clock) {
      _clock = _windows.last;
      _clock?.player?._notifyMap();
    }
    setState(() {});
  }

  void closeBlocked(Set<String> blocked) {
    if (blocked.isEmpty) return;
    for (final entry in _windows.toList()) {
      if (blocked.contains(entry.choice.vehicle.toString())) _close(entry);
    }
  }

  void closeAll() {
    for (final entry in _windows.toList()) {
      _close(entry);
    }
  }

  // Frame reports arrive on separate 500 ms timers. At 4x even one timer
  // tick would move a channel two seconds ahead. Use one rendered playhead
  // for both the sliders and the next device window requests, but only for
  // players that actually have recent frames. Never advance a stalled feed.
  void _frame(CameraWindowState source, VideoReplay advanced) {
    if (widget.videoPip && source != _pinned?.player) return;
    final lead = _clock?.player;
    if (lead != source) {
      if (lead != null &&
          (lead._rendering || lead._working || lead._drag != null)) {
        if (source._state != _State.playing) {
          source._renderPosition(advanced.at(lead._replay!.offset),
              follower: true);
        }
        return;
      }
      final entry = _windows.where((w) => w.player == source).firstOrNull;
      if (entry == null) return;
      _clock = entry;
    }
    source._renderPosition(advanced);
    for (final other in _players) {
      if (other == source ||
          !other._rendering ||
          other._working ||
          other._drag != null ||
          other._pauseOnFrame) {
        continue;
      }
      other._renderPosition(other._replay!.at(advanced.offset), follower: true);
    }
  }

  // Keep a single clock for GPS. Bringing a different camera to the front
  // must not rewind the map. If the clock fails, a healthy channel takes over.
  void _progress(_ChannelWindow source, VideoReplay replay, bool playing) {
    if (!_windows.contains(source)) return;
    if (widget.videoPip && source != _pinned) return;
    if (source != _clock) {
      if (_clock?.player?._session != null || source.player?._session == null) {
        return;
      }
      _clock = source;
    } else if (source.player?._session == null) {
      final next =
          _windows.where((w) => w.player?._session != null).firstOrNull;
      if (next != null) {
        _clock = next;
        next.player?._notifyMap();
        return;
      }
    }
    widget.onProgress(replay, playing);
  }

  Iterable<CameraWindowState> get _players =>
      _windows.map((w) => w.player).whereType<CameraWindowState>();

  void togglePlayback() {
    final clock = _clock?.player;
    if (clock == null) return;
    final play = !clock._playRequested;
    for (final player in _players) {
      if (player == clock ||
          player._session != null ||
          player._state == _State.connecting ||
          player._state == _State.reconnecting ||
          player._state == _State.ended) {
        player._setPlaying(play);
      }
    }
  }

  void seekToPoint(DateTime point) {
    for (final player in _players) {
      player.seekToPoint(point);
    }
  }

  void changeSpeed(int speed) {
    for (final player in _players) {
      player.changeSpeed(speed);
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
        canPop: _windows.isEmpty,
        onPopInvokedWithResult: (popped, _) {
          if (popped || _windows.isEmpty) return;
          final front = _windows.last;
          if (front.player?._full == true) {
            front.player!._toggleFull();
          } else {
            _close(front);
          }
        },
        child: LayoutBuilder(builder: (context, constraints) {
          // Keep the map and its controls laid out at phone size offstage.
          // Resizing to PiP must not reparent the playing platform view.
          final pip = widget.videoPip;
          if (!pip) {
            _mapSize = constraints.biggest;
          } else if (_mapSize == null) {
            // The route can be rebuilt inside a tiny pinned viewport after
            // access is revalidated. Never lay out the drawer at that width.
            final display = View.of(context).display;
            _mapSize = display.size / display.devicePixelRatio;
          }
          Widget layer(Widget child, {required bool hidden, Key? key}) {
            final size = hidden ? _mapSize! : constraints.biggest;
            return Positioned(
                key: key,
                left: 0,
                top: 0,
                width: size.width,
                height: size.height,
                child: Offstage(offstage: hidden, child: child));
          }

          return Stack(fit: StackFit.expand, children: [
            layer(widget.child, hidden: pip),
            for (final entry in _windows)
              layer(
                  CameraWindow(
                    key: entry.key,
                    pictureInPicture: pip && entry == _pinned,
                    choice: entry.choice,
                    initialReplay: entry.replay,
                    lease: entry.lease,
                    autoplay: entry.autoplay,
                    windows: this,
                    slot: entry.slot,
                    onClose: () => _close(entry),
                    onProgress: entry.replay == null
                        ? null
                        : (position, playing) =>
                            _progress(entry, position, playing),
                  ),
                  key: ObjectKey(entry),
                  hidden: pip && entry != _pinned),
            if (pip && !hasPipTarget)
              ColoredBox(
                  color: Colors.black,
                  child: Center(
                      child: Text(context.widgetL10n.cameraFailed,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 12)))),
          ]);
        }),
      );
}
