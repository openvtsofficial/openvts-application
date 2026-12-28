import 'package:flutter/foundation.dart' show mergeSort;

import '../../live_map/models/map_history_timeline.dart';
import '../../superadmin/models/superadmin_vehicle_history_model.dart';
import 'fleet_entry.dart';

typedef HistoryPlace = ({String? address, FleetPosition? point});

HistoryPlace _place(String? address, double? lat, double? lng) => (
      address: fleetAddressText(address),
      point: lat != null &&
              lng != null &&
              lat.abs() <= 90 &&
              lng.abs() <= 180 &&
              (lat != 0 || lng != 0)
          ? (lat: lat, lng: lng)
          : null,
    );

class FleetHistoryEvent {
  const FleetHistoryEvent({
    required this.start,
    required this.origin,
    this.destination,
    this.end,
    this.status,
    this.title = '',
    this.duration,
    this.distance,
    this.speed,
    this.peak,
  });

  final DateTime? start, end;
  final FleetStatus? status;
  final String title;
  final HistoryPlace origin;
  final HistoryPlace? destination;
  final int? duration;
  final double? distance, speed, peak;

  // Reject malformed or unproven stops. Use both ends when available.
  static List<FleetHistoryEvent> from(SuperadminVehicleHistory history) {
    final events = <FleetHistoryEvent>[];
    final points = history.points;
    SuperadminVehicleHistoryPoint? point(int? index) =>
        index == null || index < 0 || index >= points.length
            ? null
            : points[index];
    final markers = {
      for (final m in history.stopMarkers)
        if (m.segmentId.isNotEmpty) m.segmentId: m
    };
    void add(
        {required DateTime? start,
        required DateTime? end,
        required int? seconds,
        required FleetStatus? status,
        required HistoryPlace origin,
        HistoryPlace? destination,
        String title = '',
        double? distance,
        double? average,
        double? peak}) {
      final span =
          start != null && end != null ? end.difference(start).inSeconds : null;
      final duration = seconds ?? span;
      if (status == FleetStatus.stopped || status == FleetStatus.idle) {
        if (!qualifiesHistoryStop(duration, start, end)) {
          return;
        }
      }
      final delta = duration != null && duration >= 0
          ? Duration(seconds: duration)
          : null;
      events.add(FleetHistoryEvent(
          start: start ?? (delta == null ? null : end?.subtract(delta)),
          end: end ?? (delta == null ? null : start?.add(delta)),
          duration: duration,
          status: status,
          title: title,
          origin: origin,
          destination: destination,
          distance: distance,
          speed: average,
          peak: peak));
    }

    if (history.segments.isNotEmpty) {
      for (final segment in history.segments) {
        final a = point(segment.startIndex), b = point(segment.endIndex);
        final marker = markers[segment.id];
        final stop = segment.kind == SuperadminVehicleHistorySegmentKind.stop;
        final origin = _place(
            fleetAddressText(segment.address) ??
                fleetAddressText(marker?.address) ??
                a?.address,
            segment.latitude ??
                marker?.latitude ??
                segment.startLatitude ??
                a?.latitude,
            segment.longitude ??
                marker?.longitude ??
                segment.startLongitude ??
                a?.longitude);
        add(
          start: segment.startTime ??
              marker?.startTime ??
              a?.eventTime ??
              a?.timestamp,
          // A single sampled point is not an observed end. Use the
          // segment's measured duration to reconstruct that endpoint.
          end: segment.endTime ??
              marker?.endTime ??
              (stop && segment.startIndex == segment.endIndex
                  ? null
                  : b?.eventTime ?? b?.timestamp),
          seconds: segment.durationSec ?? marker?.durationSec,
          status: switch (segment.type) {
            SuperadminVehicleHistorySegmentType.drive => FleetStatus.running,
            SuperadminVehicleHistorySegmentType.idle => FleetStatus.idle,
            SuperadminVehicleHistorySegmentType.stop => FleetStatus.stopped,
            _ => null,
          },
          title: segment.rawType, origin: origin,
          destination: stop
              ? null
              : _place(b?.address, segment.endLatitude ?? b?.latitude,
                  segment.endLongitude ?? b?.longitude),
          distance: segment.distanceKm, average: segment.avgSpeedKph,
          peak: segment.maxSpeedKph,
        );
      }
    } else if (history.stopMarkers.isNotEmpty) {
      for (final stop in history.stopMarkers) {
        add(
            start: stop.startTime,
            end: stop.endTime,
            seconds: stop.durationSec,
            status: stop.type == SuperadminVehicleHistoryStopMarkerType.idle
                ? FleetStatus.idle
                : FleetStatus.stopped,
            origin: _place(stop.address, stop.latitude, stop.longitude));
      }
    } else {
      for (final point in points) {
        events.add(FleetHistoryEvent(
            start: point.eventTime ?? point.timestamp,
            title: point.eventLabel,
            origin: _place(point.address, point.latitude, point.longitude),
            speed: point.speedKph));
      }
    }
    // The sheet and its limited address batch both start with recent events.
    // Preserve source order for ties and keep undated entries at the bottom.
    mergeSort(events, compare: (a, b) {
      final left = a.start ?? a.end;
      final right = b.start ?? b.end;
      if (left == null) return right == null ? 0 : 1;
      if (right == null) return -1;
      return right.compareTo(left);
    });
    return events;
  }
}
