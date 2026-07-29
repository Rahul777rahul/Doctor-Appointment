import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {

  bool isDarkMode = false;
Future<void> loadTheme() async {

  final prefs =
      await SharedPreferences.getInstance();

  setState(() {

    isDarkMode =
        prefs.getBool("isDark") ?? false;
  });
}

  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController address = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    loadData();
    loadTheme();
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();

    name.text = prefs.getString("name") ?? "";
    email.text = prefs.getString("email") ?? "";
    phone.text = prefs.getString("phone") ?? "";
    address.text = prefs.getString("address") ?? "";
  }

  /// 🔐 VALIDATION (UI only, logic unchanged)
  String? validateName(String? value) {
    if (value == null || value.isEmpty) return "Enter name";
    if (value.length < 3) return "Name too short";
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return "Enter email";
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
      return "Enter valid email";
    }
    return null;
  }

  String? validatePhone(String? value) {
    if (value == null || value.isEmpty) return "Enter phone";
    if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
      return "Enter 10 digit number";
    }
    return null;
  }

  String? validateAddress(String? value) {
    if (value == null || value.isEmpty) return "Enter address";
    return null;
  }

  /// 💾 SAVE (YOUR LOGIC UNCHANGED)
  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("name", name.text);
    await prefs.setString("email", email.text);
    await prefs.setString("phone", phone.text);
    await prefs.setString("address", address.text);

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Profile Updated")),
    );
  }

  InputDecoration field(String label, IconData icon) {
  return InputDecoration(
    labelText: label,

    labelStyle: TextStyle(
      color: isDarkMode
          ? Colors.white70
          : Colors.black54,
    ),

    prefixIcon: Icon(
      icon,
      color: Colors.lightBlue,
    ),

    filled: true,

    fillColor: isDarkMode
        ? const Color(0xff1E293B)
        : Colors.white,

    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),

    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(
        color: Colors.lightBlue,
        width: 1.5,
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
    "Edit Profile",
    style: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: 22,
    ),
  ),
),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),

        child: Container(
  decoration: BoxDecoration(
    color: isDarkMode
        ? const Color(0xff111827)
        : Colors.white,
    borderRadius: BorderRadius.circular(30),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(.08),
        blurRadius: 30,
        offset: const Offset(0, 10),
      ),
    ],
  ),
  child: Column(
    children: [
      Column(
  children: [
SizedBox(height: 30,),
    Container(
      height: 90,
      width: 90,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [
            Color(0xff2563EB),
            Color(0xff06B6D4),
          ],
        ),
      ),
      child: const Icon(
        Icons.person,
        color: Colors.white,
        size: 45,
      ),
    ),

    const SizedBox(height: 15),

    Text(
      "Edit Profile",
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: isDarkMode
            ? Colors.white
            : Colors.black,
      ),
    ),

    const SizedBox(height: 5),

    Text(
      "Update your personal information",
      style: TextStyle(
        color: Colors.grey.shade500,
      ),
    ),

    const SizedBox(height: 30),
  ],
),
      Padding(
        padding: const EdgeInsets.all(25),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
      
                      TextFormField(
                        controller: name,
                        style: TextStyle(
    color: isDarkMode
        ? Colors.white
        : Colors.black,
  ),
                        validator: validateName,
                        decoration: field("Name", Icons.person),
                      ),
      
                      const SizedBox(height: 15),
      
                      TextFormField(
                        controller: email,
                        style: TextStyle(
    color: isDarkMode
        ? Colors.white
        : Colors.black,
  ),
                        validator: validateEmail,
                        decoration: field("Email", Icons.email),
                      ),
      
                      const SizedBox(height: 15),
      
                      TextFormField(
                        controller: phone,
                        style: TextStyle(
    color: isDarkMode
        ? Colors.white
        : Colors.black,
  ),
                        keyboardType: TextInputType.number,
                        validator: validatePhone,
                        
                        decoration: field("Phone", Icons.phone),
                      ),
      
                      const SizedBox(height: 15),
      
                      TextFormField(
                        controller: address,
                        maxLines: 3,
                        validator: validateAddress,
                        style: TextStyle(
    color: isDarkMode
        ? Colors.white
        : Colors.black,
  ),
                        decoration: field("Address", Icons.location_on),
                      ),
      
                      const SizedBox(height: 25),
      
                      SizedBox(
  width: double.infinity,
  height: 58,
  child: ElevatedButton(
    onPressed: () {
      if (_formKey.currentState!.validate()) {
        saveData();
      }
    },
    style: ElevatedButton.styleFrom(
      elevation: 8,
      backgroundColor: Colors.transparent,
      shadowColor: Colors.blue.withOpacity(.3),
      padding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
    ),
    child: Ink(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [
            Color(0xff2563EB),
            Color(0xff06B6D4),
          ],
        ),
      ),
      child: const Center(
        child: Text(
          "Save Changes",
          style: TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ),
  ),
),
                    ],
                  ),
                ),
              ),
    ],
  ),
        ),
      ),
    );
  }
}