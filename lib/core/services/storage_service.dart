import 'package:shared_preferences/shared_preferences.dart';

/// Thin SharedPreferences wrapper. Single source of truth for persistence.
class StorageService {
  StorageService(this._prefs);
  final SharedPreferences _prefs;

  static Future<StorageService> create() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return StorageService(prefs);
  }

  // ----- Generic
  String? getString(String key) => _prefs.getString(key);
  Future<bool> setString(String key, String value) =>
      _prefs.setString(key, value);
  bool? getBool(String key) => _prefs.getBool(key);
  Future<bool> setBool(String key, bool value) => _prefs.setBool(key, value);
  int? getInt(String key) => _prefs.getInt(key);
  Future<bool> setInt(String key, int value) => _prefs.setInt(key, value);
  double? getDouble(String key) => _prefs.getDouble(key);
  Future<bool> setDouble(String key, double value) =>
      _prefs.setDouble(key, value);
  List<String> getStringList(String key) =>
      _prefs.getStringList(key) ?? <String>[];
  Future<bool> setStringList(String key, List<String> values) =>
      _prefs.setStringList(key, values);
  Future<bool> remove(String key) => _prefs.remove(key);
  Future<bool> clear() => _prefs.clear();
  Set<String> keys() => _prefs.getKeys();
}
