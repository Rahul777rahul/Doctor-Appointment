import 'package:shared_preferences/shared_preferences.dart';

class AuthController {
  Future<bool> login(String email, String pass) async {
    final prefs = await SharedPreferences.getInstance();

    String? savedEmail = prefs.getString("email");
    String? savedPass = prefs.getString("password");

    if (email == savedEmail && pass == savedPass) {
      await prefs.setBool("isLogin", true);
      return true;
    }
    return false;
  }
}