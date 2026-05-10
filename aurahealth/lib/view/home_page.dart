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
    try {
      final response = await http.get(
        Uri.parse(
          "https://doctorsapi.com/api/doctors",
        ),
        headers: {
          "api-key":
              "hk_mos9og1i63b96d314dcd758ea72a40c68aedf172a9fe354c2759b38737c97e735f695a5d",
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

      } else {

        setState(() {
          error = "Server Error";
          isLoading = false;
        });
      }

    } catch (e) {

      setState(() {
        error = e.toString();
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
            ? Colors.black
            : Colors.lightBlue.shade50,

        appBar: AppBar(
          title: const Text(
            "Aura Health",
            style: TextStyle(
              color: Colors.white,
            ),
          ),

          backgroundColor: Colors.lightBlue,

          iconTheme: const IconThemeData(
            color: Colors.white,
          ),

          actions: [
            Builder(
              builder: (context) => IconButton(
                icon: const Icon(
                  Icons.menu,
                  color: Colors.white,
                ),

                onPressed: () {
                  Scaffold.of(context)
                      .openEndDrawer();
                },
              ),
            ),
          ],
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

            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.lightBlue,
              ),

              accountName: Text(userName),

              accountEmail: Text(userEmail),

              currentAccountPicture:
                  CircleAvatar(
                backgroundColor: Colors.white,

                backgroundImage:
                    userImage != null
                        ? FileImage(userImage!)
                        : null,

                child: userImage == null
                    ? const Icon(
                        Icons.person,
                        color:
                            Colors.lightBlue,
                      )
                    : null,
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

                        Padding(
                          padding:
                              const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 10,
                          ),

                          child: Column(

                            mainAxisAlignment:
                                MainAxisAlignment.start,

                            crossAxisAlignment:
                                CrossAxisAlignment.start,

                            children: [

                              Text(
  "Hi $userName 👋",

  style: TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: isDarkMode
        ? Colors.white
        : Colors.black,
  ),
),

                              const SizedBox(
                                height: 4,
                              ),

                              const Text(
                                "Find your doctor & book appointments easily",

                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding:
                              const EdgeInsets.all(10),

                          child: TextField(

                            controller:
                                searchController,

                            onChanged:
                                searchDoctors,

                            decoration:
                                InputDecoration(

                              hintText:
                                  "Search doctors / specialties",

                              prefixIcon:
                                  const Icon(
                                Icons.search,
                                color:
                                    Colors.lightBlue,
                              ),

                              border:
                                  OutlineInputBorder(
                                borderRadius:
                                    BorderRadius
                                        .circular(12),
                              ),
                            ),
                          ),
                        ),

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
                              childAspectRatio: 1.5,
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

                                child: Column(
                                  children: [

                                    CircleAvatar(
                                      radius: 24,

                                      backgroundImage:
                                          AssetImage(
                                        item["image"]!,
                                      ),
                                    ),

                                    const SizedBox(
                                      height: 4,
                                    ),

                                    Text(
                                      item["name"]!,

                                      style:
                                          const TextStyle(
                                        fontSize: 10,
                                      ),

                                      textAlign:
                                          TextAlign.center,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),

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

                            return Card(

                              margin:
                                  const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),

                              child: ListTile(

                                leading:
                                    CircleAvatar(
                                  backgroundColor:
                                      avatarColor(index),

                                  child: Text(
                                    item.name.isNotEmpty
                                        ? item.name
                                            .substring(0, 1)
                                        : "D",

                                    style:
                                        const TextStyle(
                                      color:
                                          Colors.white,
                                    ),
                                  ),
                                ),

                                title:
                                    Text(item.name),

                                subtitle: Text(
                                  item.specialties
                                          .isNotEmpty
                                      ? item.specialties
                                          .first
                                      : "",
                                ),

                                trailing:
                                    const Icon(
                                  Icons
                                      .arrow_forward_ios,
                                  size: 16,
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