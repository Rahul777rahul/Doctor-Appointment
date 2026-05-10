// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:screenshot/screenshot.dart';
// import 'package:image_gallery_saver/image_gallery_saver.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   final prefs = await SharedPreferences.getInstance();
//   bool isLogin = prefs.getBool("isLogin") ?? false;

//   runApp(AuraHealth(isLogin: isLogin));
// }


// class AuraHealth extends StatelessWidget {
//   final bool isLogin;

//   const AuraHealth({super.key, required this.isLogin});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: "Aura Health",
//       theme: ThemeData(primarySwatch: Colors.lightBlue),
//       home: isLogin ? const MainScreen() : const LoginPage(),
//     );
//   }
// }

// // =======================================================
// // ADD THIS LOGIN PAGE
// // =======================================================

// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   TextEditingController email = TextEditingController();
//   TextEditingController pass = TextEditingController();

//   bool hide = true;

//   Future<void> login() async {
//     final prefs = await SharedPreferences.getInstance();

//     String? savedEmail = prefs.getString("email");
//     String? savedPass = prefs.getString("password");

//     if (email.text == savedEmail && pass.text == savedPass) {
//       await prefs.setBool("isLogin", true);

//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (_) => const MainScreen(),
//         ),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text("Invalid Login"),
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.all(20),
//             child: Card(
//               elevation: 8,
//               child: Padding(
//                 padding: const EdgeInsets.all(20),
//                 child: Column(
//                   children: [

//                     const Icon(
//                       Icons.local_hospital,
//                       size: 70,
//                       color: Colors.lightBlue,
//                     ),

//                     const SizedBox(height: 15),

//                     const Text(
//                       "Aura Health Login",
//                       style: TextStyle(
//                         fontSize: 24,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),

//                     const SizedBox(height: 20),

//                     TextField(
//                       controller: email,
//                       decoration: const InputDecoration(
//                         labelText: "Email",
//                         border: OutlineInputBorder(),
//                       ),
//                     ),

//                     const SizedBox(height: 15),

//                     TextField(
//                       controller: pass,
//                       obscureText: hide,
//                       decoration: InputDecoration(
//                         labelText: "Password",
//                         border: const OutlineInputBorder(),
//                         suffixIcon: IconButton(
//                           icon: Icon(
//                             hide
//                                 ? Icons.visibility_off
//                                 : Icons.visibility,
//                           ),
//                           onPressed: () {
//                             setState(() {
//                               hide = !hide;
//                             });
//                           },
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 20),

//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         onPressed: login,
//                         child: const Text("Login"),
//                       ),
//                     ),

//                     TextButton(
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const SignupPage(),
//                           ),
//                         );
//                       },
//                       child: const Text("Create Account"),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }



// // =======================================================
// // ADD SIGNUP PAGE
// // =======================================================

// class SignupPage extends StatefulWidget {
//   const SignupPage({super.key});

//   @override
//   State<SignupPage> createState() => _SignupPageState();
// }

// class _SignupPageState extends State<SignupPage> {
//   TextEditingController name = TextEditingController();
//   TextEditingController email = TextEditingController();
//   TextEditingController pass = TextEditingController();

//   bool hide = true;

//   Future<void> signup() async {
//     final prefs = await SharedPreferences.getInstance();

//     await prefs.setString("name", name.text);
//     await prefs.setString("email", email.text);
//     await prefs.setString("password", pass.text);

//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text("Signup Success"),
//       ),
//     );

//     Navigator.pop(context);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Signup"),
//       ),
//       body: Center(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.all(20),
//             child: Card(
//               elevation: 8,
//               child: Padding(
//                 padding: const EdgeInsets.all(20),
//                 child: Column(
//                   children: [

//                     TextField(
//                       controller: name,
//                       decoration: const InputDecoration(
//                         labelText: "Name",
//                         border: OutlineInputBorder(),
//                       ),
//                     ),

//                     const SizedBox(height: 15),

//                     TextField(
//                       controller: email,
//                       decoration: const InputDecoration(
//                         labelText: "Email",
//                         border: OutlineInputBorder(),
//                       ),
//                     ),

//                     const SizedBox(height: 15),

//                     TextField(
//                       controller: pass,
//                       obscureText: hide,
//                       decoration: InputDecoration(
//                         labelText: "Password",
//                         border: const OutlineInputBorder(),
//                         suffixIcon: IconButton(
//                           icon: Icon(
//                             hide
//                                 ? Icons.visibility_off
//                                 : Icons.visibility,
//                           ),
//                           onPressed: () {
//                             setState(() {
//                               hide = !hide;
//                             });
//                           },
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 20),

//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         onPressed: signup,
//                         child: const Text("Signup"),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }





// /// =======================================================
// /// GLOBAL BOOKING STORAGE
// /// =======================================================
// List<Map<String, String>> bookingList = [];
// /// FAVORITE DOCTORS STORAGE
// List<Doctors> favoriteDoctors = [];

// /// =======================================================
// /// MAIN SCREEN WITH BOTTOM NAVIGATION
// /// =======================================================
// class MainScreen extends StatefulWidget {
//   const MainScreen({super.key});

//   @override
//   State<MainScreen> createState() => _MainScreenState();
// }

// class _MainScreenState extends State<MainScreen> {
//   int currentIndex = 0;

//   late List<Widget> pages;

// @override
// void initState() {
//   super.initState();

