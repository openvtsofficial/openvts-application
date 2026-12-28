import '../../../core/access/report_catalog.dart';
export '../../../core/access/report_catalog.dart';

typedef Json = Map<String, dynamic>;

Json object(Object? raw) {
  if (raw is! Map) throw const FormatException('Expected a report object');
  return Json.from(raw);
}

List<Json> objects(Object? raw) {
  if (raw is! List) throw const FormatException('Expected a report list');
  return raw.map(object).toList(growable: false);
}

String dayKey(DateTime date) => date.toIso8601String().split('T').first;

class ReportInput {
  const ReportInput(
      {required this.report,
      required this.start,
      required this.end,
      this.scope,
      this.filters = const {},
      this.timed = false});
  final UserReportKey report;
  final DateTime start, end;
  final bool timed;
  final Json? scope;
  final Json filters;

  static const qualityLimits = <String, (int, int, int)>{
    'gapMinutes': (2, 1, 60),
    'delayMinutes': (2, 1, 60),
    'quietHours': (6, 3, 24),
    'jumpKph': (200, 80, 500),
    'driftMeters': (100, 50, 1000),
  };
  static bool validId(Object? id) => (int.tryParse(id.toString()) ?? 0) > 0;
  bool get valid {
    if (end.isBefore(start) || (timed && end == start)) return false;
    final low = filters['dailyStart'], high = filters['dailyEnd'];
    if (low != null || high != null) {
      final pattern = RegExp(r'^([01][0-9]|2[0-3]):[0-5][0-9]$');
      if (low is! String ||
          high is! String ||
          !pattern.hasMatch(low) ||
          !pattern.hasMatch(high) ||
          low == high) {
        return false;
      }
      if (report == UserReportKey.r08 &&
          low.compareTo(high) > 0 &&
          high != '00:00') {
        return false;
      }
    }
    if (report == UserReportKey.r11) {
      final users = filters['userScope'];
      if (users is! Map || scope != null) return false;
      final ids = users['userIds'];
      return ['self', 'all'].contains(users['mode']) ||
          (users['mode'] == 'selected' &&
              ids is List &&
              ids.isNotEmpty &&
              ids.length <= 1000 &&
              ids.toSet().length == ids.length &&
              ids.every(validId));
    }
    final ids = scope?['vehicleIds'];
    if (!(switch (scope?['mode']) {
      'single' => validId(scope?['vehicleId']),
      'all' => true,
      'multiple' => ids is List && ids.isNotEmpty && ids.every(validId),
      'group' => validId(scope?['groupId']),
      _ => false,
    })) {
      return false;
    }
    switch (report) {
      case UserReportKey.r03:
        final keys = filters['landmarkKeys'];
        final radius = filters['poiRadius'] ?? 100;
        return keys is List &&
            keys.isNotEmpty &&
            keys.length <= 50 &&
            radius is int &&
            radius >= 1 &&
            radius <= 10000;
      case UserReportKey.r04:
      case UserReportKey.r10:
        final limit = filters['speedLimit'];
        return limit is num &&
            limit.isFinite &&
            (report == UserReportKey.r10
                ? limit is int && limit >= 1 && limit <= 250
                : limit > 0 &&
                    limit <= 999 &&
                    (limit * 100 - (limit * 100).round()).abs() < 0.000001);
      case UserReportKey.r06:
        final sensors = filters['selections'];
        if (sensors is! List || sensors.isEmpty || sensors.length > 64) {
          return false;
        }
        for (final sensor in sensors) {
          if (sensor is! Map ||
              !validId(sensor['id']) ||
              sensor['updatedAt'] == null) {
            return false;
          }
          final min = sensor['low'], max = sensor['high'];
          if (min != null && (min is! num || !min.isFinite) ||
              max != null && (max is! num || !max.isFinite)) {
            return false;
          }
          if (min is num && max is num && min >= max) return false;
        }
        return true;
      case UserReportKey.r08:
        return !timed &&
            scope?['mode'] == 'single' &&
            dayKey(start) == dayKey(end);
      case UserReportKey.r09:
        return qualityLimits.entries.every((entry) {
          final value = filters[entry.key];
          return value is int &&
              value >= entry.value.$2 &&
              value <= entry.value.$3;
        });
      default:
        return true;
    }
  }

