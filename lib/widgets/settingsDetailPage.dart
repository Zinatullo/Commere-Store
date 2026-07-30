import 'package:commerce/pages/profile_sub_pages.dart';
import 'package:commerce/widgets/settings_widget.dart';
import 'package:flutter/material.dart';

class SettingsDetailPage extends StatefulWidget {
  const SettingsDetailPage({super.key});

  @override
  State<SettingsDetailPage> createState() => _SettingsDetailPageState();
}

class _SettingsDetailPageState extends State<SettingsDetailPage> {
  // Состояния для простой логики
  bool _isNotificationEnabled = true;
  String _selectedLanguage = 'English';

  void _showInfoDialog(String title, String content) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        content: Text(content),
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
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFFF8F7F7),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_back,
                color: Colors.black,
                size: 20,
              ),
            ),
          ),
        ),
        title: const Text(
          'Settings',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Раздел Account
            const Text(
              'Account',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 12),

            SettingsAccountTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const EditProfilePage(),
                  ),
                );
              },
            ),

            const SizedBox(height: 16),
            Divider(color: Colors.grey.shade200, height: 1),
            const SizedBox(height: 20),

            // Раздел Setting
            const Text(
              'Setting',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 12),

            // 1. Notification (Заменили Container на Material)
            Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Material(
                color: const Color(0xFFF8F7F7),
                borderRadius: BorderRadius.circular(16.0),
                clipBehavior: Clip.antiAlias, // Чтобы красивый отклик не вылезал за углы
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 2.0),
                  leading: const Icon(Icons.notifications_sharp, color: Colors.black, size: 24),
                  title: const Text(
                    'Notification',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black),
                  ),
                  trailing: Switch(
                    value: _isNotificationEnabled,
                    activeThumbColor: const Color(0xFF6055D8),
                    onChanged: (bool value) {
                      setState(() {
                        _isNotificationEnabled = value;
                      });
                    },
                  ),
                ),
              ),
            ),

            // 2. Language (Переключение по нажатию)
            SettingsTileItem(
              icon: Icons.language,
              title: 'Language',
              trailingText: _selectedLanguage,
              onTap: () {
                setState(() {
                  _selectedLanguage = _selectedLanguage == 'English' ? 'Russian' : 'English';
                });
              },
            ),

            // 3. Privacy
            SettingsTileItem(
              icon: Icons.info,
              title: 'Privacy',
              onTap: () {
                _showInfoDialog('Privacy Policy', 'Ваши данные надежно защищены!');
              },
            ),

            // 4. Help Center
            SettingsTileItem(
              icon: Icons.headset_mic_rounded,
              title: 'Help Center',
              onTap: () {
                _showInfoDialog('Help Center', 'Служба поддержки: support@commerce.com');
              },
            ),

            // 5. About us
            SettingsTileItem(
              icon: Icons.info_outline_rounded,
              title: 'About us',
              onTap: () {
                _showInfoDialog('About App', 'Commerce App v1.0.0');
              },
            ),
          ],
        ),
      ),
    );
  }
}