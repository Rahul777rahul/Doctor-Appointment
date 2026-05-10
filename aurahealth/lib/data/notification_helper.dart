import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// ADD NOTIFICATION
Future<void> addNotification(String text) async {
  final prefs = await SharedPreferences.getInstance();

  List<String> notifications =
      prefs.getStringList("notifications") ?? [];

  notifications.insert(
    0,
    jsonEncode({
      "text": text,
      "read": false,
    }),
  );

  await prefs.setStringList(
    "notifications",
    notifications,
  );
}

/// GET UNREAD COUNT
Future<int> getUnreadCount() async {
  final prefs = await SharedPreferences.getInstance();

  List<String> notifications =
      prefs.getStringList("notifications") ?? [];

  int count = 0;

  for (var item in notifications) {
    final data = jsonDecode(item);

    if (data["read"] == false) {
      count++;
    }
  }

  return count;
}