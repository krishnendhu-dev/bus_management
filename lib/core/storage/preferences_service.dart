import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  Future<void> saveLoginState(bool value) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('isLoggedIn', value);
  }

  Future<bool> getLoginState() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getBool('isLoggedIn') ?? false;
  }

  Future<void> saveRole(String role) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('role', role);
  }

  Future<String?> getRole() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString('role');
  }

  Future<void> clearLoginData() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove('isLoggedIn');
    await prefs.remove('role');
  }
}