//   pages = [
//     const HomePage(),
//     const BookingPage(),
//     ProfilePage(key: UniqueKey()), // 👈 force rebuild
//   ];
// }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: pages[currentIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: currentIndex,
//         selectedItemColor: Colors.lightBlue,
//         onTap: (value) {
//           setState(() {
//             currentIndex = value;
//           });
//         },
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home),
//             label: "Home",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.calendar_month),
//             label: "Booking",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.person),
//             label: "Profile",
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// =======================================================
// /// HOME PAGE
// /// =======================================================
// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {

//   bool isLoading = true;
//   String error = "";
  
//   List<Doctors> doctorList = [];
//   List<Doctors> filteredDoctors = [];

//   String userName = "User";
// String userEmail = "email@email.com";
// File? userImage;
// Future<void> loadUserData() async {
//   final prefs = await SharedPreferences.getInstance();

//   setState(() {
//     userName = prefs.getString("name") ?? "User";
//     userEmail = prefs.getString("email") ?? "No Email";

//     String? img = prefs.getString("profile_image");
//     if (img != null) {
//       userImage = File(img);
//     }
//   });
// }

//   TextEditingController searchController = TextEditingController();

//   final List<Map<String, String>> specialtyList = [
//     {
//       "name": "Cardiology",
//       "image":
//           "https://cdn-icons-png.flaticon.com/512/2966/2966480.png"
//     },
//     {
//       "name": "Dermatology",
//       "image":
//           "https://cdn-icons-png.flaticon.com/512/4320/4320371.png"
//     },
//     {
//       "name": "Neurology",
//       "image":
//           "https://cdn-icons-png.flaticon.com/512/3771/3771417.png"
//     },
//     {
//       "name": "Pediatrics",
//       "image":
//           "https://cdn-icons-png.flaticon.com/512/3209/3209265.png"
//     },
//     {
//       "name": "Orthopedic",
//       "image":
//           "https://cdn-icons-png.flaticon.com/512/2927/2927347.png"
//     },
//     {
//       "name": "Dentist",
//       "image":
//           "https://cdn-icons-png.flaticon.com/512/4812/4812457.png"
//     },
//     {
//       "name": "ENT",
//       "image":
//           "https://cdn-icons-png.flaticon.com/512/4320/4320337.png"
//     },
//     {
//       "name": "Gynecology",
//       "image":
//           "https://cdn-icons-png.flaticon.com/512/2785/2785819.png"
//     },
//     {
//       "name": "Psychiatry",
//       "image":
//           "https://cdn-icons-png.flaticon.com/512/3774/3774299.png"
//     },
//     {
//       "name": "Eye",
//       "image":
//           "https://cdn-icons-png.flaticon.com/512/822/822143.png"
//     },
//     {
//       "name": "Urology",
//       "image":
//           "https://cdn-icons-png.flaticon.com/512/2966/2966327.png"
//     },
//     {
//       "name": "General",
//       "image":
//           "https://cdn-icons-png.flaticon.com/512/2785/2785544.png"
//     },
//   ];

//   @override
//   void initState() {
//     super.initState();
//     getDoctors();
//     loadUserData();
//   }

//   Future<void> getDoctors() async {
//     try {
//       final response = await http.get(
//         Uri.parse("https://doctorsapi.com/api/doctors"),
//         headers: {
//           "api-key":
//               "hk_mos7lp9g69d8246fb6738c6811fe673bff4c1fd0ccafa6ecfc3dac4cc45278493ff4d69b",
//           "Accept": "application/json",
//         },
//       );

//       if (response.statusCode == 200) {
//         final data = doctor.fromJson(jsonDecode(response.body));

//         setState(() {
//           doctorList = data.doctors;
//           filteredDoctors = data.doctors;
//           isLoading = false;
//         });
//       } else {
//         setState(() {
//           error = "Server Error";
//           isLoading = false;
//         });
//       }
//     } catch (e) {
//       setState(() {
//         error = e.toString();
//         isLoading = false;
//       });
//     }
//   }

//   void searchDoctors(String value) {
//     final query = value.toLowerCase();

//     setState(() {
//       filteredDoctors = doctorList.where((doc) {
//         return doc.name.toLowerCase().contains(query) ||
//             doc.specialties.join(" ").toLowerCase().contains(query);
//       }).toList();
//     });
//   }

//   void openSpecialty(String specialty) {
//     final result = doctorList.where((doc) {
//       return doc.specialties
//           .join(" ")
//           .toLowerCase()
//           .contains(specialty.toLowerCase());
//     }).toList();

//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => SpecialtyDoctorsPage(
//           title: specialty,
//           doctors: result,
//         ),
//       ),
//     );
//   }

//   Color avatarColor(int index) {
//     List<Color> shades = [
//       Colors.blue.shade300,
//       Colors.blue.shade500,
//       Colors.lightBlue.shade400,
//       Colors.lightBlue.shade700,
//       Colors.cyan.shade400,
//       Colors.indigo.shade400,
//     ];

//     return shades[index % shades.length];
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//   appBar: AppBar(
//     title: const Text("Aura Health"),

//     /// TOP RIGHT MENU
//     actions: [
//       Builder(
//         builder: (context) => IconButton(
//           icon: const Icon(Icons.menu),
//           onPressed: () {
//             Scaffold.of(context).openEndDrawer();
//           },
//         ),
//       ),
//     ],
//   ),

