import 'package:commerce/pages/CartPage.dart';
import 'package:commerce/pages/Product_Page.dart';
import 'package:commerce/pages/Settings_Page.dart';
import 'package:commerce/ui/Appbar.dart';
import 'package:commerce/widgets/home/BannerSlide.dart';
import 'package:flutter/material.dart';
import 'package:commerce/widgets/home/Home_Cards.dart';
import 'package:commerce/widgets/home/search_bar.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      
      appBar: const Header(), 

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 26),
                CustomSearchInput(),
                const SizedBox(height: 22),
                SizedBox(height: 240, child: BannerSlider()),
                const SizedBox(height: 22),
                HomeCards(),
                const SizedBox(height: 26),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xffF8F7F7),
        selectedItemColor: const Color(0xff6055D8),
        unselectedItemColor: const Color(0xff9E9E9E),
        currentIndex: 0, // Подсвечен домик
        onTap: (index) {
          if (index == 1) {
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (context, anim, sep) => const ProductPage(),
                transitionsBuilder: (context, anim, sep, child) => FadeTransition(opacity: anim, child: child),
              ),
            );
          }
          if (index == 2) {
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (context, anim, sep) => const Cart_Page(),
                transitionsBuilder: (context, anim, sep, child) => FadeTransition(opacity: anim, child: child),
              ),
            );
          }
                    if (index == 3) {
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (context, anim, sep) => const SettingsPage(),
                transitionsBuilder: (context, anim, sep, child) => FadeTransition(opacity: anim, child: child),
              ),
            );
          }
        },
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
        ],
      ),
    );
  }
}