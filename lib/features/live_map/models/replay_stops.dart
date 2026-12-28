import 'dart:math' as math;

import '../../superadmin/models/superadmin_vehicle_model.dart';

/// Visits are numbered in time order before grouping at the same precision as
/// the web map. Only one tappable pin is needed for a return to the same spot.
class ReplayStopLocation {
  ReplayStopLocation(this.visits);
  final List<SuperadminReplayStopMarker> visits;
  SuperadminReplayStopMarker get first => visits.first;
  String get label => visits.length == 1
      ? '${first.number}'
      : '${first.number} +${visits.length - 1}';
}

const _maxSpeed = 3.0;
const _gapMs = 180000;
const _stationaryMeters = 35.0;
const _departureMeters = 100.0;

bool _valid(SuperadminReplayPoint p) =>
    p.hasCoordinates && (p.latitude != 0 || p.longitude != 0);

int? _elapsed(SuperadminReplayPoint a, SuperadminReplayPoint b) {
  final start = a.effectiveTime, end = b.effectiveTime;
  return start == null || end == null
      ? null
      : end.difference(start).inMilliseconds;
}

double _meters(SuperadminReplayPoint a, SuperadminReplayPoint b) {
  if (!_valid(a) || !_valid(b)) return double.infinity;
  const rad = math.pi / 180;
  final x = math.sin((b.latitude - a.latitude) * rad / 2);
  final y = math.sin((b.longitude - a.longitude) * rad / 2);
  final h =
      x * x + math.cos(a.latitude * rad) * math.cos(b.latitude * rad) * y * y;
  return 12742000 * math.asin(math.sqrt(h.clamp(0, 1)));
}

bool _slow(double? speed) => speed != null && speed >= 0 && speed <= _maxSpeed;

bool _stationary(List<SuperadminReplayPoint> points, int i) {
  final point = points[i];
  if (!_valid(point)) return false;
  final next = i + 1 < points.length && !points[i + 1].breakBefore
      ? points[i + 1]
      : null;
  final speed = point.speedKph;
  if (speed != null) {
    // A counted leg between two slow readings is a crawl, not a parked run.
    if (_slow(speed) &&
        next != null &&
        _slow(next.speedKph) &&
        (next.distance ?? 0) > 0) {
      final ms = _elapsed(point, next);
      if (ms != null && ms > 0 && ms <= _gapMs) return false;
    }
    return speed <= _maxSpeed;
  }
  return (i == 0 ||
          point.breakBefore ||
          !_valid(points[i - 1]) ||
          _meters(points[i - 1], point) <= _stationaryMeters) &&
      (next == null ||
          !_valid(next) ||
          _meters(point, next) <= _stationaryMeters);
}

/// Mirrors the web Replay detector in replay-analytics.ts. Process an already
/// authorized route once at load, independently of the playback timer.
List<ReplayStopLocation> replayStopLocations(List<SuperadminReplayPoint> points,
    {int minimumSeconds = 180}) {
  final groups = <String, List<SuperadminReplayStopMarker>>{};
  var start = -1, number = 0;
  var idle = false;

  void finish(int last, int until) {
    final from = start;
    start = -1;
    if (from < 0) return;
    final ms = _elapsed(points[from], points[until]);
    if (ms == null || ms <= 0) return;
    final seconds = (ms / 1000).round();
    if (seconds < minimumSeconds || seconds == 0) return;
    final mid = points[(from + last) ~/ 2];
    if (!_valid(mid)) return;
    final key =
        '${mid.latitude.toStringAsFixed(5)},${mid.longitude.toStringAsFixed(5)}';
    (groups[key] ??= []).add(SuperadminReplayStopMarker(
        number: ++number,
        isIdle: idle && until == last,
        startIndex: from,
        endIndex: last,
        latitude: mid.latitude,
        longitude: mid.longitude,
        startTime: points[from].effectiveTime,
        endTime: points[until].effectiveTime,
        duration: Duration(seconds: seconds)));
  }

  for (var i = 0; i < points.length; i++) {
    final p = points[i];
    final stationary = _stationary(points, i);
    if (i > 0) {
      final prev = points[i - 1];
      final ms = _elapsed(prev, p) ?? 0;
      final gap = ms > _gapMs;
      // When a tracker wakes near the parked fix, use its timestamp only.
      // Never move the stop pin to the first driving position.
      final parked = gap &&
          _meters(prev, p) <=
              (_slow(prev.speedKph) && (p.speedKph ?? 0) > _maxSpeed
                  ? _departureMeters
                  : _stationaryMeters);
      if (parked && start < 0) {
        start = i - 1;
        idle = false;
      }
      if (start >= 0 && (p.breakBefore || !stationary || (gap && !parked))) {
        final departure =
            !p.breakBefore && ms > 0 && !gap && !stationary && p.distance == 0;
        finish(i - 1, parked || departure ? i : i - 1);
      }
    }
    if (!stationary) continue;
    final on = p.acc == true || p.ignition == true;
    idle = start < 0 ? on : idle && on;
    if (start < 0) start = i;
  }
  finish(points.length - 1, points.length - 1);
  return groups.values.map(ReplayStopLocation.new).toList(growable: false);
}