//   /// RIGHT SIDE DRAWER
//   endDrawer: Drawer(
//     child: Column(
//       children: [
//         UserAccountsDrawerHeader(
//   decoration: const BoxDecoration(
//     color: Colors.lightBlue,
//   ),
//   accountName: Text(
//     userName,
//     style: const TextStyle(fontWeight: FontWeight.bold),
//   ),
//   accountEmail: Text(userEmail),
//   currentAccountPicture: CircleAvatar(
//     backgroundColor: Colors.white,
//     backgroundImage:
//         userImage != null ? FileImage(userImage!) : null,
//     child: userImage == null
//         ? const Icon(
//             Icons.person,
//             color: Colors.blue,
//             size: 35,
//           )
//         : null,
//   ),
// ),

//         /// PROFILE
//         ListTile(
//           leading: const Icon(Icons.edit),
//           title: const Text("Edit Profile"),
//           onTap: () {
//             Navigator.pop(context);
//           },
//         ),

//         /// FAVORITE
//         ListTile(
//           leading: const Icon(Icons.favorite,color: Colors.red),
//           title: const Text("Favorite Doctors"),
//           onTap: () {
//   Navigator.pop(context);

//   Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (_) => const FavoriteDoctorsPage(),
//     ),
//   );
// },
//         ),

//         /// BOOKINGS
//         ListTile(
//           leading: const Icon(Icons.calendar_month),
//           title: const Text("My Bookings"),
//           onTap: () {
//             Navigator.pop(context);
//           },
//         ),

//         /// NOTIFICATION
//         ListTile(
//           leading: const Icon(Icons.notifications),
//           title: const Text("Notifications"),
//           onTap: () {
//             Navigator.pop(context);
//           },
//         ),

//         /// SETTINGS
//         ListTile(
//           leading: const Icon(Icons.settings),
//           title: const Text("Settings"),
//           onTap: () {
//             Navigator.pop(context);
//           },
//         ),

//         /// HELP
//         ListTile(
//           leading: const Icon(Icons.help_outline),
//           title: const Text("Help Center"),
//           onTap: () {
//             Navigator.pop(context);
//           },
//         ),

//         const Spacer(),

//         /// LOGOUT
//         Padding(
//           padding: const EdgeInsets.all(12),
//           child: SizedBox(
//             width: double.infinity,
//             child: ElevatedButton.icon(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.red,
//               ),
//               // =======================================================
// // LOGOUT BUTTON
// // =======================================================
// // WHEREVER LOGOUT BUTTON onPressed: () {}
// // REPLACE WITH THIS

// onPressed: () async {
//   final prefs = await SharedPreferences.getInstance();
//   await prefs.setBool("isLogin", false);

//   Navigator.pushAndRemoveUntil(
//     context,
//     MaterialPageRoute(
//       builder: (_) => const LoginPage(),
//     ),
//     (route) => false,
//   );
// },
//               icon: const Icon(Icons.logout),
//               label: const Text("Logout"),
//             ),
//           ),
//         ),
//       ],
//     ),
//   ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : error.isNotEmpty
//               ? Center(child: Text(error))
//               : SingleChildScrollView(
//                   child: Column(
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.all(10),
//                         child: TextField(
//                           controller: searchController,
//                           onChanged: searchDoctors,
//                           decoration: InputDecoration(
//                             hintText: "Search doctors / specialties",
//                             prefixIcon: const Icon(Icons.search),
//                             border: OutlineInputBorder(
//                               borderRadius:
//                                   BorderRadius.circular(12),
//                             ),
//                           ),
//                         ),
//                       ),

//                       /// GRID
//                       Padding(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10),
//                         child: GridView.builder(
//                           shrinkWrap: true,
//                           physics:
//                               const NeverScrollableScrollPhysics(),
//                           itemCount: specialtyList.length,
//                           gridDelegate:
//                               const SliverGridDelegateWithFixedCrossAxisCount(
//                             crossAxisCount: 4,
//                             crossAxisSpacing: 5,
//                             mainAxisSpacing: 5,
//                             childAspectRatio: 1.5,
//                           ),
//                           itemBuilder: (context, index) {
//                             final item = specialtyList[index];

//                             return GestureDetector(
//                               onTap: () {
//                                 openSpecialty(
//                                   item["name"]!,
//                                 );
//                               },
//                               child: Column(
//                                 children: [
//                                   CircleAvatar(
//                                     radius: 24,
//                                     backgroundImage:
//                                         NetworkImage(
//                                       item["image"]!,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Text(
//                                     item["name"]!,
//                                     style:
//                                         const TextStyle(
//                                       fontSize: 10,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           },
//                         ),
//                       ),

//                       const SizedBox(height: 10),

//                       /// LIST
//                       ListView.builder(
//                         itemCount:
//                             filteredDoctors.length,
//                         shrinkWrap: true,
//                         physics:
//                             const NeverScrollableScrollPhysics(),
//                         itemBuilder:
//                             (context, index) {
//                           final item =
//                               filteredDoctors[index];

//                           return Card(
//                             margin:
//                                 const EdgeInsets.symmetric(
//                               horizontal: 10,
//                               vertical: 6,
//                             ),
//                             child: ListTile(
//                               leading:
//                                   CircleAvatar(
//                                 backgroundColor:
//                                     avatarColor(index),
//                                 child: Text(
//                                   item.name
//                                           .isNotEmpty
//                                       ? item.name
//                                           .substring(
//                                               0,
//                                               1)
//                                       : "D",
//                                   style:
//                                       const TextStyle(
//                                     color:
//                                         Colors.white,
//                                   ),
//                                 ),
//                               ),
//                               title:
//                                   Text(item.name),
//                               subtitle: Text(
//                                 item.specialties
//                                         .isNotEmpty
//                                     ? item.specialties
//                                         .first
//                                     : "",
//                               ),
//                               trailing:
//                                   const Icon(
//                                 Icons
//                                     .arrow_forward_ios,
//                                 size: 16,
//                               ),
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                     builder: (_) =>
//                                         DoctorDetailsPage(
//                                       doctor:
//                                           item,
//                                     ),
//                                   ),
//                                 );
//                               },
//                             ),
//                           );
//                         },
//                       ),
//                     ],
//                   ),
//                 ),
//     );
//   }
// }

