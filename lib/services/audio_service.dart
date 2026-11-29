import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';

class AudioService {
  static final AudioRecorder recorder = AudioRecorder();

  static Future<bool> startRecording() async {
    try {
      final hasPermission =
          await recorder.hasPermission();

      if (!hasPermission) {
        return false;
      }

      final dir =
          await getApplicationDocumentsDirectory();

      final filePath =
          '${dir.path}/evidence_'
          '${DateTime.now().millisecondsSinceEpoch}.m4a';

      await recorder.start(
        const RecordConfig(
          encoder: AudioEncoder.aacLc,
          bitRate: 128000,
          sampleRate: 44100,
        ),
        path: filePath,
      );

      return true;
    } catch (e) {
      print("Audio recording error: $e");
      return false;
    }
  }

  static Future<String?> stopRecording() async {
    try {
      return await recorder.stop();
    } catch (e) {
      print("Stop recording error: $e");
      return null;
    }
  }
}