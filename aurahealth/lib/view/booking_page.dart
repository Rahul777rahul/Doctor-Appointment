

import 'package:aurahealth/data/app_data.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  bool isDarkMode = false;

  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      isDarkMode = prefs.getBool("isDark") ?? false;
    });
  }

  @override
  void initState() {
    super.initState();

    loadTheme();
  }

  /// VIEW DETAILS (same logic)
  void viewBooking(Map<String, String> item) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: const Text("Doctor Details"),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Doctor: ${item["doctor"]}"),
                Text("Date: ${item["date"]}"),
                Text("Time: ${item["time"]}"),
                const Divider(),
                const Text(
                  "Full Details",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.lightBlue,
                  ),
                ),
                const SizedBox(height: 8),
                Text("ID: ${item["id"]}"),
                Text("NPI: ${item["npi"]}"),
                Text("Gender: ${item["gender"]}"),
                Text("Phone: ${item["phone"]}"),
                Text("Credentials: ${item["credentials"]}"),
                Text("Specialties: ${item["specialties"]}"),
                Text("City: ${item["city"]}"),
                Text("State: ${item["state"]}"),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Close"),
            )
          ],
        );
      },
    );
  }

  /// DELETE (same logic)
  void deleteBooking(int index) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: const Text("Delete Booking"),
          content: const Text(
            "Are you sure you want to delete this booking?",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () {
                setState(() {
                  bookingList.removeAt(index);
                });

                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Booking Deleted"),
                  ),
                );
              },
              child: const Text("Delete"),
            )
          ],
        );
      },
    );
  }

  /// MODERN CARD
  Widget bookingCard(Map<String, String> item, int index) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.lightBlue,
            child: Text(
              "${index + 1}",
              style: const TextStyle(color: Colors.white),
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item["doctor"]!,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text("${item["date"]} • ${item["time"]}"),
              ],
            ),
          ),

          PopupMenuButton(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: "view",
                child: Text("View"),
              ),
              const PopupMenuItem(
                value: "delete",
                child: Text(
                  "Delete",
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
            onSelected: (value) {
              if (value == "view") {
                viewBooking(item);
              } else if (value == "delete") {
                deleteBooking(index);
              }
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDarkMode
          ? Colors.grey.shade900
          : Colors.lightBlue.shade50,

      appBar: AppBar(
        
        backgroundColor: Colors.lightBlue,
        title: const Text("My Bookings"),
      ),

      body: bookingList.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(
                    Icons.calendar_month,
                    size: 80,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 10),
                  Text(
                    "No Bookings Yet",
                    style: TextStyle(fontSize: 18),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: bookingList.length,
              itemBuilder: (context, index) {
                final item = bookingList[index];
                return bookingCard(item, index);
              },
            ),
    );
  }
}