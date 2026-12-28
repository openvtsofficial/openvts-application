import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../core/access/workspace_scope_provider.dart';
import '../../../core/providers/core_providers.dart';
import '../../../shared/helpers/widget_localizations.dart';
import '../../../shared/models/vehicle_camera.dart';
import '../../../shared/widgets/open_vts_page_scaffold.dart';
import '../services/live_video_service.dart';
import 'live_video_document.dart';

/// No viewer or camera traffic is created while scrolling a vehicle list.
class VehicleCameras extends StatelessWidget {
  const VehicleCameras(
      {required this.vehicleId,
      required this.channels,
      this.iconOnly = false,
      super.key});
  final bool iconOnly;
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
      if (!context.mounted || channel == null) return;
      final scope = ProviderScope.containerOf(context, listen: false)
          .read(workspaceDataScopeProvider);
      await Navigator.of(context).push(MaterialPageRoute<void>(
          builder: (ctx) => Consumer(builder: (ctx, ref, _) {
                final same = ref.watch(workspaceDataScopeProvider) == scope;
                if (!same) {
                  return OpenVtsPageScaffold(
                      title: l.cameraLive,
                      body: Center(child: Text(l.cameraFailed)));
                }
                final client = ref.watch(apiClientProvider);
                return _Viewer(id, channel, LiveVideoService(client),
                    key: ObjectKey(client));
              })));
    }

    if (iconOnly) {
      return IconButton(
        key: const ValueKey('map-dashcam'),
        style: IconButton.styleFrom(minimumSize: const Size.square(48)),
        tooltip: l.cameraLive,
        icon: const Icon(Icons.videocam_outlined),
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

class _Viewer extends StatefulWidget {
  const _Viewer(this.vehicle, this.camera, this.service, {super.key});
  final int vehicle;
  final VehicleCamera camera;
  final LiveVideoService service;
  @override
  State<_Viewer> createState() => _ViewerState();
}

class _ViewerState extends State<_Viewer> with WidgetsBindingObserver {
  WebViewController? web;
  LiveVideoSession? session;
  Timer? deadline, lease;
  int generation = 0;
  bool sent = false, playing = false, failed = false, paused = false;
  bool current(int version) => mounted && generation == version;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(start());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    release();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if ((state == AppLifecycleState.paused ||
            state == AppLifecycleState.hidden ||
            state == AppLifecycleState.detached) &&
        !paused) {
      release();
      if (mounted) setState(() => paused = true);
    }
  }

  void release() {
    generation++;
    deadline?.cancel();
    lease?.cancel();
    final old = web, previous = session;
    session = null;
    web = null;
    sent = false;
    playing = false;
    if (old != null) {
      unawaited(old.runJavaScript('release()').catchError((Object _) {}));
    }
    if (previous != null) unawaited(widget.service.close(previous));
  }

  void fail(int version) {
    if (!current(version)) return;
    release();
    setState(() => failed = true);
  }

  Future<void> start() async {
    if (web != null) return;
    final version = ++generation;
    if (paused || failed) {
      setState(() {
        paused = failed = false;
      });
    }
    deadline = Timer(const Duration(seconds: 42), () => fail(version));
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
              unawaited(handle(version, message.message)));
      if (!current(version)) return;
      setState(() => web = controller);
      await controller.loadHtmlString(liveCameraDocument);
    } catch (_) {
      fail(version);
    }
  }

  Future<void> handle(int version, String text) async {
    if (!current(version) || text.length > 163840) return;
    try {
      final message = jsonDecode(text) as Map;
      if (message['kind'] == 'failed') {
        fail(version);
        return;
      }
      if (message['kind'] == 'playing' && session != null) {
        deadline?.cancel();
        setState(() => playing = true);
        return;
      }
      if (sent || message['kind'] != 'offer') return;
      sent = true;
      final service = widget.service;
      final opened = await service.open(
          widget.vehicle, widget.camera.number, message['sdp'] as String);
      if (!current(version)) {
        await service.close(opened);
        return;
      }
      session = opened;
      await web!.runJavaScript('answer(${jsonEncode(opened.answer)})');
      if (current(version)) renew(version, opened);
    } catch (_) {
      fail(version);
    }
  }

  void renew(int version, LiveVideoSession active) {
    lease = Timer(const Duration(seconds: 30), () async {
      if (!current(version)) return;
      try {
        await widget.service.renew(active);
        if (current(version)) renew(version, active);
      } catch (_) {
        fail(version);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.widgetL10n, camera = widget.camera;
    return OpenVtsPageScaffold(
        title: camera.name.isEmpty
            ? '${l.cameraLive} · ${camera.number}'
            : camera.name,
        body: failed || paused
            ? Center(
                child: SingleChildScrollView(
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.videocam_off_outlined, size: 36),
                const SizedBox(height: 12),
                Text(paused ? l.cameraPaused : l.cameraFailed,
                    textAlign: TextAlign.center),
                const SizedBox(height: 16),
                FilledButton.icon(
                    onPressed: start,
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(l.retry)),
              ])))
            : Stack(fit: StackFit.expand, children: [
                const ColoredBox(color: Colors.black),
                if (web != null) WebViewWidget(controller: web!),
                if (!playing)
                  IgnorePointer(
                      child: Center(
                          child:
                              Column(mainAxisSize: MainAxisSize.min, children: [
                    const CircularProgressIndicator(color: Colors.white),
                    const SizedBox(height: 12),
                    Text(l.cameraWait,
                        style: const TextStyle(color: Colors.white),
                        textAlign: TextAlign.center),
                  ]))),
              ]));
  }
}
