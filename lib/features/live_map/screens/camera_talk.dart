part of 'live_video_screen.dart';

enum _TalkState { off, starting, active, denied, failed }

/// Intercom owns a separate send-only peer and lease. A late permission
/// result or SDP answer must never reopen the mic after stop or channel change.
class _CameraTalk {
  _CameraTalk(this.service, this.web, this.viewer, this.changed);
  static const _permissions = MethodChannel('openvts/dashcam');
  final LiveVideoService service;
  final WebViewController? Function() web;
  final LiveVideoSession? Function() viewer;
  final VoidCallback changed;
  CameraTalkSession? _session;
  Timer? _renewal, _deadline, _notice;
  int _token = 0;
  bool _sent = false, _allowed = false;
  _TalkState state = _TalkState.off;

  bool get running =>
      state == _TalkState.active || state == _TalkState.starting;
  bool get canCapture => _allowed && running && viewer()?.isReplay == false;

  Future<void> toggle() async {
    if (running) {
      stop();
      return;
    }
    if (viewer()?.isReplay != false || web() == null) return;
    final token = ++_token;
    _notice?.cancel();
    state = _TalkState.starting;
    changed();
    try {
      if (defaultTargetPlatform == TargetPlatform.android) {
        final granted = await _permissions.invokeMethod<bool>('microphone');
        if (token != _token) return;
        if (granted != true) {
          stop(reason: _TalkState.denied);
          return;
        }
      }
      _allowed = true;
      _deadline = Timer(
          const Duration(seconds: 35), () => stop(reason: _TalkState.failed));
      await web()!.runJavaScript('void startTalk($token)');
    } catch (_) {
      if (token == _token) stop(reason: _TalkState.failed);
    }
  }

  Future<void> handle(Map message) async {
    final token = _token;
    final active = viewer();
    if (message['token'] != token || active == null || !canCapture) return;
    try {
      switch (message['kind']) {
        case 'talkFailed':
          stop(
              reason: message['denied'] == true
                  ? _TalkState.denied
                  : _TalkState.failed);
        case 'talkOffer':
          if (_sent) return;
          _sent = true;
          final session =
              await service.openTalk(active, message['sdp'] as String);
          if (token != _token || viewer() != active) {
            await service.stopTalk(session);
            return;
          }
          _session = session;
          await web()!.runJavaScript(
              'void talkAnswer($token,${jsonEncode(session.answer)})');
          if (token == _token) _renew(token, session);
        case 'talkActive':
          if (_session == null) return;
          _deadline?.cancel();
          state = _TalkState.active;
          changed();
      }
    } catch (_) {
      if (token == _token) stop(reason: _TalkState.failed);
    }
  }

  void _renew(int token, CameraTalkSession session) {
    _renewal = Timer(const Duration(seconds: 30), () async {
      try {
        await service.renewTalk(session);
        if (token == _token) _renew(token, session);
      } catch (_) {
        if (token == _token) stop(reason: _TalkState.failed);
      }
    });
  }

  void stop({bool notify = true, _TalkState reason = _TalkState.off}) {
    _token++;
    _deadline?.cancel();
    _renewal?.cancel();
    _notice?.cancel();
    _allowed = _sent = false;
    final surface = web();
    if (running && surface != null) {
      unawaited(surface.runJavaScript('stopTalk()').catchError((Object _) {}));
    }
    final session = _session;
    _session = null;
    if (session != null) unawaited(service.stopTalk(session));
    state = reason;
    if (reason != _TalkState.off) {
      _notice = Timer(const Duration(seconds: 5), () {
        state = _TalkState.off;
        changed();
      });
    }
    if (notify) changed();
  }
}
