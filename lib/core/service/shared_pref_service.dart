import 'package:shared_preferences/shared_preferences.dart';

class Prefs {
  static late SharedPreferences _instance;
  static bool _isInitialized = false;

  static Future init() async {
    _instance = await SharedPreferences.getInstance();
    _isInitialized = true;
  }

  static bool get isInitialized => _isInitialized;

  static SharedPreferences get instance => _instance;

  static int? getInt(String key) {
    return _instance.getInt(key);
  }

  static String? getString(String key) {
    return _instance.getString(key);
  }

  static bool? getBool(String key) {
    return _instance.getBool(key);
  }

  static Future<bool> setInt(String key, int value) async {
    return await _instance.setInt(key, value);
  }

  static Future<bool> setString(String key, String value) async {
    return await _instance.setString(key, value);
  }

  static Future<bool> setBool(String key, bool value) async {
    return await _instance.setBool(key, value);
  }

  static Future<bool> remove(String key) async {
    return await _instance.remove(key);
  }
}
