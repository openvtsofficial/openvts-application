import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/shared/widgets/open_vts_tile_layer.dart';

void main() {
  late _Tiles tiles;
  late MapController controller;
  setUp(() {
    tiles = _Tiles();
    controller = MapController();
  });

  Widget map({bool visible = true}) => MaterialApp(
        home: Scaffold(
          body: TickerMode(
            enabled: visible,
            child: FlutterMap(
              mapController: controller,
              options: const MapOptions(initialZoom: 5),
              children: [
                OpenVtsTileLayer(
                  urlTemplate: 'https://tiles.invalid/{z}/{x}/{y}.png',
                  tileProvider: tiles,
                )
              ],
            ),
          ),
        ),
      );

  testWidgets('only failed tiles retry, preserving the camera and loaded tiles',
      (tester) async {
    await tester.pumpWidget(map());
    await tester.pump();
    final center = controller.camera.center;
    final zoom = controller.camera.zoom;
    final successful = tiles.loads - 1;
    expect(successful, greaterThan(0));
    expect(tiles.attempts, 1);
    tiles.online = true;
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(seconds: 1));
    expect(tiles.attempts, 2);
    expect(tiles.loads, successful + 2);
    expect(controller.camera.center, center);
    expect(controller.camera.zoom, zoom);
    expect(find.byKey(const ValueKey('retry-map-tiles')), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('bounded failures expose retry and hidden maps wait for resume',
      (tester) async {
    await tester.pumpWidget(map());
    await tester.pump();
    await tester.pumpWidget(map(visible: false));
    await tester.pump(const Duration(seconds: 12));
    expect(tiles.attempts, 1);
    await tester.pumpWidget(map());
    await tester.pump();
    for (final delay in [2, 4, 8, 20]) {
      await tester.pump(Duration(seconds: delay));
    }
    expect(tiles.attempts, 5);
    final retry = find.byKey(const ValueKey('retry-map-tiles'));
    expect(retry, findsOneWidget);
    tiles.online = true;
    await tester.tap(retry);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(tiles.attempts, 6);
    expect(retry, findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('a closed map cancels pending tile retries', (tester) async {
    await tester.pumpWidget(map());
    await tester.pump();
    expect(tiles.attempts, 1);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 15));
    expect(tiles.attempts, 1);
  });
}

class _Tiles extends TileProvider {
  TileCoordinates? first;
  bool online = false;
  int loads = 0, attempts = 0;

  @override
  ImageProvider getImage(TileCoordinates coordinates, TileLayer options) {
    first ??= coordinates;
    return _Tile(this, coordinates == first);
  }
}

class _Tile extends ImageProvider<_Tile> {
  const _Tile(this.tiles, this.first);
  final _Tiles tiles;
  final bool first;

  @override
  Future<_Tile> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture(this);

  @override
  ImageStreamCompleter loadImage(_Tile key, ImageDecoderCallback decode) {
    tiles.loads++;
    if (first) {
      tiles.attempts++;
      if (!tiles.online) {
        scheduleMicrotask(() => imageCache.evict(key));
        return OneFrameImageStreamCompleter(
            Future<ImageInfo>.error(TimeoutException('tile unavailable')));
      }
    }
    final recorder = ui.PictureRecorder();
    ui.Canvas(recorder);
    final picture = recorder.endRecording();
    final image = picture.toImageSync(1, 1);
    picture.dispose();
    return OneFrameImageStreamCompleter(
        SynchronousFuture(ImageInfo(image: image)));
  }
}
