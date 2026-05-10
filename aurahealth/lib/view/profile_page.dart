import 'dart:io';

import 'package:aurahealth/data/app_data.dart';
import 'package:aurahealth/view/edit_profile_page.dart';
import 'package:aurahealth/view/login_page.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

bool isDarkMode = false;
Future<void> loadTheme() async {

  final prefs =
      await SharedPreferences.getInstance();

  setState(() {

    isDarkMode =
        prefs.getBool("isDark") ?? false;
  });
}


  File? imageFile;
  String name = "";
  String email = "";
  String phone = "";
  String address = "";

  @override
  void initState() {
    super.initState();
    loadUser();
    loadTheme();
  }

  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      name = prefs.getString("name") ?? "No Name";
      email = prefs.getString("email") ?? "No Email";
      phone = prefs.getString("phone") ?? "Not Set";
      address = prefs.getString("address") ?? "Not Set";

      String? img = prefs.getString("profile_image");
      if (img != null) {
        imageFile = File(img);
      }
    });
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      final prefs = await SharedPreferences.getInstance();

      setState(() {
        imageFile = File(picked.path);
      });

      await prefs.setString("profile_image", picked.path);
    }
  }

  Widget infoTile(IconData icon, String title, String value) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.lightBlue[100],
            child: Icon(icon, color: Colors.lightBlue),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 13, color: Colors.grey)),
              const SizedBox(height: 3),
              Text(value,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
    isDarkMode
        ? Colors.grey.shade900
        : Colors.lightBlue.shade50,
      body: SingleChildScrollView(
        child: Column(
          children: [

            /// 🔵 HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.lightBlue, Colors.blueAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25),
                ),
              ),
              child: Column(
                children: [

                  GestureDetector(
                    onTap: pickImage,
                    child: CircleAvatar(
                      radius: 55,
                      backgroundColor: Colors.white,
                      backgroundImage:
                          imageFile != null ? FileImage(imageFile!) : null,
                      child: imageFile == null
                          ? const Icon(Icons.camera_alt,
                              size: 40, color: Colors.lightBlue)
                          : null,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    email,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// INFO
            infoTile(Icons.phone, "Phone Number", phone),
            infoTile(Icons.location_on, "Address", address),
            infoTile(Icons.calendar_month, "Total Bookings",
                bookingList.length.toString()),
            infoTile(Icons.favorite, "Favorite Doctors",
                favoriteDoctors.length.toString()),

            const SizedBox(height: 20),

            /// EDIT BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const EditProfilePage(),
                      ),
                    );

                    loadUser();
                  },
                  icon: const Icon(Icons.edit,color: Colors.white,),
                  label: const Text("Edit Profile",style: TextStyle(color: Colors.white),),
                ),
              ),
            ),

            const SizedBox(height: 10),

            /// LOGOUT BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () async {
                    final prefs =
                        await SharedPreferences.getInstance();
                    await prefs.setBool("isLogin", false);

                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LoginPage(),
                      ),
                      (route) => false,
                    );
                  },
                  icon: const Icon(Icons.logout,color: Colors.white,),
                  label: const Text("Logout",style: TextStyle(color: Colors.white),),
                ),
              ),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}