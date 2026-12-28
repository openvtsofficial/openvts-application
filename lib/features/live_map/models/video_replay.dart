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
