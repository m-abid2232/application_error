import 'package:flutter/material.dart';
import 'screens/frontend.dart';

void main() {
  runApp(const LinkSafetyApp());
}

class LinkSafetyApp extends StatelessWidget {
  const LinkSafetyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SafeLink Detector',
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.blueAccent,
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const FrontEndScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
