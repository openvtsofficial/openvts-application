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

  static List<FleetHistoryEvent> from(SuperadminVehicleHistory history) {
    final events = <FleetHistoryEvent>[];
    final breaks = <FleetHistoryEvent>{};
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
        bool breakBefore = false,
        String title = '',
        double? distance,
        double? average,
        double? peak}) {
      final span =
          start != null && end != null ? end.difference(start).inSeconds : null;
      final duration = seconds ?? span;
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
      if (breakBefore) breaks.add(events.last);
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
          breakBefore: segment.breakBefore || a?.breakBefore == true,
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
    return _timeline(events, breaks, history.request.stopMinutes);
  }

  // Walk from latest to earliest. A short stop is hidden, but a break on
  // that stop must still separate the drives on either side of it.
  static List<FleetHistoryEvent> _timeline(List<FleetHistoryEvent> events,
      Set<FleetHistoryEvent> breaks, int stopMinutes) {
    final rows = <FleetHistoryEvent>[];
    final drives = <FleetHistoryEvent>[];
    var interrupted = false;
    DateTime? nextStart;
    void flush() {
      if (drives.isEmpty) return;
      rows.add(drives.length == 1 ? drives.single : _combineDrives(drives));
      drives.clear();
    }

    for (final event in events) {
      final end = event.end;
      // Older payloads can omit breakBefore. Check consecutive *source*
      // intervals so a known short pause never becomes a GPS outage.
      if (nextStart != null &&
          end != null &&
          nextStart.difference(end) >
              const Duration(minutes: historyStopMinutes)) {
        interrupted = true;
      }
      nextStart = event.start;
      if ((event.status == FleetStatus.stopped ||
              event.status == FleetStatus.idle) &&
          !qualifiesHistoryStop(event.duration, event.start, event.end,
              minutes: stopMinutes)) {
        interrupted |= breaks.contains(event);
        continue;
      }
      if (event.status != FleetStatus.running) {
        flush();
        rows.add(event);
      } else {
        if (drives.isNotEmpty && interrupted) {
          final from = event.end, to = drives.last.start;
          final gap = from != null && to != null && to.isAfter(from)
              ? to.difference(from)
              : null;
          flush();
          rows.add(FleetHistoryEvent(
              status: FleetStatus.noData,
              start: gap == null ? null : from,
              end: gap == null ? null : to,
              duration: gap?.inSeconds,
              origin: (address: null, point: null)));
        }
        drives.add(event);
      }
      interrupted = breaks.contains(event);
    }
    flush();
    return rows;
  }

  // The displayed time range includes brief pauses, but running seconds
  // and average speed use only measured driving intervals.
  static FleetHistoryEvent _combineDrives(List<FleetHistoryEvent> drives) {
    final first = drives.last, last = drives.first;
    int? seconds;
    double? distance, peak;
    var weightedSpeed = 0.0, weight = 0;
    for (final drive in drives) {
      final duration = drive.duration, speed = drive.speed;
      if (duration != null && duration >= 0) {
        seconds = (seconds ?? 0) + duration;
        if (speed != null && speed.isFinite && speed >= 0) {
          weightedSpeed += speed * duration;
          weight += duration;
        }
      }
      final km = drive.distance, maximum = drive.peak;
      if (km != null && km.isFinite && km >= 0) distance = (distance ?? 0) + km;
      if (maximum != null &&
          maximum.isFinite &&
          maximum >= 0 &&
          (peak == null || maximum > peak)) {
        peak = maximum;
      }
    }
    return FleetHistoryEvent(
        start: first.start,
        end: last.end,
        status: FleetStatus.running,
        title: first.title,
        origin: first.origin,
        destination: last.destination,
        duration: seconds,
        distance: distance,
        speed: weight > 0 ? weightedSpeed / weight : null,
        peak: peak);
  }
}
