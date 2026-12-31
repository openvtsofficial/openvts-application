import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:http/http.dart' as http;

import '../../core/providers/network_status.dart';
import '../helpers/widget_localizations.dart';

/// Keep one network client per mounted map layer. Only retry failed tiles
/// still owned by the layer, leaving decoded tiles and the camera untouched.
class OpenVtsTileLayer extends StatefulWidget {
  const OpenVtsTileLayer({
    super.key,
    required this.urlTemplate,
    this.subdomains = const ['a', 'b', 'c'],
    this.tileProvider,
    this.showRetry = true,
  });

  final String urlTemplate;
  final List<String> subdomains;
  final TileProvider? tileProvider;
  final bool showRetry;

  @override
  State<OpenVtsTileLayer> createState() => _OpenVtsTileLayerState();
}

class _OpenVtsTileLayerState extends State<OpenVtsTileLayer>
    with WidgetsBindingObserver {
  // TileLayer owns disposal of the provider.
  late final _provider =
      widget.tileProvider ?? NetworkTileProvider(httpClient: _TileClient());
  final _failed = Map<TileImage, Timer?>.identity();
  final _attempts = Expando<int>();
  bool _showRetry = false;
  bool _offline = false, _visible = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final offline = NetworkStatus.offlineOf(context);
    final visible = TickerMode.valuesOf(context).enabled;
    final resume = (_offline && !offline) || (!_visible && visible);
    _offline = offline;
    _visible = visible;
    if (resume) _resume();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _resume();
  }

  bool get _canLoad {
    final state = WidgetsBinding.instance.lifecycleState;
    return mounted &&
        !_offline &&
        _visible &&
        (state == null ||
            state == AppLifecycleState.resumed ||
            state == AppLifecycleState.inactive);
  }

  void _resume() {
    if (_failed.isEmpty || !_canLoad) return;
    for (final tile in _failed.keys.toList(growable: false)) {
      _attempts[tile] = 0;
      _failed[tile]?.cancel();
      _failed[tile] = Timer(Duration.zero, () => _reload(tile));
    }
    _updateRetryButton();
  }

  void _onError(TileImage tile, Object error, StackTrace? stack) {
    if (!mounted ||
        tile.cancelLoading.isCompleted ||
        _failed.containsKey(tile)) {
      return;
    }
    final attempt = _attempts[tile] ?? 0;
    if (_attempts[tile] == null) {
      tile.cancelLoading.future.then((_) => _forget(tile));
    }
    _attempts[tile] = attempt + 1;
    if (!_canLoad || attempt >= 3 || error is _RejectedTile) {
      _failed[tile] = null;
      scheduleMicrotask(_updateRetryButton);
      return;
    }
    _failed[tile] = Timer(Duration(seconds: 2 << attempt), () => _reload(tile));
  }

  void _forget(TileImage tile) {
    _failed.remove(tile)?.cancel();
    _updateRetryButton();
  }

  void _updateRetryButton() {
    if (!mounted) return;
    final show = _failed.containsValue(null);
    if (show != _showRetry) setState(() => _showRetry = show);
  }

  void _reload(TileImage tile) {
    if (!_canLoad) {
      _failed[tile] = null;
      _updateRetryButton();
      return;
    }
    _forget(tile);
    if (tile.loadError && !tile.cancelLoading.isCompleted) tile.load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    for (final timer in _failed.values) {
      timer?.cancel();
    }
    _failed.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(fit: StackFit.expand, children: [
        TileLayer(
          urlTemplate: widget.urlTemplate,
          subdomains: widget.subdomains,
          userAgentPackageName: 'com.openvts.app',
          tileProvider: _provider,
          // Prioritize what is on screen. Keep the nearest ring when panning.
          panBuffer: 0,
          keepBuffer: 1,
          evictErrorTileStrategy: EvictErrorTileStrategy.dispose,
          errorTileCallback: _onError,
        ),
        if (widget.showRetry && _showRetry && !_offline)
          Positioned(
            bottom: 12,
            left: 12,
            child: SafeArea(
              child: ActionChip(
                key: const ValueKey('retry-map-tiles'),
                avatar: const Icon(Icons.map_outlined, size: 18),
                label: Text(context.widgetL10n.retry),
                onPressed: _resume,
              ),
            ),
          ),
      ]);
}

/// Bound both the response headers and the image body. Abort the old transfer
/// before a retry so a stalled connection cannot keep consuming mobile data.
class _TileClient extends http.BaseClient {
  final _client = http.Client();

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) =>
      _client.send(request);

  @override
  Future<http.Response> get(Uri url, {Map<String, String>? headers}) async {
    final abort = Completer<void>();
    final request =
        http.AbortableRequest('GET', url, abortTrigger: abort.future);
    if (headers != null) request.headers.addAll(headers);
    final response = await send(request)
        .then(http.Response.fromStream)
        .timeout(const Duration(seconds: 15), onTimeout: () {
      abort.complete();
      throw TimeoutException('Map tile timed out');
    });
    final code = response.statusCode;
    if ((code >= 400 && code < 500 && code != 408) ||
        (code >= 400 && response.headers.containsKey('retry-after'))) {
      throw const _RejectedTile();
    }
    return response;
  }

  @override
  void close() => _client.close();
}

class _RejectedTile implements Exception {
  const _RejectedTile();
}
