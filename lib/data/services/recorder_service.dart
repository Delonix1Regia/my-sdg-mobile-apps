import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class RecorderService {
  final AudioRecorder _recorder = AudioRecorder();
  String? _filePath;

  Future<void> init() async {
    final hasPermission = await _recorder.hasPermission();
    if (!hasPermission) {
      throw Exception("Recorder permission not granted!");
    }
  }

  Future<String?> startRecording() async {
    final dir = await getTemporaryDirectory();
    _filePath = '${dir.path}/audio.wav';

    await _recorder.start(
      const RecordConfig(
        encoder: AudioEncoder.wav, 
        sampleRate: 16000, 
        bitRate: 256000, 
      ),
      path: _filePath!,
    );

    return _filePath;
  }

  Future<void> stopRecording() async {
    await _recorder.stop();
  }

  void dispose() {
    _recorder.dispose();
  }
}
