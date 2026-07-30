import 'package:commerce/pages/Detail_Page.dart';
import 'package:commerce/services/MarkerItems.dart';
import 'package:flutter/material.dart';
import '../favoriteStorage.dart';
import '../cartStorage.dart'; // Подключили корзину для работы addToCart

class ProductCard extends StatelessWidget {
  final String imageUrl;
  final Markeritems items;

  const ProductCard({
    super.key, 
    required this.imageUrl, 
    required this.items
  });

  @override
  Widget build(BuildContext context) {
    bool liked = isLiked(items);

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailPage(item: items),
          ),
        );
      },
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        width: 156,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 99,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                    child: Image.asset(
                      'images/$imageUrl',
                      height: 99,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                  Positioned(
                    top: 4,
                    right: 4,
                    child: StatefulBuilder(
                      builder: (context, setState) {
                        return IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: Icon(
                            liked ? Icons.favorite : Icons.favorite_border,
                            color: Colors.white,
                            size: 26,
                          ),
                          onPressed: () {
                            toggleLike(items);
                            liked = isLiked(items);
                            setState(() {});
                          },
                        );
                      }
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: const BoxDecoration(
                color: Color(0xfff8f8f8),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Row( // Обернули в Row, чтобы поставить плюсик справа от текста
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          items.title,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          "\$${items.price.toString()}",
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF6055D8),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // ВЫДЕЛЕННАЯ КНОПКА-ПЛЮСИК ДЛЯ ДОБАВЛЕНИЯ В КОРЗИНУ
                  GestureDetector(
                    onTap: () {
                      addToCart(items); // Клик добавляет товар в globalCart
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${items.title} added in cart'),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                    child: Container(
                      width: 26,
                      height: 26,
                      decoration: const BoxDecoration(
                        color: Color(0xFF6055D8), // Фиолетовый круг под макет
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.add, 
                        color: Colors.white, 
                        size: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}