import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BookingProvider extends ChangeNotifier {
  List<Map<String, String>> bookings = [];

  Future<void> addBooking(Map<String, String> booking) async {
    bookings.add(booking);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      "bookings",
      bookings
          .map((e) => "${e['doctor']}|${e['date']}|${e['time']}")
          .toList(),
    );

    notifyListeners();
  }

  void deleteBooking(int index) async {
    bookings.removeAt(index);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      "bookings",
      bookings
          .map((e) => "${e['doctor']}|${e['date']}|${e['time']}")
          .toList(),
    );

    notifyListeners();
  }
}