// /// =======================================================
// /// SPECIALTY PAGE
// /// =======================================================
// class SpecialtyDoctorsPage extends StatelessWidget {
//   final String title;
//   final List<Doctors> doctors;

//   const SpecialtyDoctorsPage({
//     super.key,
//     required this.title,
//     required this.doctors,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(title),
//       ),
//       body: doctors.isEmpty
//           ? const Center(
//               child: Text("No Doctors Found"),
//             )
//           : ListView.builder(
//               itemCount: doctors.length,
//               itemBuilder:
//                   (context, index) {
//                 final item = doctors[index];

//                 return Card(
//                   child: ListTile(
//                     title: Text(item.name),
//                     subtitle: Text(
//                       item.specialties.first,
//                     ),
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) =>
//                               DoctorDetailsPage(
//                             doctor: item,
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }

// /// =======================================================
// /// DOCTOR DETAILS + BOOKING
// /// =======================================================


// class DoctorDetailsPage extends StatelessWidget {
//   final Doctors doctor;

//   const DoctorDetailsPage({
//     super.key,
//     required this.doctor,
//   });

//   /// BOOKING SHEET
//   void showBookingSheet(BuildContext context) {
//     List<String> dates = [
//       "Sun\n11",
//       "Mon\n12",
//       "Tue\n13",
//       "Wed\n14",
//       "Thu\n15",
//     ];

//     List<String> times = [
//       "08:00 AM",
//       "08:30 AM",
//       "09:00 AM",
//       "09:30 AM",
//       "10:00 AM",
//       "10:30 AM",
//       "11:00 AM",
//       "11:30 AM",
//       "12:00 PM",
//       "12:30 PM",
//       "01:00 PM",
//       "01:30 PM",
//       "02:00 PM",
//       "02:30 PM",
//       "03:00 PM",
//       "03:30 PM",
//       "04:00 PM",
//       "04:30 PM",
//       "05:00 PM",
//       "05:30 PM",
//       "06:00 PM",
//       "06:30 PM",
//       "07:00 PM",
//       "07:30 PM",
//     ];

