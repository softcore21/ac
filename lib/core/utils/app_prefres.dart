import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  // Private constructor
  AppPreferences._privateConstructor();

  // Singleton instance
  static final AppPreferences _instance = AppPreferences._privateConstructor();

  // Public getter for the singleton
  static AppPreferences get instance => _instance;

  // SharedPreferences instance
  SharedPreferences? _prefs;

  // ---------------------- INIT ----------------------
  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  // ---------------------- TOKEN ----------------------
  Future<void> setToken(String token) async {
    await _prefs?.setString('auth_token', token);
  }

  String? get token => _prefs?.getString('auth_token');

  Future<void> clearToken() async {
    await _prefs?.remove('auth_token');
  }

  // ---------------------- LOGIN STATUS ----------------------
  Future<void> setIsLoggedIn(String value) async {
    await _prefs?.setString('is_logged_in', value);
  }

  bool get isLogin => _prefs?.getString('is_logged_in') != null;

  // ---------------------- ADMIN STATUS ----------------------
  Future<void> setAdmin(bool value) async {
    await _prefs?.setBool('is_admin', value);
  }

  bool get isAdmin => _prefs?.getBool('is_admin') ?? false;

  // ---------------------- LOGIN DATA ----------------------
  Map<String, dynamic> get loginData {
    return jsonDecode(_prefs?.getString('is_logged_in') ?? '');
  }

  // ---------------------- CLEAR ALL ----------------------
  Future<void> clearAll() async {
    await _prefs?.clear();
  }
}
