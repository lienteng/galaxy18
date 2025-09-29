import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../constants/storage_keys.dart';

class LocalStorageService extends GetxService {
  static final LocalStorageService _instance = LocalStorageService._internal();
  factory LocalStorageService() => _instance;
  LocalStorageService._internal();

  SharedPreferences? _prefs;

  @override
  Future<LocalStorageService> init() async {
    _prefs ??= await SharedPreferences.getInstance();
    return this;
  }

  // Token management
  Future<void> saveToken(String token) async {
    await _prefs?.setString(StorageKeys.accessTokenKey, token);
  }

  Future<String?> getToken() async {
    return _prefs?.getString(StorageKeys.accessTokenKey);
  }

  Future<void> removeToken() async {
    await _prefs?.remove(StorageKeys.accessTokenKey);
  }

  // Refresh token management
  Future<void> saveRefreshToken(String refreshToken) async {
    await _prefs?.setString('refresh_token', refreshToken);
  }

  Future<String?> getRefreshToken() async {
    return _prefs?.getString('refresh_token');
  }

  // User data management
  Future<void> saveUserData(Map<String, dynamic> userData) async {
    await _prefs?.setString(StorageKeys.userDataKey, jsonEncode(userData));
  }

  Future<Map<String, dynamic>?> getUserData() async {
    final userDataString = _prefs?.getString(StorageKeys.userDataKey);
    if (userDataString != null) {
      return jsonDecode(userDataString);
    }
    return null;
  }

  // Generic save/get methods
  Future<void> saveString(String key, String value) async {
    await _prefs?.setString(key, value);
  }

  Future<String?> getString(String key) async {
    return _prefs?.getString(key);
  }

  Future<void> saveInt(String key, int value) async {
    await _prefs?.setInt(key, value);
  }

  Future<int?> getInt(String key) async {
    return _prefs?.getInt(key);
  }

  Future<void> saveBool(String key, bool value) async {
    await _prefs?.setBool(key, value);
  }

  Future<bool?> getBool(String key) async {
    return _prefs?.getBool(key);
  }

  Future<void> saveDouble(String key, double value) async {
    await _prefs?.setDouble(key, value);
  }

  Future<double?> getDouble(String key) async {
    return _prefs?.getDouble(key);
  }

  // Clear all data
  Future<void> clearAll() async {
    await _prefs?.clear();
  }

  // Remove specific key
  Future<void> remove(String key) async {
    await _prefs?.remove(key);
  }

  // Check if key exists
  bool containsKey(String key) {
    return _prefs?.containsKey(key) ?? false;
  }
}
