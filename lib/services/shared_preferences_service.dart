import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

class SharedPreferencesService {
  static const String _diaryEntriesKey = 'diary_entries';
  static const String _userDataKey = 'user_data';
  static const String _usersKey = 'users';

  // Save diary entries
  static Future<void> saveDiaryEntries(List<Map<String, dynamic>> entries) async {
    final prefs = await SharedPreferences.getInstance();
    final entriesJson = entries.map((entry) {
      // Convert Color to string before encoding
      final entryCopy = Map<String, dynamic>.from(entry);
      if (entryCopy['color'] is Color) {
        final color = entryCopy['color'] as Color;
        entryCopy['color'] = '${color.value}';
      }
      return jsonEncode(entryCopy);
    }).toList();
    await prefs.setStringList(_diaryEntriesKey, entriesJson);
  }

  // Load diary entries
  static Future<List<Map<String, dynamic>>> loadDiaryEntries() async {
    final prefs = await SharedPreferences.getInstance();
    final entriesJson = prefs.getStringList(_diaryEntriesKey) ?? [];
    
    return entriesJson.map((entryJson) {
      final Map<String, dynamic> entry = jsonDecode(entryJson);
      // Convert color back to Color object if it's stored as string
      if (entry['color'] is String) {
        final colorValue = int.parse(entry['color']);
        entry['color'] = Color(colorValue);
      }
      return entry;
    }).toList();
  }

  // Save user data
  static Future<void> saveUserData(Map<String, dynamic> userData) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userDataKey, jsonEncode(userData));
  }

  // Load user data
  static Future<Map<String, dynamic>?> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final userDataJson = prefs.getString(_userDataKey);
    if (userDataJson != null) {
      return jsonDecode(userDataJson);
    }
    return null;
  }

  // Save users (for authentication)
  static Future<void> saveUsers(List<Map<String, dynamic>> users) async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = users.map((user) => jsonEncode(user)).toList();
    await prefs.setStringList(_usersKey, usersJson);
  }

  // Load users (for authentication)
  static Future<List<Map<String, dynamic>>> loadUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getStringList(_usersKey) ?? [];
    final users = usersJson.map((userJson) => Map<String, dynamic>.from(jsonDecode(userJson))).toList();
    
    // Add static default account if it doesn't exist
    final hasDefaultAccount = users.any((user) => user['username'] == 'Jai');
    if (!hasDefaultAccount) {
      users.add({
        'username': 'Jai',
        'email': 'jai@example.com',
        'password': 'Ibe',
        'securityQuestion': 'What is your favorite color?',
        'securityAnswer': 'blue',
      });
      // Save the updated users list
      await saveUsers(users);
    }
    
    return users;
  }

  // Register a new user
  static Future<bool> registerUser({
    required String username,
    required String email,
    required String password,
    required String securityQuestion,
    required String securityAnswer,
  }) async {
    final users = await loadUsers();
    
    // Check if user already exists
    final existingUser = users.any((user) => 
        user['username'].toLowerCase() == username.toLowerCase() ||
        user['email'].toLowerCase() == email.toLowerCase());
    
    if (existingUser) {
      return false; // User already exists
    }

    // Add new user
    users.add({
      'username': username,
      'email': email,
      'password': password,
      'securityQuestion': securityQuestion,
      'securityAnswer': securityAnswer.toLowerCase(),
    });

    await saveUsers(users);
    return true;
  }

  // Authenticate user
  static Future<Map<String, dynamic>?> authenticateUser({
    required String usernameOrEmail,
    required String password,
  }) async {
    final users = await loadUsers();
    
    final user = users.firstWhere(
      (user) => 
        (user['username'].toLowerCase() == usernameOrEmail.toLowerCase() ||
         user['email'].toLowerCase() == usernameOrEmail.toLowerCase()) &&
        user['password'] == password,
      orElse: () => <String, dynamic>{},
    );

    return user.isEmpty ? null : user;
  }

  // Clear all data
  static Future<void> clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
