import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  static const String _sessionKey = 'is_logged_in';
  static const String _emailKey = 'email';

  final RxBool isLoggedIn = false.obs;

  Future<void> loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    final loggedIn = prefs.getBool(_sessionKey) ?? false;
    isLoggedIn.value = loggedIn;
  }

  Future<bool> login(String email, String password) async {
    const validEmail = 'test@user.com';
    const validPassword = '123456';

    if (email == validEmail && password == validPassword) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_sessionKey, true);
      await prefs.setString(_emailKey, email);
      isLoggedIn.value = true;
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
    await prefs.remove(_emailKey);
    isLoggedIn.value = false;
  }
}


