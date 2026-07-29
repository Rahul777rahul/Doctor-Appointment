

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
  Widget bookingCard(
  Map<String, String> item,
  int index,
) {
  return Container(
    margin: const EdgeInsets.symmetric(
      horizontal: 15,
      vertical: 8,
    ),
    decoration: BoxDecoration(
      color: isDarkMode
          ? Colors.grey.shade50
          : Colors.white,
      borderRadius: BorderRadius.circular(22),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(.08),
          blurRadius: 15,
          offset: const Offset(0, 5),
        ),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [

          Container(
            width: 55,
            height: 55,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xff2563EB),
                  Color(0xff06B6D4),
                ],
              ),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                "${index + 1}",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                Text(
                  item["doctor"] ?? "",
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      size: 16,
                      color: Colors.blue,
                    ),
                    const SizedBox(width: 5),
                    Text(item["date"] ?? ""),
                  ],
                ),

                const SizedBox(height: 5),

                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 16,
                      color: Colors.green,
                    ),
                    const SizedBox(width: 5),
                    Text(item["time"] ?? ""),
                  ],
                ),
              ],
            ),
          ),

          PopupMenuButton(
            icon: const Icon(
              Icons.more_vert_rounded,
            ),
            shape: RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(15),
            ),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: "view",
                child: Row(
                  children: [
                    Icon(Icons.visibility),
                    SizedBox(width: 8),
                    Text("View"),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: "delete",
                child: Row(
                  children: [
                    Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                    SizedBox(width: 8),
                    Text(
                      "Delete",
                      style: TextStyle(
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            onSelected: (value) {
              if (value == "view") {
                viewBooking(item);
              } else {
                deleteBooking(index);
              }
            },
          ),
        ],
      ),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDarkMode
    ? const Color(0xff0F172A)
    : const Color(0xffF8FAFC),

      appBar: AppBar(
  elevation: 0,
  centerTitle: true,
  backgroundColor: Colors.transparent,
  flexibleSpace: Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Color(0xff2563EB),
          Color(0xff06B6D4),
        ],
      ),
    ),
  ),
  title: const Text(
    "My Bookings",
    style: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: 22,
    ),
  ),
),

      body: bookingList.isEmpty
          ? Center(
  child: Container(
    margin: const EdgeInsets.all(25),
    padding: const EdgeInsets.all(25),
    decoration: BoxDecoration(
      color: isDarkMode
          ? Colors.grey.shade50
          : Colors.white,
      borderRadius: BorderRadius.circular(25),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(.08),
          blurRadius: 15,
        ),
      ],
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: const [
        Icon(
          Icons.calendar_month_rounded,
          size: 90,
          color: Color(0xff2563EB),
        ),
        SizedBox(height: 15),
        Text(
          "No Bookings Yet",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8),
        Text(
          "Book your first appointment with a doctor",
          textAlign: TextAlign.center,
        ),
      ],
    ),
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