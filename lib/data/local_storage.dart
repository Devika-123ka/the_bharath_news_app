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

  static Future setId(String id) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("id", id);
  }

  static Future<String?> getId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("id") ?? "";
  }

  static Future setUserName(String firstname) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("userName", firstname);
  }

  static Future<String?> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("userName") ?? "";
  }

  static Future setEmail(String email) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("email", email);
  }

  static Future<String?> getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("email") ?? "";
  }

  static Future setPhoneNo(String phoneno) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("phoneNumber", phoneno);
  }

  static Future<String?> getPhoneNo() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("phoneNumber") ?? "";
  }

  static Future setGender(String gender) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("gender", gender);
  }

  static Future<String?> getGender() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("gender") ?? "";
  }

  static Future setDataBirth(String databirth) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("dateOfBirth", databirth);
  }

  static Future<String?> getDataBirth() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("dateOfBirth") ?? "";
  }

  static Future setProfileImage(String profileimg) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("profileImage", profileimg);
  }

  static Future<String?> getProfileImage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("profileImage") ?? "";
  }

  static Future setStatus(String status) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("status", status);
  }

  static Future<String?> getStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("status") ?? "";
  }

  static Future setKycStatus(String kycstatus) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("KycStatus", kycstatus);
  }

  static Future<String?> getKycStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("KycStatus") ?? "";
  }
  static Future<void> setLanguage(String? language) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedLanguage', language ?? 'en');
  }

  static Future<String?> getLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('selectedLanguage');
}

static Future<void> setRoleType(String roleType) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('roleType', roleType );
  }

  static Future<String?> getRoleType() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('roleType');
}
}
