part of 'live_video_screen.dart';

extension _CameraControls on CameraWindowState {
  static const _bar = Color(0xEE111820);
  static const _accent = Color(0xFF53D6AD);

  Widget _icon(String label, IconData icon, VoidCallback? action,
          {Color? color, Key? key, double size = 42}) =>
      IconButton(
        key: key,
        tooltip: label,
        style: IconButton.styleFrom(
            minimumSize: Size.square(size),
            fixedSize: Size.square(size),
            padding: EdgeInsets.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            foregroundColor: color ?? Colors.white,
            disabledForegroundColor: Colors.white38),
        icon: Icon(icon, size: 21),
        onPressed: action,
      );

  Widget _header(double width, AppDateFormatter fmt) {
    final l = context.widgetL10n;
    final choice = widget.choice;
    final windows = widget.windows;
    final live = _replay == null;
    final canFloat = windows?.widget.onEnterPip != null;
    final compact = width < FloatingCameraFrame.compactWidth;
    // Leave room for the camera name and date beside the PiP action.
    final narrow =
        compact || canFloat && choice.channels.length > 1 && width < 286;
    final buttonSize = compact || narrow && !live
        ? 34.0
        : narrow
            ? 36.0
            : 42.0;
    String name(VehicleCamera c) =>
        c.name.isEmpty ? '${l.cameraChannel} ${c.number}' : c.name;
    final statusColor = _state == _State.playing
        ? _accent
        : _state == _State.connecting || _state == _State.reconnecting
            ? Colors.amber
            : Colors.white60;
    return Container(
      height: 44,
      color: _bar,
      padding: const EdgeInsetsDirectional.only(start: 9),
      child: Row(children: [
        if (!_expanded && !compact && (live || !narrow))
          Icon(Icons.drag_indicator_rounded,
              size: 17, color: Colors.white60, semanticLabel: l.cameraMove),
        if (live)
          Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.circle,
                size: 7,
                color: statusColor,
                semanticLabel: narrow ? l.cameraLiveBadge : null),
            if (!narrow) ...[
              const SizedBox(width: 4),
              Text(l.cameraLiveBadge,
                  textScaler: TextScaler.noScaling,
                  style: TextStyle(
                      color: statusColor,
                      fontSize: 10,
                      fontWeight: FontWeight.w800)),
            ],
          ])
        else
          Icon(Icons.video_library_outlined,
              size: 17, color: statusColor, semanticLabel: l.cameraReplay),
        const SizedBox(width: 7),
        Expanded(
            child: MediaQuery.withClampedTextScaling(
                maxScaleFactor: 1.5,
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name(_channel),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: narrow ? 11 : 12,
                              height: 1.2)),
                      if (choice.label.isNotEmpty || !live)
                        Text(
                            live
                                ? choice.label
                                : fmt.formatDate(_replay!.cursor),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 10,
                                height: 1.2)),
                    ]))),
        if (widget.standalone && !live)
          _icon(l.cameraLive, Icons.videocam_outlined, _loadChoice),
        if (!live && widget.onProgress != null)
          _icon(l.cameraReplay, Icons.access_time_rounded, _jumpToTime,
              size: buttonSize),
        if ((!live && widget.onProgress == null) || (widget.standalone && live))
          _icon(
              l.cameraReplay,
              live
                  ? Icons.video_library_outlined
                  : Icons.calendar_month_rounded,
              _range),
        if (canFloat)
          _icon(l.cameraFloat, Icons.picture_in_picture_alt_rounded,
              () => windows!._floatPlayer(this),
              size: buttonSize, key: const ValueKey('camera-pip')),
        if (choice.channels.length > 1)
          PopupMenuButton<VehicleCamera>(
            key: const ValueKey('camera-channels'),
            tooltip: windows == null ? l.cameraChannel : l.cameraAddWindow,
            initialValue: _channel,
            onSelected: _switchCamera,
            itemBuilder: (_) => [
              for (final c in choice.channels)
                PopupMenuItem(
                    value: c,
                    child: Row(
                      children: [
                        if (windows != null) ...[
                          if (windows._find(choice.vehicle, c.number) == null)
                            Icon(Icons.add_rounded,
                                semanticLabel: l.cameraAddWindow)
                          else
                            Icon(Icons.flip_to_front,
                                semanticLabel: l.cameraShowWindow),
                          const SizedBox(width: 12),
                        ],
                        Flexible(child: Text(name(c))),
                      ],
                    )),
            ],
            child: SizedBox.square(
                dimension: buttonSize,
                child: Icon(
                    windows == null
                        ? Icons.cameraswitch_outlined
                        : Icons.video_call_outlined,
                    color: Colors.white,
                    size: 20)),
          ),
        _icon(l.close, Icons.close_rounded, widget.onClose,
            size: buttonSize, key: const ValueKey('camera-close')),
      ]),
    );
  }

  Widget _status(String? message) {
    final l = context.widgetL10n;
    return ColoredBox(
        color: Colors.black,
        child: Center(
            child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            if (message == null)
              const SizedBox.square(
                  dimension: 22,
                  child:
                      CircularProgressIndicator(strokeWidth: 2, color: _accent))
            else
              Icon(
                  _state == _State.ended
                      ? Icons.replay_rounded
                      : _state == _State.offline
                          ? Icons.cloud_off_rounded
                          : Icons.videocam_off_outlined,
                  size: 22,
                  color: Colors.white70),
            const SizedBox(height: 6),
            Text(
                message ??
                    (_state == _State.reconnecting
                        ? l.cameraReconnect
                        : _replay == null
                            ? l.cameraWait
                            : l.cameraRecordingWait),
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: Colors.white, fontSize: 12, height: 1.25)),
            if (message != null && !widget.pictureInPicture)
              TextButton.icon(
                  style: TextButton.styleFrom(
                      foregroundColor: _accent,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                  onPressed: _retry,
                  icon: const Icon(Icons.refresh_rounded, size: 18),
                  label: Text(_state == _State.ended ? l.cameraPlay : l.retry)),
          ]),
        )));
  }

  Widget _controls(VideoReplay? replay, bool compact, AppDateFormatter fmt) {
    final l = context.widgetL10n;
    final playing = _state == _State.playing;
    final canSeek = !_working && _state != _State.connecting;
    final active = _talk.state == _TalkState.active;
    final shown = replay?.at(_drag ?? replay.offset).cursor;
    final buttonSize = compact ? 36.0 : 42.0;
    final volume = Semantics(
      label: l.cameraVolume,
      child: Slider(
        key: const ValueKey('camera-volume'),
        value: _volume,
        onChanged: _setVolume,
      ),
    );
    return ColoredBox(
        color: _bar,
        child: SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 2.5,
            activeTrackColor: _accent,
            thumbColor: Colors.white,
            inactiveTrackColor: Colors.white30,
            disabledInactiveTrackColor: Colors.white24,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 5),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            if (replay != null)
              SizedBox(
                  height: 40,
                  child: Row(children: [
                    _icon(
                        playing ? l.mobilePause : l.mobileResume,
                        playing
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        canSeek ? togglePlayback : null),
                    Expanded(
                        child: Slider(
                      key: const ValueKey('camera-seek'),
                      value: (_drag ?? replay.offset).toDouble(),
                      max: replay.length.toDouble(),
                      semanticFormatterCallback: (v) => fmt
                          .formatTimeWithSeconds(replay.at(v.round()).cursor),
                      onChanged: canSeek ? _scrub : null,
                      onChangeEnd: (v) {
                        final target = replay.at(v.round());
                        if (widget.windows case final windows?) {
                          windows.seekToPoint(target.cursor);
                        } else {
                          unawaited(_seek(target));
                        }
                      },
                    )),
                    Padding(
                        padding: const EdgeInsetsDirectional.only(end: 10),
                        child: Text(fmt.formatTimeWithSeconds(shown),
                            textScaler: TextScaler.noScaling,
                            style: const TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontFeatures: [FontFeature.tabularFigures()]))),
                  ])),
            if (compact) SizedBox(height: 22, child: volume),
            SizedBox(
                height: compact ? 36 : 44,
                child: Padding(
                  padding: EdgeInsets.only(right: _expanded ? 4 : 40),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        if (replay == null)
                          _icon(
                              _talk.running ? l.cameraStopTalk : l.cameraTalk,
                              _talk.running
                                  ? Icons.mic_rounded
                                  : Icons.mic_off_outlined,
                              playing || _talk.running ? _talk.toggle : null,
                              color: active
                                  ? Colors.redAccent
                                  : _talk.running
                                      ? Colors.amber
                                      : null,
                              size: buttonSize,
                              key: const ValueKey('camera-mic')),
                        _icon(
                            _volume == 0 ? l.cameraUnmute : l.cameraMute,
                            _volume == 0
                                ? Icons.volume_off_outlined
                                : _volume < .5
                                    ? Icons.volume_down_outlined
                                    : Icons.volume_up_outlined,
                            () => _setVolume(_volume == 0 ? _audibleVolume : 0),
                            size: buttonSize,
                            key: const ValueKey('camera-mute')),
                        if (!compact) Expanded(child: volume),
                        if (replay != null) ...[
                          PopupMenuButton<int>(
                            tooltip: l.cameraSpeed,
                            enabled: canSeek,
                            initialValue: replay.speed,
                            onSelected:
                                widget.windows?.changeSpeed ?? changeSpeed,
                            itemBuilder: (_) => [
                              for (final v in VideoReplay.speeds)
                                PopupMenuItem(value: v, child: Text('$v×'))
                            ],
                            child: SizedBox.square(
                                dimension: 38,
                                child: Center(
                                    child: Text('${replay.speed}×',
                                        textScaler: TextScaler.noScaling,
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w600)))),
                          ),
                          PopupMenuButton<bool>(
                            tooltip: l.cameraQuality,
                            enabled: canSeek,
                            initialValue: replay.hd,
                            onSelected: (value) {
                              _qualityPinned = true;
                              final current = _replay!;
                              unawaited(
                                  _seek(current.at(current.offset, hd: value)));
                            },
                            itemBuilder: (_) => [
                              PopupMenuItem(
                                  value: false, child: Text(l.cameraOptimized)),
                              const PopupMenuItem(
                                  value: true, child: Text('HD')),
                            ],
                            child: SizedBox.square(
                                dimension: 38,
                                child: Icon(
                                    replay.hd
                                        ? Icons.hd_rounded
                                        : Icons.sd_outlined,
                                    color: Colors.white,
                                    size: 22)),
                          ),
                        ],
                        if (!widget.standalone)
                          _icon(
                              _full ? l.cameraShrink : l.cameraExpand,
                              _full ? Icons.fullscreen_exit : Icons.fullscreen,
                              _toggleFull,
                              size: buttonSize,
                              key: const ValueKey('camera-fullscreen')),
                      ]),
                )),
          ]),
        ));
  }
}
