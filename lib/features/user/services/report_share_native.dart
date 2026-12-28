import 'dart:io';
import 'dart:ui';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

Future<void> shareReportFile(Stream<List<int>> stream, String fileName,
    Rect origin, bool Function() current) async {
  final root = await getTemporaryDirectory();
  final directory = await root.createTemp('report-');
  final file = File('${directory.path}/$fileName');
  try {
    var total = 0;
    final sink = file.openWrite();
    try {
      await sink.addStream(stream.map((bytes) {
        total += bytes.length;
        if (total > 100 * 1024 * 1024 || !current()) {
          throw StateError('Report export stopped');
        }
        return bytes;
      }));
    } finally {
      await sink.close();
    }
    if (total == 0) throw const FormatException('Empty export');
    if (!current()) return;
    await Share.shareXFiles([XFile(file.path)], sharePositionOrigin: origin);
  } finally {
    if (await file.exists()) await file.delete();
    if (await directory.exists()) await directory.delete();
  }
}