//     String selectedDate = "";
//     String selectedTime = "";

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(
//           top: Radius.circular(25),
//         ),
//       ),
//       builder: (_) {
//         return StatefulBuilder(
//           builder: (context, setState) {
//             return Container(
//               height: 680,
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment:
//                     CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     mainAxisAlignment:
//                         MainAxisAlignment.spaceBetween,
//                     children: [
//                       const Text(
//                         "Book Appointment",
//                         style: TextStyle(
//                           fontSize: 22,
//                           fontWeight:
//                               FontWeight.bold,
//                         ),
//                       ),
//                       IconButton(
//                         onPressed: () {
//                           Navigator.pop(context);
//                         },
//                         icon: const Icon(Icons.close),
//                       )
//                     ],
//                   ),

//                   const SizedBox(height: 10),

//                   const Text(
//                     "Choose Date",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight:
//                           FontWeight.w600,
//                     ),
//                   ),

//                   const SizedBox(height: 10),

//                   SizedBox(
//                     height: 72,
//                     child: ListView.builder(
//                       scrollDirection:
//                           Axis.horizontal,
//                       itemCount: dates.length,
//                       itemBuilder:
//                           (context, index) {
//                         bool selected =
//                             selectedDate ==
//                                 dates[index];

//                         return GestureDetector(
//                           onTap: () {
//                             setState(() {
//                               selectedDate =
//                                   dates[index];
//                             });
//                           },
//                           child: Container(
//                             width: 65,
//                             margin:
//                                 const EdgeInsets.only(
//                                     right: 10),
//                             decoration:
//                                 BoxDecoration(
//                               color: selected
//                                   ? Colors.teal
//                                   : Colors.white,
//                               borderRadius:
//                                   BorderRadius.circular(
//                                       12),
//                               border: Border.all(
//                                 color: Colors
//                                     .grey.shade300,
//                               ),
//                             ),
//                             child: Center(
//                               child: Text(
//                                 dates[index],
//                                 textAlign:
//                                     TextAlign.center,
//                                 style:
//                                     TextStyle(
//                                   color: selected
//                                       ? Colors.white
//                                       : Colors.black,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   const Text(
//                     "Choose Time",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight:
//                           FontWeight.w600,
//                     ),
//                   ),

//                   const SizedBox(height: 10),

//                   Expanded(
//                     child: GridView.builder(
//                       itemCount: times.length,
//                       gridDelegate:
//                           const SliverGridDelegateWithFixedCrossAxisCount(
//                         crossAxisCount: 4,
//                         childAspectRatio: 2.2,
//                         crossAxisSpacing: 8,
//                         mainAxisSpacing: 8,
//                       ),
//                       itemBuilder:
//                           (context, index) {
//                         bool selected =
//                             selectedTime ==
//                                 times[index];

//                         return GestureDetector(
//                           onTap: () {
//                             setState(() {
//                               selectedTime =
//                                   times[index];
//                             });
//                           },
//                           child: Container(
//                             decoration:
//                                 BoxDecoration(
//                               color: selected
//                                   ? Colors.teal
//                                   : Colors.white,
//                               borderRadius:
//                                   BorderRadius.circular(
//                                       30),
//                               border: Border.all(
//                                 color: Colors
//                                     .grey.shade300,
//                               ),
//                             ),
//                             child: Center(
//                               child: Text(
//                                 times[index],
//                                 style:
//                                     TextStyle(
//                                   fontSize: 12,
//                                   color: selected
//                                       ? Colors.white
//                                       : Colors.black,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),

//                   SizedBox(
//                     width: double.infinity,
//                     height: 52,
//                     child: ElevatedButton(
//                       style:
//                           ElevatedButton.styleFrom(
//                         backgroundColor:
//                             Colors.teal,
//                         shape:
//                             RoundedRectangleBorder(
//                           borderRadius:
//                               BorderRadius.circular(
//                                   30),
//                         ),
//                       ),
//                       onPressed: () {
//                         if (selectedDate
//                                 .isNotEmpty &&
//                             selectedTime
//                                 .isNotEmpty) {
//                           bookingList.add({
//   "doctor": doctor.name,
//   "date": selectedDate,
//   "time": selectedTime,

//   "id": doctor.id,
//   "npi": doctor.npi.toString(),
//   "gender": doctor.gender,
//   "phone": doctor.phone,
//   "credentials": doctor.credentials,
//   "specialties": doctor.specialties.join(", "),
//   "city": doctor.address.city,
//   "state": doctor.address.state,
// });

//                           Navigator.pop(
//                               context);

//                           ScaffoldMessenger.of(
//                                   context)
//                               .showSnackBar(
//                             const SnackBar(
//                               content: Text(
//                                   "Appointment Booked"),
//                             ),
//                           );
//                         }
//                       },
//                       child: const Text(
//                         "Proceed to Check out",
//                         style: TextStyle(
//                           fontSize: 16,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         );
//       },
      
//     );
//   }

//   Widget box(
//       String title,
//       String value) {
//     return Padding(
//       padding:
//           const EdgeInsets.only(
//               bottom: 10),
//       child: Row(
//         children: [
//           SizedBox(
//             width: 130,
//             child: Text(
//               title,
//               style:
//                   const TextStyle(
//                 fontWeight:
//                     FontWeight.bold,
//               ),
//             ),
//           ),
//           Expanded(
//             child: Text(value),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//   title: const Text("Doctor Details"),
//   actions: [
//     StatefulBuilder(
//       builder: (context, setState) {
//         bool isFav =
//             favoriteDoctors.any((d) => d.id == doctor.id);

//         return IconButton(
//           icon: Icon(
//             isFav
//                 ? Icons.favorite
//                 : Icons.favorite_border,
//             color: Colors.red,
//           ),
//           onPressed: () {
//             setState(() {
//               if (isFav) {
//                 favoriteDoctors.removeWhere(
//                     (d) => d.id == doctor.id);
//               } else {
//                 favoriteDoctors.add(doctor);
//               }
//             });

//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text(
//                   isFav
//                       ? "Removed from Favorites"
//                       : "Added to Favorites",
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     ),
//   ],
// ),
//       body:
//           SingleChildScrollView(
//         padding:
//             const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             CircleAvatar(
//               radius: 45,
//               backgroundColor:
//                   Colors.lightBlue,
//               child: Text(
//                 doctor.name
//                         .isNotEmpty
//                     ? doctor.name
//                         .substring(
//                             0,
//                             1)
//                     : "D",
//                 style:
//                     const TextStyle(
//                   color:
//                       Colors.white,
//                   fontSize: 30,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 15),

//             Text(
//               doctor.name,
//               style:
//                   const TextStyle(
//                 fontSize: 24,
//                 fontWeight:
//                     FontWeight.bold,
//               ),
//             ),

//             const SizedBox(height: 20),

//             box("ID", doctor.id),
//             box("NPI",
//                 doctor.npi.toString()),
//             box("Gender",
//                 doctor.gender),
//             box("Phone",
//                 doctor.phone),
//             box("Credentials",
//                 doctor.credentials),
//             box(
//               "Specialties",
//               doctor.specialties
//                   .join(", "),
//             ),
//             box("City",
//                 doctor.address.city),
//             box("State",
//                 doctor.address.state),

//             const SizedBox(height: 25),

