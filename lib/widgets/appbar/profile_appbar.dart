import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProfileAppBar extends StatelessWidget {
  const ProfileAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        color: Colors.white,
        child: Row(
          children: [
            // Аватарка в круглой рамке
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: SvgPicture.asset(
                'images/william.svg',
                width: 44,
                height: 44,
                fit: BoxFit.cover,
                // colorFilter: null, // Можно убрать, если не перекрашиваете
              ),
            ),
            const SizedBox(width: 12),

            // Текстовый блок (работает как flex: 1)
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  // Здесь константа разрешена, так как внутри только константные Text
                  Text(
                    'Hello!',
                    style: TextStyle(color: Colors.grey, fontSize: 15.5),
                  ),
                  Text(
                    'John William!',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 19.5,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              decoration:  BoxDecoration(
                color: Colors.grey[300], // Твой серый фон
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon:  Icon(
                  Icons.favorite,
                  color: Colors.grey[600],
                ), // Изменил на белый, чтобы на сером фоне было видно!
                onPressed: () {
                  print('Нажали на избранное');
                }, // <-- onPressed находится ВНУТРИ IconButton, просто отделен запятой от icon
              ), // <-- Здесь закрылся IconButton
            ),
          ],
        ),
      ),
    );
  }
}
