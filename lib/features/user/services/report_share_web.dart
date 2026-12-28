import 'dart:typed_data';
import 'dart:ui';
import 'package:share_plus/share_plus.dart';

Future<void> shareReportFile(Stream<List<int>> stream, String fileName,
    Rect origin, bool Function() current) async {
  final output = BytesBuilder(copy: false);
  await for (final chunk in stream) {
    if (!current()) return;
    if (output.length + chunk.length > 20 * 1024 * 1024) {
      throw StateError('Report export too large');
    }
    output.add(chunk);
  }
  if (output.isEmpty) throw const FormatException('Empty export');
  if (!current()) return;
  await Share.shareXFiles([XFile.fromData(output.takeBytes(), name: fileName)],
      fileNameOverrides: [fileName], sharePositionOrigin: origin);
}
