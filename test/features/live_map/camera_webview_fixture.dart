import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';

/// Represents only the platform surface. Negotiation, leases, frame events,
/// control messages and HTTP serialization still pass through the app.
class CameraWebViewFixture extends WebViewPlatform {
  CameraWebViewFixture() {
    WebViewPlatform.instance = this;
  }
  final scripts = <String>[];
  final _channels = <JavaScriptChannelParams>[];
  final _permissions = <void Function(PlatformWebViewPermissionRequest)>[];
  final _revisions = <int>[];
  final scriptsByView = <List<String>>[];
  int loads = 0;

  bool requestMicrophone({bool withCamera = false, int? view}) {
    bool? granted;
    _permissions[view ?? _permissions.length - 1](_PermissionRequest(
        (result) => granted = result,
        types: {
          WebViewPermissionResourceType.microphone,
          if (withCamera) WebViewPermissionResourceType.camera,
        }));
    return granted!;
  }

  void emit(String kind, [Map<String, dynamic> data = const {}]) =>
      emitFrom(_channels.length - 1, kind, data);

  void emitFrom(int view, String kind, [Map<String, dynamic> data = const {}]) {
    _channels[view].onMessageReceived(JavaScriptMessage(
      message:
          jsonEncode({'kind': kind, 'revision': _revisions[view], ...data}),
    ));
  }

  @override
  PlatformNavigationDelegate createPlatformNavigationDelegate(
          PlatformNavigationDelegateCreationParams params) =>
      _Navigation(params);

  @override
  PlatformWebViewController createPlatformWebViewController(
          PlatformWebViewControllerCreationParams params) =>
      _Controller(params, this);

  @override
  PlatformWebViewWidget createPlatformWebViewWidget(
          PlatformWebViewWidgetCreationParams params) =>
      _Surface(params);
}

class _PermissionRequest extends PlatformWebViewPermissionRequest {
  const _PermissionRequest(this.onResult, {required super.types});
  final void Function(bool) onResult;

  @override
  Future<void> grant() async => onResult(true);

  @override
  Future<void> deny() async => onResult(false);
}

class _Navigation extends PlatformNavigationDelegate {
  _Navigation(super.params) : super.implementation();

  @override
  Future<void> setOnNavigationRequest(
      NavigationRequestCallback onNavigationRequest) async {}
}

class _Controller extends PlatformWebViewController {
  _Controller(super.params, this.fixture) : super.implementation();
  final CameraWebViewFixture fixture;
  late final int view;

  @override
  Future<void> setJavaScriptMode(JavaScriptMode javaScriptMode) async {}

  @override
  Future<void> setOnPlatformPermissionRequest(
      void Function(PlatformWebViewPermissionRequest request)
          onPermissionRequest) async {
    fixture._permissions.add(onPermissionRequest);
  }

  @override
  Future<void> setPlatformNavigationDelegate(
      PlatformNavigationDelegate handler) async {}

  @override
  Future<void> addJavaScriptChannel(JavaScriptChannelParams params) async {
    view = fixture._channels.length;
    fixture._channels.add(params);
    fixture._revisions.add(0);
    fixture.scriptsByView.add([]);
  }

  @override
  Future<void> loadHtmlString(String html, {String? baseUrl}) async {
    fixture.loads++;
    fixture.emitFrom(view, 'offer', {'sdp': 'v=0\r\n'});
  }

  @override
  Future<void> runJavaScript(String javaScript) async {
    fixture.scripts.add(javaScript);
    fixture.scriptsByView[view].add(javaScript);
    final window = RegExp(r'playWindow\((\d+),').firstMatch(javaScript);
    if (window != null) fixture._revisions[view] = int.parse(window.group(1)!);
  }
}

class _Surface extends PlatformWebViewWidget {
  _Surface(super.params) : super.implementation();

  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}
