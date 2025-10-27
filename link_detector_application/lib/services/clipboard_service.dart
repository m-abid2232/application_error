import 'package:flutter/services.dart';
import 'dart:async';

class ClipboardService {
  static Timer? _timer;
  static String? _lastClipboardContent;

  static void startListening(Function(String) onLinkDetected) {
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) async {
      try {
        final clipboardData = await Clipboard.getData(Clipboard.kTextPlain);
        final text = clipboardData?.text;
        
        if (text != null && text != _lastClipboardContent) {
          _lastClipboardContent = text;
          
          final linkRegex = RegExp(r'(https?://[^\s]+)');
          final match = linkRegex.firstMatch(text);
          if (match != null) {
            onLinkDetected(match.group(0)!);
          }
        }
      } catch (e) {
        print('Error reading clipboard: $e');
      }
    });
  }

  static void stopListening() {
    _timer?.cancel();
    _timer = null;
  }
}
