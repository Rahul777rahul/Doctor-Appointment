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
      prefixIcon: Icon(icon, color: Colors.lightBlue),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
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

      appBar: AppBar(
        leading: IconButton(
  icon: const Icon(Icons.arrow_back),
  onPressed: () {
    Navigator.pop(context);
  },
),
        backgroundColor: Colors.lightBlue,
        title: const Text("Edit Profile"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),

        child: Card(
          elevation: 10,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Form(
              key: _formKey,

              child: Column(
                children: [

                  TextFormField(
                    controller: name,
                    validator: validateName,
                    decoration: field("Name", Icons.person),
                  ),

                  const SizedBox(height: 15),

                  TextFormField(
                    controller: email,
                    validator: validateEmail,
                    decoration: field("Email", Icons.email),
                  ),

                  const SizedBox(height: 15),

                  TextFormField(
                    controller: phone,
                    keyboardType: TextInputType.number,
                    validator: validatePhone,
                    decoration: field("Phone", Icons.phone),
                  ),

                  const SizedBox(height: 15),

                  TextFormField(
                    controller: address,
                    maxLines: 3,
                    validator: validateAddress,
                    decoration: field("Address", Icons.location_on),
                  ),

                  const SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightBlue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          saveData(); // 🔥 YOUR ORIGINAL LOGIC
                        }
                      },

                      child: const Text(
                        "Save",
                        style: TextStyle(fontSize: 16,color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}