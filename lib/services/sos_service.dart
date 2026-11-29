import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

class SOSService {
  static Future<void> sendSOS() async {

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    String mapLink =
        "https://www.google.com/maps?q=${position.latitude},${position.longitude}";

    String message =
        "🚨 EMERGENCY ALERT 🚨\n\n"
        "I need help.\n\n"
        "My Location:\n$mapLink";

    List<String> phones = ["6381045262", "9092604635","9894580299"]; // Replace with the emergency contact numbers

    for (String phone in phones) {
      
      final Uri whatsappUri = Uri.parse(
        "https://wa.me/$phone?text=${Uri.encodeComponent(message)}",
      );

      await launchUrl(
        whatsappUri,
        mode: LaunchMode.externalApplication,
      );
    }
  }
}