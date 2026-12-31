import 'dart:io';
import 'dart:isolate';

import 'package:archive/archive_io.dart' show extractFileToDisk;
import 'package:crypto/crypto.dart';
import 'package:path_provider/path_provider.dart';

/// Public model downloads use their own client, with no Fleet API credentials.
class VoiceModels {
  static const _speech =
      'https://huggingface.co/csukuangfj/sherpa-onnx-whisper-base/'
      'resolve/bb53ee204431c90d314c1cc08d28d23e5b7927cc/';
  static const _vad =
      'https://github.com/k2-fsa/sherpa-onnx/releases/download/asr-models/';
  static const _hindi = 'vosk-model-small-hi-0.22';
  static const _hindiZip = (
    'https://alphacephei.com/vosk/models/',
    '$_hindi.zip',
    44458845,
    '7c50a10866889f0ac21d912c20537a055a597ed09fc1d3e5bcd798f9f0017e48'
  );
  static const _hindiFiles = {
    'graph/phones/word_boundary.int': 2481,
    'graph/Gr.fst': 30692365,
    'graph/HCLr.fst': 25289514,
    'graph/disambig_tid.int': 66,
    'am/final.mdl': 15957444,
    'README': 460,
    'conf/model.conf': 289,
    'conf/mfcc.conf': 128,
    'ivector/final.dubm': 168048,
    'ivector/global_cmvn.stats': 1074,
    'ivector/final.ie': 9927287,
    'ivector/final.mat': 44975,
    'ivector/splice.conf': 35,
  };

  // Filename, exact byte count and SHA-256 from the sherpa-onnx releases.
  static const _files = [
    (
      _vad,
      'silero_vad.onnx',
      643854,
      '9e2449e1087496d8d4caba907f23e0bd3f78d91fa552479bb9c23ac09cbb1fd6'
    ),
    (
      _speech,
      'base-tokens.txt',
      816730,
      'b34b360dbb493e781e479794586d661700670d65564001f23024971d1f2fa126'
    ),
    (
      _speech,
      'base-encoder.int8.onnx',
      29120534,
      '0b8fb1304b6109976038efff5ace81720e00386f3ff6b54ee8c75291ca0a1e11'
    ),
    (
      _speech,
      'base-decoder.int8.onnx',
      130672026,
      '9759d217388a01b3a4c7c15533201067b48ae819c4daafc8624e64b9409dc02d'
    ),
  ];

  static const _timeout = Duration(seconds: 30);
  static final _verified = <String, DateTime>{};
  HttpClient? _client;

  void cancel() {
    _client?.close(force: true);
    _client = null;
  }

  // Keep hashing the 130 MB decoder off the UI isolate.
  static Future<bool> _valid(File file, int size, String digest) async {
    final stat = await file.stat();
    if (stat.type != FileSystemEntityType.file || stat.size != size) {
      return false;
    }
    if (_verified[file.path] == stat.modified) return true;
    final hash = await Isolate.run(() => sha256.bind(file.openRead()).single);
    return hash.toString() == digest;
  }

  static Stream<List<int>> _hindiBytes(String path) async* {
    for (final name in _hindiFiles.keys) {
      yield* File('$path/$name').openRead();
    }
  }

  static Future<bool> _hindiReady(String path) async {
    final times = <String, DateTime>{};
    for (final entry in _hindiFiles.entries) {
      final file = File('$path/${entry.key}');
      final stat = await file.stat();
      if (stat.type != FileSystemEntityType.file || stat.size != entry.value) {
        return false;
      }
      times[file.path] = stat.modified;
    }
    if (times.entries.every((e) => _verified[e.key] == e.value)) return true;
    // Digest of the uncompressed entries in the fixed order above.
    final hash = await Isolate.run(() => sha256.bind(_hindiBytes(path)).single);
    if (hash.toString() !=
        '4f30b2480634a3bd36764c83a5b1ebee38cbc9ad9458ec2929d4e2a3a7d298eb') {
      return false;
    }
    _verified.addAll(times);
    return true;
  }

  static Future<void> _installHindi(
      File zip, Directory root, void Function() check) async {
    final temp = await root.createTemp('unpack-');
    try {
      await _extract(zip.path, temp.path);
      check();
      final source = Directory('${temp.path}/$_hindi');
      final target = Directory('${root.path}/$_hindi');
      if (!await _hindiReady(source.path)) {
        throw const HttpException('Hindi model failed verification');
      }
      check();
      if (await target.exists()) await target.delete(recursive: true);
      await source.rename(target.path);
      for (final name in _hindiFiles.keys) {
        _verified['${target.path}/$name'] =
            _verified.remove('${source.path}/$name')!;
      }
      await zip.delete();
    } finally {
      await temp.delete(recursive: true);
    }
  }

  static Future<void> _extract(String zip, String path) =>
      Isolate.run(() => extractFileToDisk(zip, path));

  Future<String> prepare(void Function(double) progress,
      {String language = ''}) async {
    cancel();
    final client = HttpClient()..connectionTimeout = _timeout;
    _client = client;
    void check() {
      if (_client != client) throw const HttpException('Voice setup cancelled');
    }

    try {
      final root = await getApplicationSupportDirectory();
      final dir = await Directory('${root.path}/fleet-voice-v1').create();
      final files = [
        for (final file in _files)
          if (language != 'hi' || file.$1 != _speech) file,
        if (language == 'hi' && !await _hindiReady('${dir.path}/$_hindi'))
          _hindiZip,
      ];
      final total = files.fold<int>(0, (sum, file) => sum + file.$3);
      var done = 0;
      for (final (base, name, size, digest) in files) {
        check();
        final file = File('${dir.path}/$name');
        if (!await _valid(file, size, digest)) {
          check();
          final part = File('${file.path}.${identityHashCode(client)}.part');
          try {
            final request =
                await client.getUrl(Uri.parse('$base$name')).timeout(_timeout);
            final response = await request.close().timeout(_timeout);
            if (response.statusCode != HttpStatus.ok ||
                response.contentLength > size) {
              throw const HttpException('Unable to download voice model');
            }
            var received = 0;
            var reported = 0;
            final chunks = response.timeout(_timeout).map((chunk) {
              check();
              received += chunk.length;
              if (received > size) {
                throw const HttpException('Voice model too large');
              }
              if (received - reported >= 512 * 1024) {
                progress((done + received) / total);
                reported = received;
              }
              return chunk;
            });
            final sink = part.openWrite();
            try {
              await sink.addStream(chunks);
            } finally {
              await sink.close();
            }
            check();
            if (!await _valid(part, size, digest)) {
              throw const HttpException('Voice model failed verification');
            }
            check();
            await part.rename(file.path);
          } finally {
            if (await part.exists()) await part.delete();
          }
        }
        if (name == _hindiZip.$2) {
          await _installHindi(file, dir, check);
        } else {
          _verified[file.path] = await file.lastModified();
        }
        check();
        done += size;
        progress(done / total);
      }
      return dir.path;
    } finally {
      if (_client == client) cancel();
    }
  }
}
