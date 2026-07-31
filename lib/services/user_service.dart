import 'package:flutter/material.dart';

class UserModel {
  final String name;
  final String email;
  final String? imagePath;

  UserModel({
    required this.name,
    required this.email,
    this.imagePath, required String phone,
  });
}

class UserService {
  // Начальный пользователь-гость
  static final UserModel _guestUser = UserModel(
    name: 'Guest',
    email: 'guest@example.com',
    phone: '+996 123 456 789',
    imagePath: null,
  );

  // Хранилище всех сохраненных вариантов профиля в оперативной памяти
  static final List<UserModel> userHistory = [_guestUser];

  // Реактивная переменная (всегда не null!)
  static final ValueNotifier<UserModel> currentUser = ValueNotifier<UserModel>(_guestUser);

  // Метод сохранения
  static void saveUser(UserModel user) {
    userHistory.add(user);
    currentUser.value = user;
  }
  static  void logout(){
    currentUser.value = UserModel(name: 'Guest', email: 'guest@example.com',phone: '+996 123 456 789');
  }

  // Метод сброса
  static void resetToGuest() {
    currentUser.value = _guestUser;
  }
}