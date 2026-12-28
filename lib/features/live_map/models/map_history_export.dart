import 'dart:convert';
import 'dart:typed_data';

import '../../superadmin/models/superadmin_vehicle_history_model.dart';
import 'map_history_timeline.dart';

String? _iso(DateTime? t) => t?.toUtc().toIso8601String();

/// A local export contains only the day already displayed. Full-resolution
/// files use the authenticated telemetry export jobs instead.
Uint8List mapHistoryExport(MapHistoryTimeline timeline,
    SuperadminVehicleHistoryRequest req, String format) {
  final history = timeline.history;
  final a = history.analytics;
  final analytics = a.source.isNotEmpty
      ? a.source
      : {
          'totalDistanceKm': a.totalDistanceKm,
          'movingTimeSec': a.movingTimeSec,
          'idleTimeSec': a.idleTimeSec,
          'stopTimeSec': a.stopTimeSec,
          'maxSpeedKph': a.maxSpeedKph,
          'avgMovingSpeedKph': a.avgMovingSpeedKph,
          'stopsCount': a.stopsCount,
        };
  final metadata = {
    'vehicleName': req.vehicleLabel,
    'imei': req.imei,
    'dateRange': {'from': _iso(req.from), 'to': _iso(req.to)},
    'exportDate': _iso(DateTime.now()),
    'stopMin': req.stopMinutes,
    'pointsCount': history.pointCount,
    'segmentsCount': timeline.segments.length,
  };
  final segments = timeline.segments.map((s) => <String, Object?>{
        'id': s.id,
        'type': s.rawType,
        'startIndex': s.startIndex,
        'endIndex': s.endIndex,
        'startTime': _iso(s.startTime),
        'endTime': _iso(s.endTime),
        'durationSec': s.durationSec,
        'distanceKm': s.distanceKm,
        'avgSpeedKph': s.avgSpeedKph,
        'maxSpeedKph': s.maxSpeedKph,
        'breakBefore': s.breakBefore,
      });
  final points = history.points.indexed.map((pair) {
    final (i, p) = pair;
    return <String, Object?>{
      'index': i,
      'eventTime': _iso(p.eventTime),
      'serverTime': _iso(p.serverTime),
      'deviceTime': _iso(p.deviceTime),
      'latitude': p.latitude,
      'longitude': p.longitude,
      'speedKph': p.speedKph,
      'course': p.course,
      'ignition': p.ignition,
      'acc': p.acc,
      'satellites': p.satellites,
      'protocol': p.protocol,
      'packetType': p.packetType,
      'valid': p.valid,
      'breakBefore': p.breakBefore,
    };
  });
  if (format == 'json') {
    return utf8.encode(jsonEncode({
      'metadata': metadata,
      'accumulatedData': {
        'analytics': analytics,
        'segments': segments.toList()
      },
      'rawData': {'points': points.toList()}
    }));
  }
  final out = StringBuffer();
  if (format == 'csv') {
    String quote(Object? value) {
      var text = value == null
          ? ''
          : value is Map || value is List
              ? jsonEncode(value)
              : value.toString();
      if (value is String && RegExp(r'^\s*[=+@-]').hasMatch(text)) {
        text = "'$text";
      }
      return '"${text.replaceAll('"', '""')}"';
    }

    void line(Iterable<Object?> values) =>
        out.write('${values.map(quote).join(",")}\r\n');
    void table(String name, Iterable<Map<String, Object?>> rows) {
      line([name]);
      var first = true;
      for (final row in rows) {
        if (first) {
          line(row.keys);
          first = false;
        }
        line(row.values);
      }
    }

    line(['History Export']);
    for (final entry in metadata.entries) {
      line([entry.key, entry.value]);
    }
    line(['Analytics Summary']);
    for (final entry in analytics.entries) {
      line([entry.key, entry.value]);
    }
    table('Segments Data', segments);
    table('Raw Data', points);
  } else if (format == 'kml') {
    String xml(Object? value) => const HtmlEscape().convert(value
        .toString()
        .replaceAll(RegExp(r'[\x00-\x08\x0b\x0c\x0e-\x1f]'), ''));
    out.writeln(
        '<?xml version="1.0" encoding="UTF-8"?><kml xmlns="http://www.opengis.net/kml/2.2"><Document>');
    out.writeln('<name>${xml(req.vehicleLabel)}</name><ExtendedData>');
    for (final entry in analytics.entries) {
      out.writeln(
          '<Data name="${xml(entry.key)}"><value>${xml(jsonEncode(entry.value))}</value></Data>');
    }
    out.writeln('</ExtendedData>');
    for (final leg in historyLegs(history)) {
      out.writeln('<Placemark><name>Route</name><LineString><coordinates>');
      for (final p in leg) {
        out.writeln('${p.longitude},${p.latitude},0');
      }
      out.writeln('</coordinates></LineString></Placemark>');
    }
    for (final item in timeline.rows) {
      final p = item.position;
      if (p == null) continue;
      out.writeln('<Placemark><name>${item.title} ${item.number ?? ""}</name>'
          '<description>${_iso(item.start) ?? ""} ${xml(item.address)}</description>'
          '<Point><coordinates>${p.longitude},${p.latitude},0</coordinates></Point></Placemark>');
    }
    out.write('</Document></kml>');
  } else {
    throw ArgumentError.value(format);
  }
  return utf8.encode(out.toString());
}