//             SizedBox(
//               width: double.infinity,
//               height: 52,
//               child: ElevatedButton(
//                 onPressed: () {
//                   showBookingSheet(
//                       context);
//                 },
//                 child: const Text(
//                   "Book Appointment",
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class FavoriteDoctorsPage extends StatefulWidget {
//   const FavoriteDoctorsPage({super.key});

//   @override
//   State<FavoriteDoctorsPage> createState() => _FavoriteDoctorsPageState();
// }

// class _FavoriteDoctorsPageState extends State<FavoriteDoctorsPage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Favorite Doctors"),
//       ),
//       body: favoriteDoctors.isEmpty
//           ? const Center(
//               child: Text(
//                 "No Favorite Doctors Yet",
//                 style: TextStyle(fontSize: 18),
//               ),
//             )
//           : ListView.builder(
//               itemCount: favoriteDoctors.length,
//               itemBuilder: (context, index) {
//                 final doc = favoriteDoctors[index];

//                 return Card(
//                   margin: const EdgeInsets.all(10),
//                   child: ListTile(
//                     leading: CircleAvatar(
//                       backgroundColor: Colors.lightBlue,
//                       child: Text(
//                         doc.name.isNotEmpty
//                             ? doc.name.substring(0, 1)
//                             : "D",
//                         style: const TextStyle(color: Colors.white),
//                       ),
//                     ),
//                     title: Text(doc.name),
//                     subtitle: Text(
//                       doc.specialties.isNotEmpty
//                           ? doc.specialties.first
//                           : "",
//                     ),

//                     /// MENU BUTTON
//                     trailing: PopupMenuButton(
//                       itemBuilder: (context) => [
//                         const PopupMenuItem(
//                           value: "view",
//                           child: Row(
//                             children: [
//                               Icon(Icons.visibility),
//                               SizedBox(width: 8),
//                               Text("View"),
//                             ],
//                           ),
//                         ),
//                         const PopupMenuItem(
//                           value: "remove",
//                           child: Row(
//                             children: [
//                               Icon(Icons.delete, color: Colors.red),
//                               SizedBox(width: 8),
//                               Text("Remove"),
//                             ],
//                           ),
//                         ),
//                       ],
//                       onSelected: (value) {
//                         if (value == "view") {
//                           /// OPEN DETAILS PAGE
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (_) => DoctorDetailsPage(
//                                 doctor: doc,
//                               ),
//                             ),
//                           );
//                         } else if (value == "remove") {
//                           /// SAFE REMOVE
//                           setState(() {
//                             if (index < favoriteDoctors.length) {
//                               favoriteDoctors.removeAt(index);
//                             }
//                           });

//                           ScaffoldMessenger.of(context).showSnackBar(
//                             const SnackBar(
//                               content: Text("Removed from Favorites"),
//                             ),
//                           );
//                         }
//                       },
//                     ),

//                     /// TAP ALSO OPENS DETAILS
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => DoctorDetailsPage(
//                             doctor: doc,
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }

// /// =======================================================
// /// BOOKING PAGE
// /// =======================================================
// /// =======================================================
// /// BOOKING PAGE
// /// =======================================================
// class BookingPage extends StatefulWidget {
//   const BookingPage({super.key});

//   @override
//   State<BookingPage> createState() => _BookingPageState();
// }

// class _BookingPageState extends State<BookingPage> {

//   final ScreenshotController screenshotController = ScreenshotController();

//   Future<void> showReceiptPreview(Map<String, String> item) async {
//   final prefs = await SharedPreferences.getInstance();

//   String name = prefs.getString("name") ?? "";
//   String email = prefs.getString("email") ?? "";
//   String phone = prefs.getString("phone") ?? "";
//   String address = prefs.getString("address") ?? "";

//   final ScreenshotController controller = ScreenshotController();

//   showDialog(
//     context: context,
//     builder: (_) {
//       return AlertDialog(
//         title: const Text("Receipt Preview"),
//         content: SingleChildScrollView(
//           child: Screenshot(
//             controller: controller,
//             child: Container(
//               padding: const EdgeInsets.all(15),
//               color: Colors.white,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Center(
//                     child: Text(
//                       "Appointment Receipt",
//                       style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold),
//                     ),
//                   ),
//                   const SizedBox(height: 15),

//                   const Text("Appointment",
//                       style: TextStyle(fontWeight: FontWeight.bold)),
//                   Text("Date: ${item["date"]}"),
//                   Text("Time: ${item["time"]}"),

//                   const SizedBox(height: 10),

//                   const Text("Doctor",
//                       style: TextStyle(fontWeight: FontWeight.bold)),
//                   Text("Name: ${item["doctor"]}"),
//                   Text("Specialties: ${item["specialties"]}"),
//                   Text("Phone: ${item["phone"]}"),

//                   const SizedBox(height: 10),

//                   const Text("Patient",
//                       style: TextStyle(fontWeight: FontWeight.bold)),
//                   Text("Name: $name"),
//                   Text("Email: $email"),
//                   Text("Phone: $phone"),
//                   Text("Address: $address"),
//                 ],
//               ),
//             ),
//           ),
//         ),

//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//             },
//             child: const Text("Close"),
//           ),

//           ElevatedButton(
//             onPressed: () async {
//               final image = await controller.capture();

//               if (image != null) {
//                 await ImageGallerySaver.saveImage(image);

//                 Navigator.pop(context);

//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(
//                     content: Text("Receipt saved to gallery"),
//                   ),
//                 );
//               }
//             },
//             child: const Text("Save"),
//           ),
//         ],
//       );
//     },
//   );
// }

//   /// VIEW DETAILS POPUP
//   /// VIEW DETAILS POPUP
// void viewBooking(Map<String, String> item) {
//   showDialog(
//     context: context,
//     builder: (_) {
//       return AlertDialog(
//         title: const Text("Doctor Details"),
//         content: SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   const Text(
//                     "Doctor Name: ",
//                     style: TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                   Expanded(
//                     child: Text(item["doctor"] ?? ""),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 10),

//               Row(
//                 children: [
//                   const Text(
//                     "Date: ",
//                     style: TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                   Expanded(
//                     child: Text(item["date"] ?? ""),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 10),

//               Row(
//                 children: [
//                   const Text(
//                     "Time: ",
//                     style: TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                   Expanded(
//                     child: Text(item["time"] ?? ""),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 10),

//               const Divider(),

//               const Text(
//                 "Doctor Full Details",
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 16,
//                   color: Colors.blue,
//                 ),
//               ),
//               const SizedBox(height: 10),

//               Text("ID: ${item["id"] ?? ""}"),
//               Text("NPI: ${item["npi"] ?? ""}"),
//               Text("Gender: ${item["gender"] ?? ""}"),
//               Text("Phone: ${item["phone"] ?? ""}"),
//               Text("Credentials: ${item["credentials"] ?? ""}"),
//               Text("Specialties: ${item["specialties"] ?? ""}"),
//               Text("City: ${item["city"] ?? ""}"),
//               Text("State: ${item["state"] ?? ""}"),
//             ],
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//             },
//             child: const Text("Close"),
//           )
//         ],
//       );
//     },
//   );
// }

//   /// DELETE BOOKING
//   void deleteBooking(int index) {
//     showDialog(
//       context: context,
//       builder: (_) {
//         return AlertDialog(
//           title: const Text("Delete Booking"),
//           content: const Text(
//             "Are you sure you want to delete this booking?",
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               child: const Text("Cancel"),
//             ),
//             ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.red,
//               ),
//               onPressed: () {
//                 setState(() {
//                   bookingList.removeAt(index);
//                 });

//                 Navigator.pop(context);

//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(
//                     content: Text("Booking Deleted"),
//                   ),
//                 );
//               },
//               child: const Text("Delete"),
//             )
//           ],
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Bookings"),
//       ),
//       body: bookingList.isEmpty
//           ? const Center(
//               child: Text(
//                 "No Bookings Yet",
//                 style: TextStyle(fontSize: 18),
//               ),
//             )
//           : ListView.builder(
//               itemCount: bookingList.length,
//               itemBuilder: (context, index) {
//                 final item = bookingList[index];

//                 return Card(
//                   margin: const EdgeInsets.all(10),
//                   child: ListTile(
//                     leading: CircleAvatar(
//                       backgroundColor: Colors.lightBlue,
//                       child: Text(
//                         "${index + 1}",
//                         style: const TextStyle(
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                     title: Text(item["doctor"]!),
//                     subtitle: Text(
//                       "${item["date"]}   ${item["time"]}",
//                     ),

//                     /// VIEW BUTTON
//                     trailing: PopupMenuButton(
//                       itemBuilder: (context) => [
//                         const PopupMenuItem(
//                           value: "view",
//                           child: Row(
//                             children: [
//                               Icon(Icons.visibility),
//                               SizedBox(width: 8),
//                               Text("View"),
//                             ],
//                           ),
//                         ),
//                         const PopupMenuItem(
//                           value: "delete",
//                           child: Row(
//                             children: [
//                               Icon(
//                                 Icons.delete,
//                                 color: Colors.red,
//                               ),
//                               SizedBox(width: 8),
//                               Text("Delete"),
//                             ],
//                           ),
//                         ),
//                         const PopupMenuItem(
//   value: "receipt",
//   child: Row(
//     children: [
//       Icon(Icons.receipt),
//       SizedBox(width: 8),
//       Text("Receipt"),
//     ],
//   ),
// ),
//                       ],
//                       onSelected: (value) {
//   if (value == "view") {
//     viewBooking(item);
//   } else if (value == "delete") {
//     deleteBooking(index);
//   } else if (value == "receipt") {
//   showReceiptPreview(item);
// }
// },
//                     ),
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }

// /// =======================================================
// /// PROFILE PAGE
// /// =======================================================
// class ProfilePage extends StatefulWidget {
//   const ProfilePage({super.key});

//   @override
//   State<ProfilePage> createState() => _ProfilePageState();
// }

// class _ProfilePageState extends State<ProfilePage> {
//   File? imageFile;
//   String name = "";
//   String email = "";
//   String phone = "";
//   String address = "";

//   @override
//   void initState() {
//     super.initState();
//     loadUser();
//   }

//   Future<void> loadUser() async {
//   final prefs = await SharedPreferences.getInstance();

//   setState(() {
//     name = prefs.getString("name") ?? "No Name";
//     email = prefs.getString("email") ?? "No Email";
//     phone = prefs.getString("phone") ?? "Not Set";
//     address = prefs.getString("address") ?? "Not Set";

//     String? img = prefs.getString("profile_image");
//     if (img != null) {
//       imageFile = File(img);
//     }
//   });
// }
// Future<void> pickImage() async {
//   final picker = ImagePicker();
//   final picked = await picker.pickImage(source: ImageSource.gallery);

//   if (picked != null) {
//     final prefs = await SharedPreferences.getInstance();

//     setState(() {
//       imageFile = File(picked.path);
//     });

//     await prefs.setString("profile_image", picked.path);
//   }
// }

//   Widget infoBox(IconData icon, String title, String value) {
//     return Card(
//       margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
//       child: ListTile(
//         leading: CircleAvatar(
//           backgroundColor: Colors.lightBlue.shade100,
//           child: Icon(icon, color: Colors.blue),
//         ),
//         title: Text(title),
//         subtitle: Text(value),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("My Profile")),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             const SizedBox(height: 20),

//              GestureDetector(
//   onTap: pickImage,
//   child: CircleAvatar(
//     radius: 55,
//     backgroundColor: Colors.lightBlue,
//     backgroundImage:
//         imageFile != null ? FileImage(imageFile!) : null,
//     child: imageFile == null
//         ? const Icon(Icons.camera_alt,
//             size: 40, color: Colors.white)
//         : null,
//   ),
// ),

//             const SizedBox(height: 12),

//             Text(
//               name,
//               style: const TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),

//             const SizedBox(height: 4),

//             Text(
//               email,
//               style: const TextStyle(color: Colors.grey),
//             ),

//             const SizedBox(height: 20),

//             infoBox(Icons.phone, "Phone Number", phone),
//             infoBox(Icons.location_on, "Address", address),

//             infoBox(
//               Icons.calendar_month,
//               "Total Bookings",
//               bookingList.length.toString(),
//             ),

//             infoBox(
//               Icons.favorite,
//               "Favorite Doctors",
//               favoriteDoctors.length.toString(),
//             ),

//             const SizedBox(height: 20),

//             /// EDIT BUTTON
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 15),
//               child: SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: ElevatedButton.icon(
//                  onPressed: () async {
//   await Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (_) => const EditProfilePage(),
//     ),
//   );

