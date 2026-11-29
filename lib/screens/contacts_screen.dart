import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  final name1 = TextEditingController();
  final phone1 = TextEditingController();

  final name2 = TextEditingController();
  final phone2 = TextEditingController();

  final name3 = TextEditingController();
  final phone3 = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadContacts();
  }

  Future<void> loadContacts() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      name1.text = prefs.getString("name1") ?? "";
      phone1.text = prefs.getString("phone1") ?? "";

      name2.text = prefs.getString("name2") ?? "";
      phone2.text = prefs.getString("phone2") ?? "";

      name3.text = prefs.getString("name3") ?? "";
      phone3.text = prefs.getString("phone3") ?? "";
    });
  }

  Future<void> saveContacts() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("name1", name1.text);
    await prefs.setString("phone1", phone1.text);

    await prefs.setString("name2", name2.text);
    await prefs.setString("phone2", phone2.text);

    await prefs.setString("name3", name3.text);
    await prefs.setString("phone3", phone3.text);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Emergency Contacts Saved"),
      ),
    );
  }

  Widget contactCard(
    String title,
    TextEditingController nameController,
    TextEditingController phoneController,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: color.withOpacity(0.15),
                  child: Icon(icon, color: color),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                )
              ],
            ),

            const SizedBox(height: 15),

            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Contact Name",
                prefixIcon: const Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: "Phone Number",
                prefixIcon: const Icon(Icons.phone),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Emergency Contacts"),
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
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Trusted Contacts",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "These contacts will receive SOS alerts.",
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 20),

            contactCard(
              "Contact 1",
              name1,
              phone1,
              Icons.family_restroom,
              Colors.blue,
            ),

            contactCard(
              "Contact 2",
              name2,
              phone2,
              Icons.favorite,
              Colors.red,
            ),

            contactCard(
              "Contact 3",
              name3,
              phone3,
              Icons.people,
              Colors.green,
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: saveContacts,
                icon: const Icon(Icons.save),
                label: const Text(
                  "Save Contacts",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}