import 'dart:io';
import 'package:commerce/pages/Favorite_Page.dart';
import 'package:commerce/services/user_service.dart';
import 'package:flutter/material.dart';

class ProfileAppBar extends StatelessWidget {
  const ProfileAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ValueListenableBuilder<UserModel?>(
        valueListenable: UserService.currentUser,
        builder: (context, user, child) {
          final userName = (user?.name.isNotEmpty ?? false) ? user!.name : 'John William!';
          final imagePath = user?.imagePath;
          final hasLocalImage = imagePath != null && imagePath.isNotEmpty && File(imagePath).existsSync();

          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            color: Colors.white,
            child: Row(
              children: [
                // Аватарка или иконка по умолчанию
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F7F7),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: hasLocalImage
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(22),
                          child: Image.file(
                            File(imagePath),
                            width: 44,
                            height: 44,
                            fit: BoxFit.cover,
                          ),
                        )
                      : const Icon(
                          Icons.person,
                          color: Color(0xFF9E9E9E),
                          size: 26,
                        ),
                ),
                const SizedBox(width: 12),

                // Текстовый блок
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Hello!',
                        style: TextStyle(color: Colors.grey, fontSize: 15.5),
                      ),
                      Text(
                        userName,
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 19.5,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                // Избранное
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: Icon(
                      Icons.favorite_border,
                      color: Colors.grey[700],
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const FavoritePage(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}