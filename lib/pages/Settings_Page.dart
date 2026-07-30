import 'dart:io';
import 'package:commerce/pages/CartPage.dart';
import 'package:commerce/pages/Product_Page.dart';
import 'package:commerce/pages/home.dart';
import 'package:commerce/pages/profile_sub_pages.dart';
import 'package:commerce/pages/registe_page.dart';
import 'package:commerce/widgets/settingsDetailPage.dart';
import 'package:flutter/material.dart';
import 'package:commerce/services/user_service.dart';
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  // Диалог для пункта Share App
  void _showShareDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Share App', style: TextStyle(fontWeight: FontWeight.bold)),
        content: const Text('Ссылка на приложение скопирована в буфер обмена!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK', style: TextStyle(color: Color(0xFF6055D8))),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ValueListenableBuilder<UserModel?>(
          valueListenable: UserService.currentUser,
          builder: (context, user, child) {
            final userName = user?.name.isNotEmpty == true ? user!.name : 'Mark Adam';
            final userEmail = user?.email.isNotEmpty == true ? user!.email : 'Sunny_Koelpin45@hotmail.com';
            final imagePath = user?.imagePath;
            final hasLocalImage = imagePath != null && imagePath.isNotEmpty && File(imagePath).existsSync();

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  // Аватарка или иконка
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: const Color(0xFFF8F7F7),
                    backgroundImage: hasLocalImage ? FileImage(File(imagePath)) : null,
                    child: !hasLocalImage
                        ? const Icon(
                            Icons.person,
                            size: 55,
                            color: Color(0xFF9E9E9E),
                          )
                        : null,
                  ),
                  const SizedBox(height: 16),

                  // Имя
                  Text(
                    userName,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Email
                  Text(
                    userEmail,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade500,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // 1. Profile (Переход в редактирование)
                  _buildMenuItem(
                    icon: Icons.person,
                    title: 'Profile',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const EditProfilePage()),
                      );
                    },
                  ),

                  // 2. Setting (Переход на детальный SettingsDetailPage)
                  _buildMenuItem(
                    icon: Icons.settings,
                    title: 'Setting',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const SettingsDetailPage()),
                      );
                    },
                  ),

                  // 3. Contact (Переход на страницу контактов)
                  _buildMenuItem(
                    icon: Icons.email,
                    title: 'Contact',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ContactPage()),
                      );
                    },
                  ),

                  // 4. Share App (Вызов диалога)
                  _buildMenuItem(
                    icon: Icons.share,
                    title: 'Share App',
                    onTap: () => _showShareDialog(context),
                  ),

                  // 5. Help (Переход в справочный раздел)
                  _buildMenuItem(
                    icon: Icons.help,
                    title: 'Help',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const HelpPage()),
                      );
                    },
                  ),

                  const SizedBox(height: 30),

                  // Кнопка Sign Out
                  TextButton(
                    onPressed: () async {
                      await UserService.logout();
                      if (context.mounted) {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => const RegisterPage()),
                          (route) => false,
                        );
                      }
                    },
                    child: const Text(
                      'Sign Out',
                      style: TextStyle(
                        color: Color(0xFFFF5722),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xffF8F7F7),
        selectedItemColor: const Color(0xff6055D8),
        unselectedItemColor: const Color(0xff9E9E9E),
        currentIndex: 3,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (context, anim, sep) => const Home(),
                transitionsBuilder: (context, anim, sep, child) => FadeTransition(opacity: anim, child: child),
              ),
            );
          }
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

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Material(
        color: const Color(0xffF8F7F7),
        borderRadius: BorderRadius.circular(16.0),
        clipBehavior: Clip.antiAlias, // Зажимает анимацию нажатия в рамки скругления
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 2.0),
          leading: Icon(icon, color: const Color(0xFF2B2B2B), size: 24),
          title: Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
          ),
          trailing: const Icon(Icons.chevron_right, color: Colors.black87, size: 22),
          onTap: onTap,
        ),
      ),
    );
  }
}