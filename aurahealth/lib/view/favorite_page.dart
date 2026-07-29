import 'dart:convert';

import 'package:aurahealth/data/app_data.dart';
import 'package:aurahealth/model/doctor_model.dart';
import 'package:aurahealth/view/doctor_details_page.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteDoctorsPage extends StatefulWidget {
  const FavoriteDoctorsPage({super.key});

  @override
  State<FavoriteDoctorsPage> createState() =>
      _FavoriteDoctorsPageState();
}

class _FavoriteDoctorsPageState
    extends State<FavoriteDoctorsPage> {

      bool isDarkMode = false;

  

  Future<void> loadTheme() async {

    final prefs =
        await SharedPreferences.getInstance();

    setState(() {

      isDarkMode =
          prefs.getBool("isDark") ?? false;
    });
  }


  @override
  void initState() {
    super.initState();
    loadFavorites();
    loadTheme();
  }

  /// LOAD FAVORITES
  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> data =
        prefs.getStringList("favorites") ?? [];

    favoriteDoctors.clear();

    favoriteDoctors.addAll(
      data.map(
        (e) => Doctors.fromJson(jsonDecode(e)),
      ),
    );

    setState(() {});
  }

  /// SAVE FAVORITES
  Future<void> saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> data = favoriteDoctors
        .map((e) => jsonEncode({
              "id": e.id,
              "npi": e.npi,
              "name": e.name,
              "gender": e.gender,
              "phone": e.phone,
              "credentials": e.credentials,
              "specialties": e.specialties,
              "address": {
                "city": e.address.city,
                "state": e.address.state,
              }
            }))
        .toList();

    await prefs.setStringList(
      "favorites",
      data,
    );
  }

  /// MODERN CARD UI
  Widget doctorCard(doc, int index) {
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: 15, vertical: 8),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
  color: isDarkMode
      ? Colors.grey.shade900
      : Colors.white,
  borderRadius: BorderRadius.circular(15),
  boxShadow: [
    BoxShadow(
      color: isDarkMode
          ? Colors.black26
          : Colors.grey.shade200,
      blurRadius: 8,
    ),
  ],
),
      child: Row(
        children: [

          /// AVATAR
          CircleAvatar(
            radius: 25,
            backgroundColor: Colors.lightBlue,
            child: Text(
              doc.name.isNotEmpty
                  ? doc.name.substring(0, 1)
                  : "D",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),
          ),

          const SizedBox(width: 15),

          /// INFO
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
               Text(
  doc.name,
  style: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: isDarkMode
        ? Colors.white
        : Colors.black,
  ),
),
                const SizedBox(height: 5),
                Text(
  doc.specialties.isNotEmpty
      ? doc.specialties.first
      : "",
  style: TextStyle(
    color: isDarkMode
        ? Colors.white70
        : Colors.grey,
  ),
),
              ],
            ),
          ),

          /// MENU
          PopupMenuButton(
  icon: Icon(
    Icons.more_vert,
    color: isDarkMode
        ? Colors.white
        : Colors.black,
  ),
            shape: RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(10),
            ),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: "view",
                child: Text("View"),
              ),
              const PopupMenuItem(
                value: "remove",
                child: Text(
                  "Remove",
                  style:
                      TextStyle(color: Colors.red),
                ),
              ),
            ],
            onSelected: (value) async {
              if (value == "view") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DoctorDetailsPage(
                      doctor: doc,
                    ),
                  ),
                );
              } else if (value == "remove") {

                setState(() {
                  if (index <
                      favoriteDoctors.length) {
                    favoriteDoctors
                        .removeAt(index);
                  }
                });

                await saveFavorites();

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    content:
                        Text("Removed from Favorites"),
                  ),
                );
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
      backgroundColor:
          isDarkMode
              ? Colors.black
              : Colors.lightBlue[50],

      appBar: AppBar(
  elevation: 0,
  centerTitle: true,

  leading: IconButton(
    icon: const Icon(
      Icons.arrow_back_ios_new,
      color: Colors.white,
    ),
    onPressed: () {
      Navigator.pop(context);
    },
  ),

  backgroundColor: Colors.transparent,

  flexibleSpace: Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xff2563EB),
          Color(0xff06B6D4),
        ],
      ),
    ),
  ),

  title: const Text(
    "Favorite Doctors",
    style: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: 22,
    ),
  ),
),

      body: favoriteDoctors.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  const Icon(Icons.favorite_border,
                      size: 80, color: Colors.grey),
                  const SizedBox(height: 10),
                  Text(
  "No Favorite Doctors Yet",
  style: TextStyle(
    fontSize: 18,
    color: isDarkMode
        ? Colors.white
        : Colors.black,
  ),
),
                ],
              ),
            )
          : ListView.builder(
              itemCount: favoriteDoctors.length,
              itemBuilder: (context, index) {
                final doc = favoriteDoctors[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            DoctorDetailsPage(
                          doctor: doc,
                        ),
                      ),
                    );
                  },
                  child: doctorCard(doc, index),
                );
              },
            ),
    );
  }
}

