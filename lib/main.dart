import 'package:commerce/pages/home.dart';
import 'package:commerce/pages/registe_page.dart';
import 'package:commerce/services/user_service.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await UserService.loadUser();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final isRegistered = UserService.currentUser.value != null;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: isRegistered ? const Home() : const RegisterPage(),
    );
  }
}