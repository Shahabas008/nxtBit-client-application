import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static late SharedPreferences _prefs;

  static Future<SharedPreferences> init() async {
    _prefs = await SharedPreferences.getInstance();
    return _prefs;
  }

  ///Sets
  static Future<bool> setBool(String key, bool value) async =>
      await _prefs.setBool(key, value);
  static Future<bool> setDouble(String key, double value) async =>
      await _prefs.setDouble(key, value);
  static Future<bool> setInt(String key, int value) async =>
      await _prefs.setInt(key, value);
  static Future<bool> setString(String key, String value) async =>
      await _prefs.setString(key, value);
  static Future<bool> setStringList(String key, List<String> value) async =>
      await _prefs.setStringList(key, value);

  ///Gets
  static bool? getBool(String key) => _prefs.getBool(key);
  static double? getDouble(String key) => _prefs.getDouble(key);
  static int? getInt(String key) => _prefs.getInt(key);
  static String? getString(String key) => _prefs.getString(key);
  static List<String>? getStringList(String key) => _prefs.getStringList(key);

  /// Deletes
  static Future<bool> remove(String key) async => await _prefs.remove(key);
  static Future<bool> clear() async => await _prefs.clear();

  static Future<bool> setFixedLengthStringList(
      String key, List<String> value) async {
    const int maxLength = 10;
    if (value.length > maxLength) {
      value = value.sublist(value.length - maxLength);
    }
    bool result = await _prefs.setStringList(key, value);
    return result;
  }

  static List<String> getFixedLengthStringList(String key) {
    const int maxLength = 10;
    var value = _prefs.getStringList(key);
    if (value == null || value.isEmpty) {
      return [];
    }
    if (value.length > maxLength) {
      value = value.sublist(value.length - maxLength);
    }

    return value;
  }

  static Future<bool> removeFixedLengthStringList(String key) async {
    const int maxLength = 10;
    var value = _prefs.getStringList(key);
    if (value != null && value.length > maxLength) {
      value = value.sublist(value.length - maxLength);
    }
    return await _prefs.setStringList(key, value!);
  }
}
