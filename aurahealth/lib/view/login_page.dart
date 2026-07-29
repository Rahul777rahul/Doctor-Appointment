import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
//import '../controller/auth_controller.dart';
import 'main_screen.dart';
import 'signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final Color darkBlue = const Color.fromARGB(255, 91, 165, 250);
  final Color lightBlue = const Color.fromRGBO(179, 229, 252, 1);

  final _formKey = GlobalKey<FormState>();

  TextEditingController emailctr = TextEditingController();
  TextEditingController passctr = TextEditingController();

  bool hide = true;
  bool isLoading = false;

  // ✅ Your Email Validation
  String? emailval(String email) {
    if (email.isEmpty) {
      return 'Email cannot be empty';
    }
    if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
        .hasMatch(email)) {
      return 'Enter a valid email';
    }
    return null;
  }

  // ✅ Your Password Validation
  String? passval(String pass) {
    if (pass.isEmpty) {
      return 'Password cannot be empty';
    }
    if (pass.length < 6) {
      return 'Password must be at least 6 characters';
    }
    if (!RegExp(r'[A-Z]').hasMatch(pass)) {
      return 'Password must contain one uppercase letter';
    }
    if (!RegExp(r'[0-9]').hasMatch(pass)) {
      return 'Password must contain one number';
    }
    return null;
  }

  // ✅ Login Function
  Future<void> login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    final prefs = await SharedPreferences.getInstance();

    String? savedEmail = prefs.getString('email');
    String? savedPass = prefs.getString('password');

    if (emailctr.text == savedEmail &&
        passctr.text == savedPass) {

      await prefs.setBool('isLogin', true);

      setState(() => isLoading = false);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => MainScreen(toggleTheme: () {}),
        ),
      );

    } else {
      setState(() => isLoading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Invalid Email or Password"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue[50],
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
                color: Colors.black.withOpacity(0.15),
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
                TweenAnimationBuilder(
  duration: const Duration(milliseconds: 1200),
  tween: Tween<double>(begin: 0.0, end: 1.0),
  builder: (context, double value, child) {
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
      color: Colors.white,
      shape: BoxShape.circle,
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

                const SizedBox(height: 25),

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
    "Aura Health",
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
    "Your Health, Our Priority",
    style: TextStyle(
      color: Colors.grey,
      fontSize: 15,
    ),
  ),
),

                const SizedBox(height: 35),

                // Email
                TextFormField(
                  controller: emailctr,
                  keyboardType:
                      TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: "Email Address",
                    prefixIcon: const Icon(
                      Icons.email_outlined,
                      color: Color(0xFF2196F3),
                    ),
                    filled: true,
                    fillColor:
                        Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) =>
                      emailval(value ?? ''),
                ),

                const SizedBox(height: 18),

                // Password
                TextFormField(
                  controller: passctr,
                  obscureText: hide,
                  decoration: InputDecoration(
                    hintText: "Password",
                    prefixIcon: const Icon(
                      Icons.lock_outline,
                      color: Color(0xFF2196F3),
                    ),
                    filled: true,
                    fillColor:
                        Colors.grey.shade100,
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
                  validator: (value) =>
                      passval(value ?? ''),
                ),

                const SizedBox(height: 30),

                // Login Button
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
                          isLoading ? null : login,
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
                              "LOGIN",
                              style: TextStyle(
                                color:
                                    Colors.white,
                                fontSize: 16,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                TweenAnimationBuilder(
  duration: const Duration(milliseconds: 1800),
  tween: Tween<double>(begin: 40, end: 0),
  builder: (context, double value, child) {
    return Transform.translate(
      offset: Offset(0, value),
      child: Opacity(
        opacity: 1 - (value / 40),
        child: child,
      ),
    );
  },
  child: TextButton(
    onPressed: () {
      Navigator.push(
  context,
  PageRouteBuilder(
    transitionDuration: const Duration(milliseconds: 900),
    reverseTransitionDuration: const Duration(milliseconds: 900),
    pageBuilder: (context, animation, secondaryAnimation) =>
        const SignupPage(),
    transitionsBuilder:
        (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0);
      const end = Offset.zero;

      final curvedAnimation = CurvedAnimation(
        parent: animation,
        curve: Curves.easeInOutCubic,
      );

      return SlideTransition(
        position: Tween<Offset>(
          begin: begin,
          end: end,
        ).animate(curvedAnimation),
        child: child,
      );
    },
  ),
);
    },
    child: const Text(
      "Don't have an account? Sign Up",
      style: TextStyle(
        color: Color(0xFF1976D2),
        fontWeight: FontWeight.w600,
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
  ),
),
    );
  }
}
