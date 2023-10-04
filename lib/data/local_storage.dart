import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static Future setUserId(String userid) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("userId", userid);
  }

  static Future<String?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("userId") ?? "";
  }

  static Future setAuthenticate(bool authencate) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool("isAuthenticate", authencate);
  }

  static Future<bool?> getAuthenticate() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool("isAuthenticate");
  }
}
