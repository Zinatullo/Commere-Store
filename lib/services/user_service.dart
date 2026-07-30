import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserModel {
  final String name;
  final String email;
  final String? imagePath;

  UserModel({
    required this.name,
    required this.email,
    this.imagePath,
  });
}

class UserService {
  static const _keyName = 'user_name';
  static const _keyEmail = 'user_email';
  static const _keyImagePath = 'user_image_path';

  static final ValueNotifier<UserModel?> currentUser = ValueNotifier(null);

  // Принимаем ТОЛЬКО модель — никаких дублирующих name, email!
  static Future<void> saveUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyName, user.name);
    await prefs.setString(_keyEmail, user.email);
    if (user.imagePath != null) {
      await prefs.setString(_keyImagePath, user.imagePath!);
    }

    currentUser.value = user;
  }

  static Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString(_keyName);
    final email = prefs.getString(_keyEmail);
    final imagePath = prefs.getString(_keyImagePath);

    if (name != null && email != null) {
      currentUser.value = UserModel(
        name: name,
        email: email,
        imagePath: imagePath,
      );
    }
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    currentUser.value = null;
  }
}