  Json payload(String zone) {
    if (!valid || zone.trim().isEmpty) {
      throw const FormatException('Invalid report settings');
    }
    final from = start.toUtc().toIso8601String(),
        to = end.toUtc().toIso8601String();
    return {
      if (scope != null) 'vehicleScope': scope,
      'dateRange': timed
          ? {'mode': 'dateTime', 'fromISO': from, 'toISO': to}
          : {
              'mode': 'dateOnly',
              'startDate': dayKey(start),
              'endDate': dayKey(end)
            },
      if (timed) ...{'from': from, 'to': to},
      'filters': filters,
      'timeZone': zone,
    };
  }
}

class ReportJob {
  const ReportJob(
      {required this.id,
      required this.key,
      required this.status,
      required this.progress,
      required this.count,
      required this.createdAt,
      this.warning,
      this.message,
      this.period = '',
      this.zone = ''});
  final String id, status, period, zone;
  final UserReportKey key;
  final double progress;
  final int count;
  final String? warning, message;
  final DateTime createdAt;
  bool get active => const {'QUEUED', 'RUNNING', 'CANCELLING'}.contains(status);
  bool get done => status == 'COMPLETED';

  factory ReportJob.parse(dynamic value) {
    final data = object(value);
    final key = UserReportKey.parse(data['reportKey']);
    final id = data['id']?.toString() ?? '';
    final status = data['status'];
    final date = DateTime.tryParse(data['createdAt'].toString());
    if (key == null ||
        date == null ||
        !RegExp(r'^[a-zA-Z0-9_-]{1,100}$').hasMatch(id) ||
        !const {
          'QUEUED',
          'RUNNING',
          'CANCELLING',
          'CANCELLED',
          'COMPLETED',
          'FAILED'
        }.contains(status)) {
      throw const FormatException('Invalid saved report');
    }
    final query = data['query'] as Map?;
    final range = query?['dateRange'] as Map?;
    final first = range?['startDate'] ?? range?['fromISO'];
    final last = range?['endDate'] ?? range?['toISO'];
    return ReportJob(
        id: id,
        key: key,
        status: status,
        createdAt: date.toLocal(),
        count: (data['rowCount'] as num?)?.toInt() ?? 0,
        progress: ((data['progress'] as num?) ?? 0).clamp(0, 100) / 100,
        message: data['message']?.toString(),
        warning: data['warning']?.toString(),
        period: first == null
            ? ''
            : first == last
                ? '$first'
                : '$first – $last',
        zone: query?['timeZone']?.toString() ?? '');
  }
}

class ReportPage {
  const ReportPage(this.rows, this.next, {this.warning});
  final List<Json> rows;
  final String? next, warning;
  factory ReportPage.parse(dynamic value, {String? after}) {
    final data = object(value), meta = object(data['meta']);
    final cursor =
        meta['hasMore'] == true ? meta['nextCursor']?.toString() : null;
    if (meta['hasMore'] == true &&
        (cursor == null ||
            (int.tryParse(cursor) ?? -1) <=
                (int.tryParse(after ?? '') ?? -1))) {
      throw const FormatException('Invalid saved report cursor');
    }
    return ReportPage(objects(data['rows']), cursor,
        warning: meta['warning']?.toString());
  }
}

enum ReportFile { csv, jsonl, xlsx, pdf, html }

Json? journeyQuery(UserReportKey key, Json row) {
  if (!key.supportsJourney ||
      !ReportInput.validId(row['vehicleId']) ||
      row['date'] is! String) {
    return null;
  }
  final field = switch (key) {
    UserReportKey.r02 => 'tripId',
    UserReportKey.r03 => 'visitId',
    UserReportKey.r04 => 'speedId',
    UserReportKey.r05 => 'segmentId',
    _ => null
  };
  if (field != null && (row[field] == null || row[field].toString().isEmpty)) {
    return null;
  }
  return {
    'vehicleId': row['vehicleId'],
    'date': row['date'],
    if (field != null) field: row[field]
  };
}
