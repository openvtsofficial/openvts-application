part of '../live_map_screen.dart';

/// Isolate the large, static geometry from vehicle and replay frame rebuilds.
/// Let the initial map, socket and GPS request start before optional reads.
class _LandmarkLayers extends ConsumerStatefulWidget {
  const _LandmarkLayers({required this.settings});
  final _MapVisualSettings settings;
  @override
  ConsumerState<_LandmarkLayers> createState() => _LandmarkLayersState();
}

class _LandmarkLayersState extends ConsumerState<_LandmarkLayers> {
  Timer? _timer;
  int _stage = 0;
  Object? _inputs;
  Widget _layers = const SizedBox.shrink();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 350), (timer) {
      if (!mounted) return;
      setState(() => _stage++);
      if (_stage == 3) timer.cancel();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final geofencesAsync = _stage >= 1 && widget.settings.geofence
        ? ref.watch(liveMapGeofencesProvider)
        : const AsyncData<List<SuperadminMapGeofence>>(
            <SuperadminMapGeofence>[],
          );
    final poisAsync = _stage >= 2 && widget.settings.poi
        ? ref.watch(liveMapPoisProvider)
        : const AsyncData<List<SuperadminMapPoi>>(<SuperadminMapPoi>[]);
    final routesAsync = _stage >= 3 && widget.settings.route
        ? ref.watch(liveMapRoutesProvider)
        : const AsyncData<List<SuperadminMapRoute>>(<SuperadminMapRoute>[]);

    final geofences =
        geofencesAsync.valueOrNull ?? const <SuperadminMapGeofence>[];
    final pois = poisAsync.valueOrNull ?? const <SuperadminMapPoi>[];
    final routes = routesAsync.valueOrNull ?? const <SuperadminMapRoute>[];

    final inputs = (geofences, pois, routes);
    if (_inputs == inputs) return _layers;
    _inputs = inputs;
    final routePolylines = routes
        .where((route) => route.hasPath)
        .map(
          (route) => Polyline(
            points: route.path,
            strokeWidth: 4.5,
            color: const Color(0xFF155EEF).withValues(alpha: 0.88),
          ),
        )
        .toList(growable: false);
    final geofencePolygons = geofences
        .where((geofence) => !geofence.isCircle && geofence.points.length >= 3)
        .map(
          (geofence) => Polygon(
            points: geofence.points,
            color: const Color(0xFF16A34A).withValues(alpha: 0.12),
            borderColor: const Color(0xFF15803D).withValues(alpha: 0.88),
            borderStrokeWidth: 2.2,
          ),
        )
        .toList(growable: false);
    final geofenceCircles = geofences
        .where(
          (geofence) =>
              geofence.isCircle &&
              geofence.center != null &&
              (geofence.radiusMeters ?? 0) > 0,
        )
        .map(
          (geofence) => CircleMarker(
            point: geofence.center!,
            radius: geofence.radiusMeters!,
            useRadiusInMeter: true,
            color: const Color(0xFF16A34A).withValues(alpha: 0.1),
            borderColor: const Color(0xFF15803D).withValues(alpha: 0.8),
            borderStrokeWidth: 2,
          ),
        )
        .toList(growable: false);
    final poiMarkers = pois
        .map(
          (poi) => Marker(
            point: poi.position,
            width: 36,
            height: 36,
            child: _PoiMarker(poi: poi),
          ),
        )
        .toList(growable: false);

    return _layers = Stack(fit: StackFit.expand, children: [
      if (routePolylines.isNotEmpty) PolylineLayer(polylines: routePolylines),
      if (geofencePolygons.isNotEmpty) PolygonLayer(polygons: geofencePolygons),
      if (geofenceCircles.isNotEmpty) CircleLayer(circles: geofenceCircles),
      if (poiMarkers.isNotEmpty) MarkerLayer(markers: poiMarkers),
    ]);
  }
}
