/// The terminal serves short windows within one local-time selection. Only
/// UTC instants cross the API, including when the phone changes timezone.
class VideoReplay {
  VideoReplay(DateTime from, DateTime to,
      {DateTime? cursor, this.speed = 1, this.hd = false})
      : from = _millis(from),
        to = _millis(to),
        cursor = _millis(cursor ?? from) {
    if (!validRange(this.from, this.to) ||
        !contains(this.cursor) ||
        !speeds.contains(speed)) {
      throw const FormatException('Invalid playback selection');
    }
  }

  // V2 uses JavaScript Date. Without normalizing Dart's microseconds, the
  // first window echoed by the server can appear to precede the selection.
  static DateTime _millis(DateTime value) =>
      DateTime.fromMillisecondsSinceEpoch(value.millisecondsSinceEpoch,
          isUtc: value.isUtc);

  factory VideoReplay.recent(DateTime now, {bool hd = false}) {
    final end = now.subtract(const Duration(minutes: 1));
    return VideoReplay(end.subtract(const Duration(minutes: 5)), end, hd: hd);
  }

  /// Keep the selected GPS instant inside the server's 24 hour limit, even
  /// on a 25 hour local day. Video uses the same event time as the map HUD.
  factory VideoReplay.forMap(DateTime from, DateTime to, DateTime point,
      {int speed = 1, bool hd = false}) {
    final start = _millis(from);
    final end = _millis(to);
    if (end.difference(start) < const Duration(seconds: 1)) {
      throw const FormatException('Invalid map replay interval');
    }
    final cursor = point.millisecondsSinceEpoch
        .clamp(start.millisecondsSinceEpoch, end.millisecondsSinceEpoch);
    const day = Duration(hours: 24);
    final first = cursor >= start.add(day).millisecondsSinceEpoch
        ? end.subtract(day)
        : start;
    final last = end.isAfter(first.add(day)) ? first.add(day) : end;
    return VideoReplay(first, last, speed: speed == 16 ? 10 : speed, hd: hd)
        .atFix(DateTime.fromMillisecondsSinceEpoch(cursor));
  }

  // The server rewinds an entire window for the final second. A GPS point
  // right at the end should preview that second instead of restarting the day.
  VideoReplay atFix(DateTime point) => at(point
      .difference(from)
      .inMilliseconds
      .clamp(0, (length - 1001).clamp(0, length)));

  final DateTime from, to, cursor;
  final int speed;
  final bool hd;
  static const speeds = [1, 2, 4, 8, 10];
  static bool validRange(DateTime from, DateTime to) =>
      to.difference(from) >= const Duration(seconds: 1) &&
      to.difference(from) <= const Duration(hours: 24);

  bool contains(DateTime point) => !point.isBefore(from) && !point.isAfter(to);
  bool get ended => !cursor.isBefore(to);
  int get length => to.difference(from).inMilliseconds;
  int get offset => cursor.difference(from).inMilliseconds;
  String get cursorISO => cursor.toUtc().toIso8601String();

  VideoReplay at(int milliseconds, {int? speed, bool? hd}) => VideoReplay(
      from, to,
      cursor: from.add(Duration(milliseconds: milliseconds.clamp(0, length))),
      speed: speed ?? this.speed,
      hd: hd ?? this.hd);

  Map<String, dynamic> get options => {
        'cursorISO': cursorISO,
        'speed': speed,
        'quality': hd ? 'hd' : 'optimized',
      };

  Map<String, dynamic> get request => {
        'fromISO': from.toUtc().toIso8601String(),
        'toISO': to.toUtc().toIso8601String(),
        ...options,
      };
}

class VideoWindow {
  const VideoWindow(this.from, this.to);
  final DateTime from, to;

  factory VideoWindow.parse(dynamic data, VideoReplay selection) {
    final from =
        data is Map ? DateTime.tryParse('${data['windowFromISO']}') : null;
    final to = data is Map ? DateTime.tryParse('${data['windowToISO']}') : null;
    if (from == null ||
        to == null ||
        !from.isBefore(to) ||
        !selection.contains(from) ||
        !selection.contains(to) ||
        selection.cursor.isBefore(from) ||
        selection.cursor.isAfter(to)) {
      throw const FormatException('Invalid playback window');
    }
    return VideoWindow(from, to);
  }

  // Same lead time as the V2 player. Never re-request the final window.
  bool needsNext(VideoReplay selection) =>
      to.isBefore(selection.to) &&
      to.difference(selection.cursor) <=
          Duration(seconds: (selection.speed * 4).clamp(10, 40));
}

/// Indexed once per GPS recording. Frame reports only move the map when
/// the next actual fix is reached, including across long gaps in GPS data.
class VideoRouteTimeline {
  VideoRouteTimeline(Iterable<DateTime?> fixes) {
    var index = 0;
    for (final fix in fixes) {
      if (fix != null) _times.add((fix.millisecondsSinceEpoch, index));
      index++;
    }
    _times.sort(
        (a, b) => a.$1 == b.$1 ? a.$2.compareTo(b.$2) : a.$1.compareTo(b.$1));
  }
  final _times = <(int, int)>[];

  int? indexAt(DateTime cursor) {
    if (_times.isEmpty) return null;
    var low = 0, high = _times.length;
    while (low < high) {
      final mid = (low + high) >> 1;
      if (_times[mid].$1 <= cursor.millisecondsSinceEpoch) {
        low = mid + 1;
      } else {
        high = mid;
      }
    }
    return _times[low == 0 ? 0 : low - 1].$2;
  }
}
