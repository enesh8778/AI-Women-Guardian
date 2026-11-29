import 'package:speech_to_text/speech_to_text.dart';
import 'sos_service.dart';

class VoiceService {
  static final SpeechToText speech = SpeechToText();

  static Future<void> startListening() async {
    bool available = await speech.initialize();

    if (available) {
      speech.listen(
        onResult: (result) async {
          String text = result.recognizedWords.toLowerCase();

          if (text.contains("help me") ||
              text.contains("emergency") ||
              text.contains("save me") ||
              text.contains("sos")) {
            await SOSService.sendSOS();
          }
        },
      );
    }
  }
}