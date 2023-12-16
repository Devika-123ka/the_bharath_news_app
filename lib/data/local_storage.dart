import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageClass {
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

  static Future setPhoneNo(String phoneno) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("phoneNumber", phoneno);
  }

  static Future<String?> getPhoneNo() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("phoneNumber") ?? "";
  }

  static Future<void> setLanguage(String? language) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedLanguage', language ?? 'en');
  }

  static Future<String?> getLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('selectedLanguage') ?? "en";
  }
  static Future<void> setToken(String? token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token ?? '');
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token') ?? "";
  }
}
