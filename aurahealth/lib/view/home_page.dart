import 'dart:convert';
import 'dart:io';

import 'package:aurahealth/data/notification_helper.dart';
import 'package:aurahealth/model/doctor_model.dart';

import 'package:aurahealth/view/doctor_details_page.dart';
import 'package:aurahealth/view/edit_profile_page.dart';
import 'package:aurahealth/view/favorite_page.dart';
import 'package:aurahealth/view/login_page.dart';
import 'package:aurahealth/view/notification_page.dart';
import 'package:aurahealth/view/specialty_doctors_page.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  bool isLoading = true;
  String error = "";

  bool isDarkMode = false;

  int unreadCount = 0;

  int currentIndex = 0;

  List<Doctors> doctorList = [];
  List<Doctors> filteredDoctors = [];

  String userName = "User";
  String userEmail = "email@email.com";

  File? userImage;

  TextEditingController searchController =
      TextEditingController();

  final List<Map<String, String>> specialtyList = [
    {
      "name": "Cardiovascular Disease",
      "image": "assets/heart.png"
    },
    {
      "name": "Gynecologic Oncology",
      "image": "assets/Gynecologic.png"
    },
    {
      "name": "Plastic Surgery",
      "image": "assets/PlasticSurgery.jpg"
    },
    {
      "name": "Rheumatology",
      "image": "assets/Rheumatology.png"
    },
    {
      "name": "Obstetrics & Gynecology",
      "image": "assets/Obstetrics.jpg"
    },
    {
      "name": "Hematology & Oncology",
      "image": "assets/Hematology.png"
    },
    {
      "name": "ENT",
      "image": "assets/ent.png"
    },
    {
      "name": "Ophthalmology",
      "image": "assets/Ophthalmology.png"
    },
    {
      "name": "Acupuncturist",
      "image": "assets/Acupuncturist.png"
    },
    {
      "name": "Family Medicine",
      "image": "assets/FamilyMedicine.png"
    },
    {
      "name": "Urology",
      "image": "assets/urology.png"
    },
    {
      "name": "General",
      "image": "assets/genaral.png"
    },
  ];

  @override
  void initState() {
    super.initState();
    getDoctors();
    loadUserData();
    loadUnreadCount();
    loadTheme();
  }

  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      isDarkMode =
          prefs.getBool("isDark") ?? false;
    });
  }

  Future<void> loadUnreadCount() async {
    unreadCount = await getUnreadCount();

    setState(() {});
  }

  Future<void> loadUserData() async {
    final prefs =
        await SharedPreferences.getInstance();

    setState(() {
      userName =
          prefs.getString("name") ?? "User";

      userEmail =
          prefs.getString("email") ??
              "No Email";

      String? img =
          prefs.getString("profile_image");

      if (img != null) {
        userImage = File(img);
      }
    });
  }

  Future<void> getDoctors() async {

  List<String> apiKeys = [

    // Main API Key -rahulmgrahul43@gmail.com
    "hk_mos9og1i63b96d314dcd758ea72a40c68aedf172a9fe354c2759b38737c97e735f695a5d",

    // Backup API Key -pzarmy941@gmail.com
    "hk_mp9yuhaz153c734e81145c71139821e08e72cbaa274e17edc26dc6d99a68a660e3ae99ef",

    // Backup API Key -gokulgogu098@gmail.com
    "hk_mp9z1c4y856dcdb53fab02461996a676d1fd9814f4f3ecfa43ad04e4d10652f297926a74",

    // Backup API Key -nightking102938@gmail.com
    "hk_mp9z6u9ocab6b0e5e9983b8a630553522aab0bc857cef811a271f8309a11861b2b2fb4b1",
    
    // Backup API Key-rahulmgrahul2004@gmail.com   MAIN AC
    "hk_mp9zb1nya762fa8993a0eae6d2c737572fe7ffa92f2ae5b99ac6e5f23183252f0f150c0c",

    // Backup API Key-dhoomz777dz@gmail.com
    "hk_mp9zglqz16528c236c56e2a1dfc4d4f10ddc14bc4d592ce41c7fac9658c9718a021c0269"

    // Backup API Key


    // Backup API Key

  ];

  bool success = false;

  for (String key in apiKeys) {

    try {

      final response = await http.get(

        Uri.parse(
          "https://doctorsapi.com/api/doctors",
        ),

        headers: {

          "api-key": key,

          "Accept": "application/json",
        },
      );

      if (response.statusCode == 200) {

        final data = doctor.fromJson(
          jsonDecode(response.body),
        );

        setState(() {

          doctorList = data.doctors;

          filteredDoctors = data.doctors;

          isLoading = false;
        });

        success = true;

        break;
      }

    } catch (e) {

      print("API Error : $e");
    }
  }

  if (!success) {

    setState(() {

      error =
          "All API Keys Usage Limit Exceeded";

      isLoading = false;
    });
  }
}


  void searchDoctors(String value) {

    final query = value.toLowerCase();

    setState(() {
      filteredDoctors =
          doctorList.where((doc) {

        return doc.name
                .toLowerCase()
                .contains(query) ||
            doc.specialties
                .join(" ")
                .toLowerCase()
                .contains(query);

      }).toList();
    });
  }

  void openSpecialty(String specialty) {

    final keyword =
        specialty.toLowerCase().split(" ").first;

    final result = doctorList.where((doc) {

      return doc.specialties.any(
        (spec) =>
            spec.toLowerCase().contains(keyword),
      );

    }).toList();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SpecialtyDoctorsPage(
          title: specialty,
          doctors: result,
        ),
      ),
    );
  }

  Color avatarColor(int index) {

    List<Color> shades = [
      Colors.lightBlue.shade300,
      Colors.lightBlue.shade500,
      Colors.blue.shade300,
      Colors.blue.shade500,
      Colors.cyan.shade300,
      Colors.indigo.shade300,
    ];

    return shades[index % shades.length];
  }

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      themeMode: isDarkMode
          ? ThemeMode.dark
          : ThemeMode.light,

      theme: ThemeData(
        primarySwatch: Colors.lightBlue,
        brightness: Brightness.light,
      ),

      darkTheme: ThemeData(
        primarySwatch: Colors.lightBlue,
        brightness: Brightness.dark,
      ),

      home: Scaffold(

        backgroundColor: isDarkMode
    ? const Color(0xff0F172A)
    : const Color(0xffF8FAFC),

        appBar: PreferredSize(
  preferredSize: const Size.fromHeight(70),
  child: Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Color(0xff2563EB),
          Color(0xff06B6D4),
        ],
      ),
    ),
    child: AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      title: const Text(
        "Aura Health",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 24,
        ),
      ),
      actions: [
        Builder(
          builder: (context) => IconButton(
            icon: const Icon(
              Icons.menu_rounded,
              color: Colors.white,
            ),
            onPressed: () {
              Scaffold.of(context).openEndDrawer();
            },
          ),
        ),
      ],
    ),
  ),
),

        endDrawer: Drawer(
  child: SafeArea(
    child: SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight:
              MediaQuery.of(context).size.height,
        ),

        child: Column(
          children: [

            Container(
  width: double.infinity,
  padding: const EdgeInsets.only(
    top: 40,
    bottom: 25,
    left: 20,
    right: 20,
  ),
  decoration: const BoxDecoration(
    gradient: LinearGradient(
      colors: [
        Color.fromARGB(255, 32, 88, 208),
        Color.fromARGB(255, 26, 221, 255),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    borderRadius: BorderRadius.only(
      bottomLeft: Radius.circular(30),
      bottomRight: Radius.circular(30),
    ),
  ),
  child: Column(
    children: [
      CircleAvatar(
        radius: 42,
        backgroundColor: Colors.white,
        backgroundImage:
            userImage != null ? FileImage(userImage!) : null,
        child: userImage == null
            ? const Icon(
                Icons.person,
                size: 42,
                color: Colors.blue,
              )
            : null,
      ),

      const SizedBox(height: 15),

      Text(
        userName,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 5),

      Text(
        userEmail,
        style: const TextStyle(
          color: Color.fromARGB(179, 0, 0, 0),
          fontSize: 14,
        ),
      ),
    ],
  ),
),
            ListTile(
              leading: const Icon(
                Icons.edit,
                color: Colors.lightBlue,
              ),

              title:
                  const Text("Edit Profile"),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const EditProfilePage(),
                  ),
                );
              },
            ),

            ListTile(
              leading: const Icon(
                Icons.favorite,
                color: Colors.red,
              ),

              title: const Text(
                "Favorite Doctors",
              ),

              onTap: () {

                

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const FavoriteDoctorsPage(),
                  ),
                );
              },
            ),

            

            ListTile(

              leading: Stack(
                children: [

                  const Icon(
                    Icons.notifications,
                    color: Colors.lightBlue,
                  ),

                  if (unreadCount > 0)
                    Positioned(
                      right: 0,
                      top: 0,

                      child: Container(
                        width: 10,
                        height: 10,

                        decoration:
                            const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),

              title:
                  const Text("Notifications"),

              onTap: () async {

                

                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const NotificationPage(),
                  ),
                );

                loadUnreadCount();
              },
            ),

            ExpansionTile(

              leading: const Icon(
                Icons.settings,
                color: Colors.lightBlue,
              ),

              title:
                  const Text("Settings"),

              children: [

                SwitchListTile(

                  value: isDarkMode,

                  title: Text(
                    isDarkMode
                        ? "Light Theme"
                        : "Dark Theme",
                  ),

                  secondary: Icon(
                    isDarkMode
                        ? Icons.light_mode
                        : Icons.dark_mode,
                  ),

                  onChanged: (value) async {

                    final prefs =
                        await SharedPreferences
                            .getInstance();

                    await prefs.setBool(
                      "isDark",
                      value,
                    );

                    setState(() {
                      isDarkMode = value;
                    });
                  },
                ),
              ],
            ),

            ExpansionTile(
              leading: const Icon(
                Icons.help_outline,
                color: Colors.lightBlue,
              ),

              title: const Text("Help Center"),

              children: [

                ListTile(
                  leading:
                      const Icon(Icons.question_answer),

                  title: const Text("FAQs"),

                  onTap: () {
                    showDialog(
                      context: context,

                      builder: (_) =>
                          AlertDialog(
                        title:
                            const Text("FAQs"),

                        content: const Text(
                          "You can search doctors, book appointments, manage favorites and notifications.",
                        ),

                        actions: [

                          TextButton(
                            onPressed: () {
                              Navigator.pop(
                                  context);
                            },

                            child:
                                const Text("OK"),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                ListTile(
                  leading:
                      const Icon(Icons.support_agent),

                  title:
                      const Text("Contact Support"),

                  onTap: () {

                    ScaffoldMessenger.of(
                            context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          "support@aurahealth.com",
                        ),
                      ),
                    );
                  },
                ),

                ListTile(
  leading: const Icon(Icons.info),

  title: const Text("About App"),

  onTap: () {

    showDialog(
      context: context,

      builder: (_) => AlertDialog(

        title: const Text("Aura Health"),

        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Text(
              "Version : 1.0.0",
            ),

            SizedBox(height: 10),

            Text(
              "Aura Health is a doctor appointment app to search doctors, book appointments, manage favorites and notifications easily.",
            ),
          ],
        ),

        actions: [

          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },

            child: const Text("OK"),
          ),
        ],
      ),
    );
  },
),

                

                ListTile(
                  leading:
                      const Icon(Icons.privacy_tip),

                  title:
                      const Text("Privacy Policy"),

                  onTap: () {

                    ScaffoldMessenger.of(
                            context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Privacy Policy Clicked",
                        ),
                      ),
                    );
                  },
                ),

                ListTile(
                  leading:
                      const Icon(Icons.description),

                  title: const Text(
                      "Terms & Conditions"),

                  onTap: () {

                    ScaffoldMessenger.of(
                            context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Terms & Conditions Clicked",
                        ),
                      ),
                    );
                  },
                ),

                ListTile(
                  leading:
                      const Icon(Icons.bug_report),

                  title:
                      const Text("Report Problem"),

                  onTap: () {

                    ScaffoldMessenger.of(
                            context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Problem Report Submitted",
                        ),
                      ),
                    );
                  },
                ),

                ListTile(
                  leading:
                      const Icon(Icons.star_rate),

                  title:
                      const Text("Rate App"),

                  onTap: () {

                    ScaffoldMessenger.of(
                            context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Thanks for Rating Aura Health",
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),

            Padding(
              padding:
                  const EdgeInsets.all(12),

              child: SizedBox(
                width: double.infinity,

                child: ElevatedButton.icon(

                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        Colors.lightBlue,
                  ),

                  onPressed: () async {

                    final prefs =
                        await SharedPreferences
                            .getInstance();

                    await prefs.setBool(
                      "isLogin",
                      false,
                    );

                    Navigator.pushAndRemoveUntil(
                      context,

                      MaterialPageRoute(
                        builder: (_) =>
                            const LoginPage(),
                      ),

                      (route) => false,
                    );
                  },

                  icon: const Icon(
                    Icons.logout,
                    color: Colors.red,
                  ),

                  label: const Text(
                    "Logout",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  ),
),


        body: isLoading

            ? const Center(
                child:
                    CircularProgressIndicator(),
              )

            : error.isNotEmpty

                ? Center(
                    child: Text(error),
                  )

                : SingleChildScrollView(

                    child: Column(

                      mainAxisAlignment:
                          MainAxisAlignment.start,

                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        Column(
                        
                          mainAxisAlignment:
                              MainAxisAlignment.start,
                        
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                        
                          children: [
                        
                           Container(
                          margin: const EdgeInsets.all(15),
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xff2563EB),
                                Color(0xff06B6D4),
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blue.withOpacity(.25),
                                blurRadius: 25,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 32,
                                backgroundColor: Colors.white,
                                backgroundImage:
                                    userImage != null ? FileImage(userImage!) : null,
                                child: userImage == null
                                    ? const Icon(
                                        Icons.person,
                                        color: Colors.blue,
                                        size: 32,
                                      )
                                    : null,
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Welcome Back 👋",
                                      style: TextStyle(
                                        color: Colors.white70,
                                      ),
                                    ),
                                    Text(
                                      userName,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 24,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    const Text(
                                      "Find the best doctors near you",
                                      style: TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                          ],
                        ),

                        Container(
  margin: const EdgeInsets.symmetric(
    horizontal: 15,
    vertical: 10,
  ),
  decoration: BoxDecoration(
    color: isDarkMode
        ? Colors.grey.shade900
        : Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.grey.withOpacity(.15),
        blurRadius: 20,
        offset: const Offset(0, 6),
      ),
    ],
  ),
  child: TextField(
    controller: searchController,
    onChanged: searchDoctors,
    decoration: const InputDecoration(
      border: InputBorder.none,
      hintText: "Search doctors...",
      prefixIcon: Icon(
        Icons.search,
        color: Colors.blue,
      ),
    ),
  ),
),
SizedBox(height: 10,),

                        Padding(
                          padding:
                              const EdgeInsets.symmetric(
                            horizontal: 10,
                          ),

                          child: GridView.builder(

                            shrinkWrap: true,

                            physics:
                                const NeverScrollableScrollPhysics(),

                            itemCount:
                                specialtyList.length,

                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 4,
                              crossAxisSpacing: 5,
                              mainAxisSpacing: 5,
                              childAspectRatio: 1,
                            ),

                            itemBuilder:
                                (context, index) {

                              final item =
                                  specialtyList[index];

                              return GestureDetector(

                                onTap: () {
                                  openSpecialty(
                                    item["name"]!,
                                  );
                                },

                                child: Container(
  decoration: BoxDecoration(
    color: isDarkMode
        ? Colors.grey.shade900
        : Colors.white,
    borderRadius: BorderRadius.circular(18),
    boxShadow: [
      BoxShadow(
        color: Colors.grey.withOpacity(.12),
        blurRadius: 12,
      ),
    ],
  ),
  child: Column(
    mainAxisAlignment:
        MainAxisAlignment.center,
    children: [
      CircleAvatar(
        radius: 24,
        backgroundImage:
            AssetImage(item["image"]!),
      ),
      const SizedBox(height: 8),
      Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 4,
        ),
        child: Text(
          item["name"]!,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ],
  ),
)
                              );
                            },
                          ),
                        ),
                        SizedBox(height: 10,),

                        ListView.builder(

                          itemCount:
                              filteredDoctors.length,

                          shrinkWrap: true,

                          physics:
                              const NeverScrollableScrollPhysics(),

                          itemBuilder:
                              (context, index) {

                            final item =
                                filteredDoctors[index];

                            return Container(
  margin: const EdgeInsets.symmetric(
    horizontal: 15,
    vertical: 8,
  ),
  decoration: BoxDecoration(
    color: isDarkMode
        ? Colors.grey.shade900
        : Colors.white,
    borderRadius: BorderRadius.circular(22),
    boxShadow: [
      BoxShadow(
        color: Colors.grey.withOpacity(.12),
        blurRadius: 15,
        offset: const Offset(0, 6),
      ),
    ],
  ),
  child: ListTile(
    contentPadding:
        const EdgeInsets.all(15),
    leading: CircleAvatar(
      radius: 28,
      backgroundColor:
          avatarColor(index),
      child: Text(
        item.name[0],
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
    ),
    title: Text(
      item.name,
      style: const TextStyle(
        fontWeight: FontWeight.bold,
      ),
    ),
    subtitle: Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 4),
        Text(
          item.specialties.isNotEmpty
              ? item.specialties.first
              : "",
        ),
        const SizedBox(height: 5),
        const Row(
          children: [
            Icon(
              Icons.star,
              color: Colors.amber,
              size: 16,
            ),
            SizedBox(width: 4),
            Text("4.8"),
          ],
        ),
      ],
    ),
    trailing: Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xff2563EB),
            Color(0xff06B6D4),
          ],
        ),
        borderRadius:
            BorderRadius.circular(12),
      ),
      child: const Text(
        "View",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              DoctorDetailsPage(
            doctor: item,
          ),
        ),
      );
    },
  ),
);
                          },
                        ),
                      ],
                    ),
                  ),
      ),
    );
  }
}