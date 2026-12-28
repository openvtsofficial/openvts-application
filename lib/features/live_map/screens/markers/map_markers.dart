part of '../live_map_screen.dart';

enum _HistoryMapMarkerKind { start, end }

class _HistoryMapMarker extends StatelessWidget {
  const _HistoryMapMarker(
      {required this.kind, required this.isSelected, required this.onTap});
  final _HistoryMapMarkerKind kind;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final start = kind == _HistoryMapMarkerKind.start;
    return Semantics(
        button: true,
        selected: isSelected,
        label: start
            ? context.widgetL10n.fleetHistoryStartPoint
            : context.widgetL10n.fleetHistoryEndPoint,
        child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onTap,
            child: Center(
                child: Container(
                    width: isSelected ? 36 : 28,
                    height: isSelected ? 36 : 28,
                    decoration: BoxDecoration(
                        color: start ? scheme.surface : scheme.onSurface,
                        shape: BoxShape.circle,
                        border: Border.all(
                            width: isSelected ? 3 : 2,
                            color: start ? scheme.onSurface : scheme.surface),
                        boxShadow: [
                          BoxShadow(
                              blurRadius: 4,
                              color: scheme.shadow.withValues(alpha: .2))
                        ]),
                    child: Icon(
                        start ? Icons.play_arrow_rounded : Icons.flag_rounded,
                        color: start ? scheme.onSurface : scheme.surface,
                        size: 16)))));
  }
}

class _HistoryEndpoints extends StatelessWidget {
  const _HistoryEndpoints(this.timeline, this.selection, this.select);
  final MapHistoryTimeline timeline;
  final String? selection;
  final ValueChanged<String> select;
  @override
  Widget build(BuildContext context) {
    final a = timeline.byId['start']?.position,
        b = timeline.byId['end']?.position;
    if (a == null || b == null) return const SizedBox.shrink();
    final camera = MapCamera.of(context);
    final close = camera.project(a).distanceTo(camera.project(b)) < 48;
    return MarkerLayer(markers: [
      for (final kind in _HistoryMapMarkerKind.values)
        Marker(
            point: kind == _HistoryMapMarkerKind.start ? a : b,
            width: 48,
            height: 48,
            alignment: !close
                ? Alignment.center
                : kind == _HistoryMapMarkerKind.start
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
            child: _HistoryMapMarker(
                kind: kind,
                isSelected: selection == kind.name,
                onTap: () => select(kind.name))),
    ]);
  }
}
