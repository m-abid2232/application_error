import 'package:flutter/material.dart';
import 'package:link_detector_application/services/api_service.dart';
import 'package:link_detector_application/services/clipboard_service.dart';
import 'package:link_detector_application/services/notification_service.dart';
import 'package:link_detector_application/utils/permission.dart';

class FrontEndScreen extends StatefulWidget {
  const FrontEndScreen({super.key});

  @override
  State<FrontEndScreen> createState() => _FrontEndScreenState();
}

class _FrontEndScreenState extends State<FrontEndScreen> {
  final TextEditingController _linkController = TextEditingController();
  String _result = "Waiting for input...";

  @override
  void initState() {
    super.initState();
    requestNotificationPermission();
    NotificationService.initialize(onLinkDetected);
    ClipboardService.startListening(onLinkDetected);
  }

  void onLinkDetected(String link) async {
    setState(() {
      _linkController.text = link;
      _result = "Checking link safety...";
    });

    final safetyResult = await ApiService.checkLinkSafety(link);
    setState(() {
      _result = safetyResult;
    });
  }

  @override
  void dispose() {
    ClipboardService.stopListening();
    _linkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🔗 SafeLink Detector"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _linkController,
              decoration: InputDecoration(
                labelText: "Enter or Paste Link",
                prefixIcon: const Icon(Icons.link),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () => onLinkDetected(_linkController.text),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton.icon(
              onPressed: () => onLinkDetected(_linkController.text),
              icon: const Icon(Icons.shield),
              label: const Text("Check Link Safety"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 25),
              ),
            ),
            const SizedBox(height: 25),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                _result,
                style: const TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
