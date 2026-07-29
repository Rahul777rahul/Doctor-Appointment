import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {

  final Color darkBlue = const Color.fromARGB(255, 91, 165, 250);
  final Color lightBlue = const Color.fromRGBO(179,  229, 252, 1);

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
    body: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF4FACFE),
            Color(0xFF00C6FB),
          ],
        ),
      ),
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.15),
                    blurRadius: 25,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    // Logo
                    // Logo
TweenAnimationBuilder(
  duration: const Duration(milliseconds: 1200),
  tween: Tween<double>(begin: 0, end: 1),
  builder: (context, value, child) {
    return Transform.scale(
      scale: value,
      child: Opacity(
        opacity: value,
        child: child,
      ),
    );
  },
  child: Container(
    height: 110,
    width: 110,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: Colors.blue.withOpacity(.25),
          blurRadius: 20,
        ),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.all(15),
      child: Image.asset("assets/newlogo.png"),
    ),
  ),
),

const SizedBox(height: 20),

// Create Account (appears after logo)
TweenAnimationBuilder(
  duration: const Duration(milliseconds: 1400),
  tween: Tween<double>(begin: 30, end: 0),
  builder: (context, double value, child) {
    return Transform.translate(
      offset: Offset(0, value),
      child: Opacity(
        opacity: 1 - (value / 30),
        child: child,
      ),
    );
  },
  child: const Text(
    "Create Account",
    style: TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.bold,
      color: Color(0xFF1976D2),
    ),
  ),
),


const SizedBox(height: 8),
TweenAnimationBuilder(
  duration: const Duration(milliseconds: 1700),
  tween: Tween<double>(begin: 30, end: 0),
  builder: (context, double value, child) {
    return Transform.translate(
      offset: Offset(0, value),
      child: Opacity(
        opacity: 1 - (value / 30),
        child: child,
      ),
    );
  },
  child: const Text(
    "Join Aura Health Today",
    style: TextStyle(
      color: Colors.grey,
      fontSize: 15,
    ),
  ),
),
// Subtitle (appears after title)


                    const SizedBox(height: 8),

                    

                    const SizedBox(height: 30),

                    // Name
                    TextFormField(
                      controller: name,
                      validator: (value) =>
                          nameVal(value ?? ''),
                      decoration: InputDecoration(
                        hintText: "Full Name",
                        prefixIcon: const Icon(
                          Icons.person_outline,
                          color: Color(0xFF2196F3),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(18),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Email
                    TextFormField(
                      controller: email,
                      keyboardType:
                          TextInputType.emailAddress,
                      validator: (value) =>
                          emailVal(value ?? ''),
                      decoration: InputDecoration(
                        hintText: "Email Address",
                        prefixIcon: const Icon(
                          Icons.email_outlined,
                          color: Color(0xFF2196F3),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(18),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Password
                    TextFormField(
                      controller: pass,
                      obscureText: hide,
                      validator: (value) =>
                          passVal(value ?? ''),
                      decoration: InputDecoration(
                        hintText: "Password",
                        prefixIcon: const Icon(
                          Icons.lock_outline,
                          color: Color(0xFF2196F3),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(18),
                          borderSide: BorderSide.none,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            hide
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              hide = !hide;
                            });
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Confirm Password
                    TextFormField(
                      controller: confirmPass,
                      obscureText: hideConfirm,
                      validator: (value) =>
                          confirmPassVal(value ?? ''),
                      decoration: InputDecoration(
                        hintText: "Confirm Password",
                        prefixIcon: const Icon(
                          Icons.lock_reset_outlined,
                          color: Color(0xFF2196F3),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(18),
                          borderSide: BorderSide.none,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            hideConfirm
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              hideConfirm =
                                  !hideConfirm;
                            });
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Signup Button
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient:
                              const LinearGradient(
                            colors: [
                              Color(0xFF4FACFE),
                              Color(0xFF00C6FB),
                            ],
                          ),
                          borderRadius:
                              BorderRadius.circular(18),
                        ),
                        child: ElevatedButton(
                          onPressed:
                              isLoading ? null : signup,
                          style:
                              ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.transparent,
                            shadowColor:
                                Colors.transparent,
                          ),
                          child: isLoading
                              ? const CircularProgressIndicator(
                                  color:
                                      Colors.white,
                                )
                              : const Text(
                                  "CREATE ACCOUNT",
                                  style: TextStyle(
                                    color:
                                        Colors.white,
                                    fontWeight:
                                        FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "Already have an account? Login",
                        style: TextStyle(
                          color: Color(0xFF1976D2),
                          fontWeight:
                              FontWeight.w600,
                        ),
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