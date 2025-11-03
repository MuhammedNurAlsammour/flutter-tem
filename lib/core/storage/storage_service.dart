import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@singleton
class StorageService {
  static const _tokenKey = 'access_token';
  static const _refreshTokenKey = 'refresh_token';
  static const _userPermissionsKey = 'user_permissions';
  static const _userRolesKey = 'user_roles';
  static const _userDataKey = 'user_data';

  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  // Token Management
  Future<void> saveAccessToken(String token) async {
    await _secureStorage.write(key: _tokenKey, value: token);
  }

  Future<String?> getAccessToken() async {
    return await _secureStorage.read(key: _tokenKey);
  }

  Future<void> saveRefreshToken(String token) async {
    await _secureStorage.write(key: _refreshTokenKey, value: token);
  }

  Future<String?> getRefreshToken() async {
    return await _secureStorage.read(key: _refreshTokenKey);
  }

  Future<void> clearToken() async {
    await _secureStorage.delete(key: _tokenKey);
    await _secureStorage.delete(key: _refreshTokenKey);
  }

  // User Data Management
  Future<void> saveUserData(Map<String, dynamic> userData) async {
    await _secureStorage.write(key: _userDataKey, value: jsonEncode(userData));
  }

  Future<Map<String, dynamic>?> getUserData() async {
    final userDataString = await _secureStorage.read(key: _userDataKey);
    if (userDataString != null) {
      return jsonDecode(userDataString);
    }
    return null;
  }

  // Helper method to get specific user data fields
  Future<bool?> getUserDataBool(String key) async {
    final userData = await getUserData();
    return userData?[key] as bool?;
  }

  Future<String?> getUserDataString(String key) async {
    final userData = await getUserData();
    return userData?[key] as String?;
  }

  Future<void> clearUserMainData() async {
    await _secureStorage.delete(key: _userDataKey);
  }

  // Permissions Management
  Future<void> saveUserPermissions(List<String> permissions) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userPermissionsKey, jsonEncode(permissions));
  }

  Future<List<String>> getUserPermissions() async {
    final prefs = await SharedPreferences.getInstance();
    final permissionsString = prefs.getString(_userPermissionsKey);
    if (permissionsString != null) {
      final List<dynamic> decoded = jsonDecode(permissionsString);
      return decoded.cast<String>();
    }
    return [];
  }

  Future<void> saveUserRoles(List<String> roles) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userRolesKey, jsonEncode(roles));
  }

  Future<List<String>> getUserRoles() async {
    final prefs = await SharedPreferences.getInstance();
    final rolesString = prefs.getString(_userRolesKey);
    if (rolesString != null) {
      final List<dynamic> decoded = jsonDecode(rolesString);
      return decoded.cast<String>();
    }
    return [];
  }

  Future<void> clearUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userPermissionsKey);
    await prefs.remove(_userRolesKey);
    await clearUserMainData();
  }

  Future<void> clearAll() async {
    await clearToken();
    await clearUserData();
  }

  // Generic String Operations
  Future<void> setString(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  Future<String?> getString(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  Future<void> setBool(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
  }

  Future<int?> getInt(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(key);
  }

  Future<bool?> getBool(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(key);
  }

  Future<void> remove(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }

  // Employee Data Management - Angular'daki employee data storage gibi
  static const _employeeDataKey = 'employee_data';

  Future<void> saveEmployeeData(Map<String, dynamic> employeeData) async {
    await _secureStorage.write(
        key: _employeeDataKey, value: jsonEncode(employeeData));
  }

  Future<Map<String, dynamic>?> getEmployeeData() async {
    final employeeDataString = await _secureStorage.read(key: _employeeDataKey);
    if (employeeDataString != null) {
      return jsonDecode(employeeDataString);
    }
    return null;
  }

  Future<void> clearEmployeeData() async {
    await _secureStorage.delete(key: _employeeDataKey);
  }

  // Session Management - Angular'daki session timer gibi
  static const _sessionStartTimeKey = 'session_start_time';
  static const _isGuestKey = 'is_guest';
  static const _userRoleKey = 'user_role';

  Future<void> saveSessionStartTime(DateTime startTime) async {
    await setString(_sessionStartTimeKey, startTime.toIso8601String());
  }

  Future<DateTime?> getSessionStartTime() async {
    final timeString = await getString(_sessionStartTimeKey);
    if (timeString != null) {
      return DateTime.parse(timeString);
    }
    return null;
  }

  // Guest mode management
  Future<void> saveGuestMode(bool isGuest) async {
    await setBool(_isGuestKey, isGuest);
  }

  Future<bool> isGuestMode() async {
    return await getBool(_isGuestKey) ?? false;
  }

  Future<void> saveUserRole(String role) async {
    await setString(_userRoleKey, role);
  }

  Future<String?> getUserRole() async {
    return await getString(_userRoleKey);
  }

  // Clear all data including employee data
  Future<void> clearAllData() async {
    await clearToken();
    await clearUserData();
    await clearEmployeeData();
    await remove(_sessionStartTimeKey);
    await remove(_isGuestKey);
    await remove(_userRoleKey);
  }
}
