import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController pass = TextEditingController();
  TextEditingController confirmPass = TextEditingController();

  bool hide = true;
  bool hideConfirm = true;
  bool isLoading = false;

  // ✅ Name Validation
  String? nameVal(String value) {
    if (value.isEmpty) return "Name cannot be empty";
    if (value.length < 3) return "Enter valid name";
    return null;
  }

  // ✅ Email Validation
  String? emailVal(String email) {
    if (email.isEmpty) return 'Email cannot be empty';
    if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
        .hasMatch(email)) {
      return 'Enter a valid email';
    }
    return null;
  }

  // ✅ Password Validation
  String? passVal(String pass) {
    if (pass.isEmpty) return 'Password cannot be empty';
    if (pass.length < 6) return 'Minimum 6 characters';
    if (!RegExp(r'[A-Z]').hasMatch(pass)) {
      return 'Must contain uppercase letter';
    }
    if (!RegExp(r'[0-9]').hasMatch(pass)) {
      return 'Must contain a number';
    }
    return null;
  }

  // ✅ Confirm Password Validation
  String? confirmPassVal(String value) {
    if (value.isEmpty) return "Confirm your password";
    if (value != pass.text) return "Passwords do not match";
    return null;
  }

  // ✅ Signup Function
  Future<void> signup() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("name", name.text);
    await prefs.setString("email", email.text);
    await prefs.setString("password", pass.text);

    setState(() => isLoading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Signup Successful"),
        backgroundColor: Colors.green,
      ),
    );

    // Clear fields (optional)
    name.clear();
    email.clear();
    pass.clear();
    confirmPass.clear();

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue[50],
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Card(
                elevation: 10,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(25),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      // 🔵 Icon
                      Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Colors.lightBlue[100],
                          shape: BoxShape.circle,
                        ),
                        child: Image.asset(
              "assets/newlogo.png",
              width: 70,
              height: 70,
            ),
                      ),

                      const SizedBox(height: 15),

                      const Text(
                        "Create Account",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.lightBlue,
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        "Signup to continue",
                        style: TextStyle(color: Colors.grey),
                      ),

                      const SizedBox(height: 25),

                      // 👤 Name
                      TextFormField(
                        controller: name,
                        decoration: InputDecoration(
                          labelText: "Name",
                          prefixIcon: const Icon(Icons.person,
                              color: Colors.lightBlue),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) => nameVal(value ?? ''),
                      ),

                      const SizedBox(height: 15),

                      // 📧 Email
                      TextFormField(
                        controller: email,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: "Email",
                          prefixIcon: const Icon(Icons.email,
                              color: Colors.lightBlue),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) => emailVal(value ?? ''),
                      ),

                      const SizedBox(height: 15),

                      // 🔒 Password
                      TextFormField(
                        controller: pass,
                        obscureText: hide,
                        decoration: InputDecoration(
                          labelText: "Password",
                          prefixIcon: const Icon(Icons.lock,
                              color: Colors.lightBlue),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              hide
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () {
                              setState(() => hide = !hide);
                            },
                          ),
                        ),
                        validator: (value) => passVal(value ?? ''),
                      ),

                      const SizedBox(height: 15),

                      // 🔒 Confirm Password
                      TextFormField(
                        controller: confirmPass,
                        obscureText: hideConfirm,
                        decoration: InputDecoration(
                          labelText: "Confirm Password",
                          prefixIcon: const Icon(Icons.lock_outline,
                              color: Colors.lightBlue),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              hideConfirm
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () {
                              setState(() => hideConfirm = !hideConfirm);
                            },
                          ),
                        ),
                        validator: (value) =>
                            confirmPassVal(value ?? ''),
                      ),

                      const SizedBox(height: 25),

                      // 🔵 Signup Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: isLoading ? null : signup,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.lightBlue,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: isLoading
                              ? const CircularProgressIndicator(
                                  color: Colors.white)
                              : const Text(
                                  "Signup",
                                  style: TextStyle(fontSize: 16),
                                ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // 🔙 Back to Login
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "Already have an account? Login",
                          style: TextStyle(color: Colors.lightBlue),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}