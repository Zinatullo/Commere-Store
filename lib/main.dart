import 'package:commerce/ui/home.dart';
import 'package:flutter/material.dart';
import 'ui/Appbar.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // УБРАЛИ const отсюда, так как тело (Home) содержXC$RBVnui9,p.-[/0|/*-/*ит динамический слайдер!
    return Scaffold( 
      appBar: const Header(), // const можно оставить только тут, если AppBar статичен
      body: const Home(),    
    );
  }
}
