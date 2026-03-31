import 'package:shared_preferences/shared_preferences.dart';

class PremiumStatus {
  static const String _key = "isPremiumUser";

  // Save premium status
  static Future<void> setPremium(bool value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, value);
  }

  // Get premium status
  static Future<bool> isPremium() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_key) ?? false;
  }
}