//   loadUser(); // 🔄 refresh profile after returning
// },
//                   icon: const Icon(Icons.edit),
//                   label: const Text("Edit Profile"),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 10),

//             /// LOGOUT
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 15),
//               child: SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: ElevatedButton.icon(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.red,
//                   ),
//                   onPressed: () async {
//                     final prefs =
//                         await SharedPreferences.getInstance();
//                     await prefs.setBool("isLogin", false);

//                     Navigator.pushAndRemoveUntil(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => const LoginPage(),
//                       ),
//                       (route) => false,
//                     );
//                   },
//                   icon: const Icon(Icons.logout),
//                   label: const Text("Logout"),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class EditProfilePage extends StatefulWidget {
//   const EditProfilePage({super.key});

//   @override
//   State<EditProfilePage> createState() => _EditProfilePageState();
// }

// class _EditProfilePageState extends State<EditProfilePage> {
//   TextEditingController name = TextEditingController();
//   TextEditingController email = TextEditingController();
//   TextEditingController phone = TextEditingController();
//   TextEditingController address = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     loadData();
//   }

//   Future<void> loadData() async {
//     final prefs = await SharedPreferences.getInstance();

//     name.text = prefs.getString("name") ?? "";
//     email.text = prefs.getString("email") ?? "";
//     phone.text = prefs.getString("phone") ?? "";
//     address.text = prefs.getString("address") ?? "";
//   }

