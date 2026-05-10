import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() =>
      _NotificationPageState();
}

class _NotificationPageState
    extends State<NotificationPage> {

      bool isDarkMode = false;

  

  Future<void> loadTheme() async {

    final prefs =
        await SharedPreferences.getInstance();

    setState(() {

      isDarkMode =
          prefs.getBool("isDark") ?? false;
    });
  }

  List<Map<String, dynamic>> notifications = [];

  @override
  void initState() {
    super.initState();
    loadNotifications();
    loadTheme();
  }

  /// LOAD
  Future<void> loadNotifications() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> data =
        prefs.getStringList("notifications") ?? [];

    notifications = data
        .map((e) => jsonDecode(e)
            as Map<String, dynamic>)
        .toList();

    setState(() {});
  }

  /// SAVE
  Future<void> saveNotifications() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> data = notifications
        .map((e) => jsonEncode(e))
        .toList();

    await prefs.setStringList(
      "notifications",
      data,
    );
  }

  /// READ
  Future<void> readNotification(
      int index) async {

    notifications[index]["read"] = true;

    await saveNotifications();

    setState(() {});
  }

  /// DELETE
  Future<void> deleteNotification(
      int index) async {

    notifications.removeAt(index);

    await saveNotifications();

    setState(() {});
  }

  /// DELETE ALL
  Future<void> deleteAll() async {
    final prefs = await SharedPreferences.getInstance();

    notifications.clear();

    await prefs.remove("notifications");

    setState(() {});
  }

  /// READ ALL
  Future<void> readAll() async {

    for (var item in notifications) {
      item["read"] = true;
    }

    await saveNotifications();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          isDarkMode
              ? Colors.black
              : Colors.lightBlue[50],

      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        title: const Text("Notifications"),

        actions: [

          /// READ ALL
          IconButton(
            icon: const Icon(Icons.done_all),
            onPressed: readAll,
          ),

          /// DELETE ALL
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: deleteAll,
          ),
        ],
      ),

      body: notifications.isEmpty
          ? const Center(
              child: Text(
                "No Notifications",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: notifications.length,
              itemBuilder: (context, index) {

                final item =
                    notifications[index];

                final bool isRead =
                    item["read"] ?? false;

                return Card(
                  margin:
                      const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: Stack(
                      children: [

                        Icon(
                          Icons.notifications,
                          color: isRead
                              ? Colors.grey
                              : Colors.lightBlue,
                        ),

                        if (!isRead)
                          Positioned(
                            right: 0,
                            top: 0,
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration:
                                  const BoxDecoration(
                                color: Colors.red,
                                shape:
                                    BoxShape.circle,
                              ),
                            ),
                          ),
                      ],
                    ),

                    title: Text(
                      item["text"],
                      style: TextStyle(
                        fontWeight: isRead
                            ? FontWeight.normal
                            : FontWeight.bold,
                      ),
                    ),

                    trailing: PopupMenuButton(
                      itemBuilder: (context) => [

                        const PopupMenuItem(
                          value: "read",
                          child: Text("View"),
                        ),

                        const PopupMenuItem(
                          value: "delete",
                          child: Text(
                            "Delete",
                            style: TextStyle(
                                color: Colors.red),
                          ),
                        ),
                      ],

                      onSelected: (value) {

                        if (value == "read") {
                          readNotification(index);

                          showDialog(
                            context: context,
                            builder: (_) =>
                                AlertDialog(
                              title: const Text(
                                  "Notification"),
                              content: Text(
                                  item["text"]),
                            ),
                          );
                        }

                        if (value == "delete") {
                          deleteNotification(index);
                        }
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}