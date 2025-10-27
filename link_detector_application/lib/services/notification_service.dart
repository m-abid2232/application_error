import 'package:flutter_notification_listener/flutter_notification_listener.dart';

class NotificationService {
  static void initialize(Function(String) onLinkDetected) {
    NotificationsListener.initialize();
    NotificationsListener.receivePort?.listen((notification) {
      final text = notification?.text ?? '';
      final linkRegex = RegExp(r'(https?://[^\s]+)');
      final match = linkRegex.firstMatch(text);
      if (match != null) {
        onLinkDetected(match.group(0)!);
      }
    });
  }
}
