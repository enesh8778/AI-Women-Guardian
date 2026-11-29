import 'package:flutter/material.dart';
import 'screens/contacts_screen.dart';
import 'services/location_service.dart';
import 'services/whatsapp_service.dart';
import 'screens/map_screen.dart';
import 'services/sos_service.dart';
import 'services/voice_service.dart';
import 'services/audio_service.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const AIGuardianApp());
}

class AIGuardianApp extends StatelessWidget {
  const AIGuardianApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Guardian',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4285F4),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isRecording = false;

  Widget buildFeatureCard(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundColor: color.withOpacity(0.15),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(subtitle),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text(
          "AI Guardian",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF4285F4),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Stay Safe",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "AI Powered Women's Safety Companion",
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            GestureDetector(
  onTap: () async {
    try {
      // STEP 1: Start audio recording FIRST
      final recordingStarted =
          await AudioService.startRecording();

      if (!recordingStarted) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "Microphone permission is required",
            ),
          ),
        );

        return;
      }

      // Show Stop Recording button
      setState(() {
        isRecording = true;
      });

      // STEP 2: Get location
      final position =
          await LocationService.getCurrentLocation();

      final mapsLink =
          "https://maps.google.com/?q="
          "${position.latitude},${position.longitude}";

      // STEP 3: Prepare emergency message
      final emergencyMessage = """
🚨 EMERGENCY ALERT 🚨

I need immediate help.

📍 My current location:
$mapsLink

🎙️ Emergency voice recording has started.

Sent from AI Guardian
""";

      // STEP 4: Send WhatsApp message
      await WhatsAppService.sendEmergencyMessage(
        "6381045262",
        emergencyMessage,
      );

      // STEP 5: Show confirmation
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "🚨 SOS Activated - Recording Started",
          ),
        ),
      );

    } catch (e) {
      // If anything fails
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "SOS Error: $e",
          ),
        ),
      );
    }
  },

  child: Container(
    width: 220,
    height: 220,
    decoration: const BoxDecoration(
      shape: BoxShape.circle,
      color: Color(0xFFEA4335),
    ),
    child: const Center(
      child: Text(
        "SOS",
        style: TextStyle(
          fontSize: 52,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  ),
),
if (isRecording)
  Padding(
    padding: const EdgeInsets.only(top: 20),
    child: ElevatedButton.icon(
      icon: const Icon(Icons.stop),
      label: const Text("Stop Recording"),
      onPressed: () async {
        try {
          final audioPath =
              await AudioService.stopRecording();

          setState(() {
            isRecording = false;
          });

          if (audioPath != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  "Evidence saved:\n$audioPath",
                ),
              ),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  "Recording file was not created",
                ),
              ),
            );
          }
        } catch (e) {
          setState(() {
            isRecording = false;
          });

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                "Stop recording error: $e",
              ),
            ),
          );
        }
      },
    ),
  ),

            

          const SizedBox(height: 20),

          if (isRecording)
            ElevatedButton.icon(
              icon: const Icon(Icons.stop),
              label: const Text("Stop Recording"),
              onPressed: () async {
                final filePath = await AudioService.stopRecording();

                setState(() {
                  isRecording = false;
                });

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "Evidence Saved:\n$filePath",
                    ),
                  ),
                );
              },
            ),

          const SizedBox(height: 25),

            buildFeatureCard(
              context,
              Icons.location_on,
              "Live Tracking",
              "Share live location",
              Colors.blue,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MapScreen(),
                  ),
                );
              },
            ),
          

            buildFeatureCard(
              context,
              Icons.mic,
              "Voice Alert",
              "Emergency voice activation",
              Colors.orange,
              () async {
                await VoiceService.startListening();

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      "Listening... Say Help Me, Emergency, Save Me, or SOS",
                    ),
                  ),
                );
              },
            ),

            buildFeatureCard(
            context,
            Icons.local_police,
            "Nearby Police",
            "Find nearest police station",
            Colors.indigo,
            () async {
              final Uri url = Uri.parse(
                "https://www.google.com/maps/search/?api=1&query=police+station+near+me",
              );

              await launchUrl(
                url,
                mode: LaunchMode.externalApplication,
              );
            },
          ),

            buildFeatureCard(
            context,
            Icons.local_hospital,
            "Nearby Hospital",
            "Locate nearby hospitals",
            Colors.green,
            () async {
              final Uri url = Uri.parse(
                "https://www.google.com/maps/search/?api=1&query=hospital+near+me",
              );

              await launchUrl(
                url,
                mode: LaunchMode.externalApplication,
              );
            },
          ),

            buildFeatureCard(
              context,
              Icons.contacts,
              "Emergency Contacts",
              "Manage trusted contacts",
              Colors.purple,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ContactsScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                await AudioService.startRecording();
              },
              child: const Text("Start Recording"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () async {
                await AudioService.stopRecording();
              },
              child: const Text("Stop Recording"),
            ),
          ],
        ),
      ),

      bottomNavigationBar: NavigationBar(
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          NavigationDestination(
            icon: Icon(Icons.map),
            label: "Map",
          ),
          NavigationDestination(
            icon: Icon(Icons.warning),
            label: "SOS",
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}