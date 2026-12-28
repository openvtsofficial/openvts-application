import 'dart:math' as math;

import 'package:latlong2/latlong.dart';

import '../../superadmin/models/superadmin_vehicle_history_model.dart';
import '../../superadmin/models/superadmin_vehicle_model.dart';
import 'replay_stops.dart';

const historyStopMinutes = 3;

/// The server can round 179.6 seconds up to 180. Where both endpoints
/// exist, require the observed interval to satisfy the threshold too.
bool qualifiesHistoryStop(int? duration, DateTime? start, DateTime? end,
    {int minutes = historyStopMinutes}) {
  final minimum = math.max(historyStopMinutes, minutes) * 60;
  final elapsed =
      start == null || end == null ? null : end.difference(start).inSeconds;
  return (duration ?? elapsed ?? 0) >= minimum &&
      (elapsed == null || elapsed >= minimum);
}

({DateTime from, DateTime to}) historyDay(DateTime day, DateTime now) {
  final from = DateTime(day.year, day.month, day.day);
  // Calendar arithmetic also covers local days with a daylight-saving change.
  final end = DateTime(day.year, day.month, day.day + 1)
      .subtract(const Duration(milliseconds: 1));
  return (from: from, to: end.isAfter(now) ? now : end);
}

class MapHistoryEntry {
  const MapHistoryEntry(this.id, this.title, this.start,
      {this.end,
      this.position,
      this.address = '',
      this.number,
      this.seconds,
      this.km,
      this.average,
      this.maximum,
      this.first,
      this.last});
  final String id, title, address;
  final DateTime? start, end;
  final LatLng? position;
  final int? number, seconds, first, last;
  final double? km, average, maximum;
  bool get running => first != null;
}

/// Keep server indexes intact. A GPS break must not be rendered as a journey.
Iterable<List<LatLng>> historyLegs(SuperadminVehicleHistory history,
    [MapHistoryEntry? section]) sync* {
  final points = history.points;
  final last = math.min(section?.last ?? points.length - 1, points.length - 1);
  var line = <LatLng>[];
  for (int i = section?.first ?? 0; i <= last; i++) {
    final point = points[i];
    if (point.breakBefore || !point.hasCoordinates) {
      if (line.length >= 2) yield line;
      line = [];
    }
    if (point.hasCoordinates) {
      line.add(LatLng(point.latitude!, point.longitude!));
    }
  }
  if (line.length >= 2) yield line;
}

class MapHistoryTimeline {
  final SuperadminVehicleHistory history;
  final rows = <MapHistoryEntry>[];
  final pins = <ReplayStopLocation>[];
  final byNumber = <int, MapHistoryEntry>{};
  final byId = <String, MapHistoryEntry>{};
  final segments = <SuperadminVehicleHistorySegment>[];

  MapHistoryTimeline(this.history) {
    final points = history.points;
    final markers = {
      for (final marker in history.stopMarkers)
        if (marker.hasCoordinates) marker.segmentId: marker
    };
    void endpoint(String id, String label, SuperadminVehicleHistoryPoint? p) {
      if (p != null) {
        rows.add(MapHistoryEntry(
            id, label, p.eventTime ?? p.deviceTime ?? p.serverTime,
            position: LatLng(p.latitude!, p.longitude!), address: p.address));
      }
    }

    endpoint('start', 'Start Point', history.startPoint);
    // Match the web timeline: short stops disappear before drives are merged.
    for (final segment in history.segments) {
      final a = segment.startIndex, b = segment.endIndex;
      if (a == null || b == null || a < 0 || b < a) continue;
      if (segment.type == SuperadminVehicleHistorySegmentType.drive ||
          (segment.kind == SuperadminVehicleHistorySegmentKind.stop &&
              qualifiesHistoryStop(
                  segment.durationSec, segment.startTime, segment.endTime,
                  minutes: history.request.stopMinutes))) {
        segments.add(segment);
      }
    }
    var number = 0;
    for (var i = 0; i < segments.length;) {
      final s = segments[i++];
      final a = s.startIndex!, b = s.endIndex!;
      if (s.type == SuperadminVehicleHistorySegmentType.drive) {
        var seconds = 0, weighted = 0.0, km = 0.0;
        double? peak;
        var last = s;
        while (true) {
          final duration = last.durationSec ?? 0;
          seconds += duration;
          weighted += (last.avgSpeedKph ?? 0) * duration;
          km += last.distanceKm ?? 0;
          if (last.maxSpeedKph != null) {
            peak = math.max(peak ?? 0.0, last.maxSpeedKph!);
          }
          if (i == segments.length ||
              segments[i].breakBefore ||
              segments[i].type != SuperadminVehicleHistorySegmentType.drive) {
            break;
          }
          last = segments[i++];
        }
        rows.add(MapHistoryEntry(
            'running-$a-${last.endIndex}', 'Running', s.startTime,
            end: last.endTime,
            seconds: seconds,
            km: km,
            maximum: peak,
            average: seconds > 0 && weighted > 0 ? weighted / seconds : null,
            first: a,
            last: last.endIndex));
        continue;
      }
      final marker = markers[s.id];
      final mid = (a + b) ~/ 2;
      final p = mid < points.length ? points[mid] : null;
      final position = marker != null
          ? LatLng(marker.latitude!, marker.longitude!)
          : s.hasCoordinates
              ? LatLng(s.latitude!, s.longitude!)
              : p?.hasCoordinates == true
                  ? LatLng(p!.latitude!, p.longitude!)
                  : null;
      final idle = s.type == SuperadminVehicleHistorySegmentType.idle;
      final entry = MapHistoryEntry('segment-${s.id.isEmpty ? '$a-$b' : s.id}',
          idle ? 'Idle' : 'Stop', s.startTime,
          end: s.endTime,
          seconds: s.durationSec,
          position: position,
          number: ++number,
          address: [s.address, marker?.address ?? '', p?.address ?? '']
              .firstWhere((v) => v.trim().isNotEmpty, orElse: () => ''));
      rows.add(entry);
      byNumber[number] = entry;
      if (position != null) {
        pins.add(ReplayStopLocation([
          SuperadminReplayStopMarker(
              number: number,
              isIdle: idle,
              startIndex: a,
              endIndex: b,
              latitude: position.latitude,
              longitude: position.longitude,
              startTime: s.startTime,
              endTime: s.endTime,
              duration: s.duration ?? s.endTime!.difference(s.startTime!))
        ]));
      }
    }
    endpoint('end', 'End Point', history.endPoint);
    for (final row in rows) {
      byId[row.id] = row;
    }
  }

  List<LatLng> focus(MapHistoryEntry? row) {
    if (row?.position != null) return [row!.position!];
    final points = history.points;
    final a = row?.first ?? 0,
        b = math.min(row?.last ?? points.length - 1, points.length - 1);
    return [
      for (int i = a; i <= b; i++)
        if (points[i].hasCoordinates)
          LatLng(points[i].latitude!, points[i].longitude!)
    ];
  }
}
