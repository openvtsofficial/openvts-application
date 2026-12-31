import 'dart:isolate';

// Web offers the text conversation without native speech libraries.
void speechWorker((String, String, SendPort) config) =>
    throw UnsupportedError('Offline microphone unavailable on this platform.');