//   Future<void> saveData() async {
//     final prefs = await SharedPreferences.getInstance();

//     await prefs.setString("name", name.text);
//     await prefs.setString("email", email.text);
//     await prefs.setString("phone", phone.text);
//     await prefs.setString("address", address.text);

//     Navigator.pop(context);

//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Profile Updated")),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Edit Profile"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(15),
//         child: Column(
//           children: [
//             TextField(
//               controller: name,
//               decoration: const InputDecoration(labelText: "Name"),
//             ),
//             TextField(
//               controller: email,
//               decoration: const InputDecoration(labelText: "Email"),
//             ),
//             TextField(
//               controller: phone,
//               decoration: const InputDecoration(labelText: "Phone"),
//             ),
//             TextField(
//               controller: address,
//               decoration: const InputDecoration(labelText: "Address"),
//             ),

//             const SizedBox(height: 20),

//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: saveData,
//                 child: const Text("Save"),
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// =======================================================
// /// MODEL
// /// =======================================================
// class doctor {
//   List<Doctors> doctors;

//   doctor({required this.doctors});

//   factory doctor.fromJson(
//       Map<String, dynamic> json) {
//     return doctor(
//       doctors:
//           json["doctors"] != null
//               ? List<Doctors>.from(
//                   json["doctors"].map(
//                     (x) =>
//                         Doctors.fromJson(
//                             x),
//                   ),
//                 )
//               : [],
//     );
//   }
// }

// class Doctors {
//   final String id;
//   final int npi;
//   final String name;
//   final String gender;
//   final String phone;
//   final Address address;
//   final String credentials;
//   final List<String>
//       specialties;

//   Doctors({
//     required this.id,
//     required this.npi,
//     required this.name,
//     required this.gender,
//     required this.phone,
//     required this.address,
//     required this.credentials,
//     required this.specialties,
//   });

//   factory Doctors.fromJson(
//       Map<String, dynamic> json) {
//     return Doctors(
//       id:
//           json["id"]?.toString() ?? "",
//       npi: int.tryParse(
//               json["npi"]
//                   .toString()) ??
//           0,
//       name:
//           json["name"]?.toString() ??
//               "",
//       gender:
//           json["gender"]
//                   ?.toString() ??
//               "",
//       phone:
//           json["phone"]?.toString() ??
//               "",
//       address:
//           json["address"] != null
//               ? Address.fromJson(
//                   json["address"])
//               : Address.empty(),
//       credentials:
//           json["credentials"]
//                   ?.toString() ??
//               "",
//       specialties:
//           json["specialties"] !=
//                   null
//               ? List<String>.from(
//                   json["specialties"])
//               : [],
//     );
//   }
// }

// class Address {
//   final String city;
//   final String state;

//   Address({
//     required this.city,
//     required this.state,
//   });

//   factory Address.fromJson(
//       Map<String, dynamic> json) {
//     return Address(
//       city:
//           json["city"]?.toString() ??
//               "",
//       state:
//           json["state"]?.toString() ??
//               "",
//     );
//   }

//   factory Address.empty() {
//     return Address(
//       city: "",
//       state: "",
//     );
//   }
// }

