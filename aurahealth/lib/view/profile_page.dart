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

  Widget infoTile(
  IconData icon,
  String title,
  String value,
) {
  return Container(
    margin: const EdgeInsets.symmetric(
      horizontal: 15,
      vertical: 8,
    ),
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: isDarkMode
          ? Colors.grey.shade50
          : Colors.white,
      borderRadius: BorderRadius.circular(22),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(.06),
          blurRadius: 15,
          offset: const Offset(0, 5),
        ),
      ],
    ),
    child: Row(
      children: [

        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xff2563EB),
                Color(0xff06B6D4),
              ],
            ),
            borderRadius:
                BorderRadius.circular(15),
          ),
          child: Icon(
            icon,
            color: Colors.white,
          ),
        ),

        const SizedBox(width: 15),

        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                value,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight:
                      FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDarkMode
    ? const Color(0xff0F172A)
    : const Color(0xffF8FAFC),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 50,),
            /// 🔵 HEADER
            Column(
              children: [
            
                /// PROFILE IMAGE
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.lightBlue,
                          width: 3,
                        ),
                      ),
                      child: GestureDetector(
                        onTap: pickImage,
                        child: CircleAvatar(
                          radius: 55,
                          backgroundColor: Colors.grey.shade200,
                          backgroundImage: imageFile != null
                              ? FileImage(imageFile!)
                              : null,
                          child: imageFile == null
                              ? const Icon(
                                  Icons.person,
                                  size: 55,
                                  color: Colors.grey,
                                )
                              : null,
                        ),
                      ),
                    ),
            
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Colors.lightBlue,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.camera_alt_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ],
                ),
            
                const SizedBox(height: 18),
            
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: isDarkMode
                        ? Colors.white
                        : Colors.black87,
                  ),
                ),
            
                const SizedBox(height: 5),
            
                Text(
                  email,
                  style: TextStyle(
                    fontSize: 14,
                    color: isDarkMode
                        ? Colors.white60
                        : Colors.grey,
                  ),
                ),
            
                
              ],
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
  padding: const EdgeInsets.symmetric(horizontal: 20),
  child: SizedBox(
    width: double.infinity,
    height: 58,
    child: ElevatedButton(
      onPressed: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const EditProfilePage(),
          ),
        );

        loadUser();
      },
      style: ElevatedButton.styleFrom(
        elevation: 8,
        backgroundColor: Colors.transparent,
        shadowColor: Colors.blue.withOpacity(0.4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        padding: EdgeInsets.zero,
      ),
      child: Ink(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFF00C6FF),
              Color(0xFF0072FF),
            ],
          ),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Container(
          alignment: Alignment.center,
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.edit_rounded,
                color: Colors.white,
                size: 22,
              ),
              SizedBox(width: 10),
              Text(
                "Edit Profile",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  ),
),

            const SizedBox(height: 10),

            /// LOGOUT BUTTON
            Padding(
  padding: const EdgeInsets.symmetric(horizontal: 20),
  child: SizedBox(
    width: double.infinity,
    height: 58,
    child: ElevatedButton(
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
      style: ElevatedButton.styleFrom(
        elevation: 8,
        backgroundColor: Colors.transparent,
        shadowColor: Colors.red.withOpacity(0.4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        padding: EdgeInsets.zero,
      ),
      child: Ink(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFFFF512F),
              Color(0xFFDD2476),
            ],
          ),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Container(
          alignment: Alignment.center,
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.logout_rounded,
                color: Colors.white,
                size: 22,
              ),
              SizedBox(width: 10),
              Text(
                "Logout",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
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