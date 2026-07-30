import 'dart:io';
import 'package:commerce/services/user_service.dart';

import 'package:flutter/material.dart';

/// Виджет блока "Account"
class SettingsAccountTile extends StatelessWidget {
  final VoidCallback? onTap;

  const SettingsAccountTile({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<UserModel?>(
      valueListenable: UserService.currentUser,
      builder: (context, user, child) {
        final userName = (user?.name.isNotEmpty ?? false) ? user!.name : 'Mark Adam';
        final userEmail = (user?.email.isNotEmpty ?? false) ? user!.email : 'Sunny_Koelpin45@hotmail.com';
        final imagePath = user?.imagePath;
        final hasLocalImage = imagePath != null && imagePath.isNotEmpty && File(imagePath).existsSync();

        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF8F7F7),
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: ListTile(
            onTap: onTap,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
            leading: CircleAvatar(
              radius: 24,
              backgroundColor: Colors.grey.shade300,
              backgroundImage: hasLocalImage ? FileImage(File(imagePath)) : null,
              child: !hasLocalImage
                  ? const Icon(
                      Icons.person,
                      size: 28,
                      color: Color(0xFF9E9E9E),
                    )
                  : null,
            ),
            title: Text(
              userName,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            subtitle: Text(
              userEmail,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade500,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: const Icon(
              Icons.chevron_right,
              color: Colors.black,
              size: 22,
            ),
          ),
        );
      },
    );
  }
}

/// Виджет одного пункта настроек
class SettingsTileItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? trailingText;
  final VoidCallback onTap;

  const SettingsTileItem({
    super.key,
    required this.icon,
    required this.title,
    this.trailingText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F7F7),
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 2.0),
        leading: Icon(
          icon,
          color: Colors.black,
          size: 24,
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (trailingText != null) ...[
              Text(
                trailingText!,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 6),
            ],
            const Icon(
              Icons.chevron_right,
              color: Colors.black,
              size: 22,
            ),
          ],
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
        ),
      ),
    );
  }
}