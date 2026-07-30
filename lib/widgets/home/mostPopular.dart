import 'package:commerce/pages/Product_Page.dart'; // Проверь этот импорт, если ProductPage лежит тут
import 'package:commerce/services/MarkerItems.dart';
import 'package:commerce/ui/ProductCard.dart';
import 'package:flutter/material.dart';

class MostPopularProducts extends StatefulWidget {
  final List<Markeritems> products;

  const MostPopularProducts({super.key, required this.products});

  @override
  State<MostPopularProducts> createState() => _MostPopularProductsState();
}

class _MostPopularProductsState extends State<MostPopularProducts> {
  @override
  Widget build(BuildContext context) {
    if (widget.products.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Most Popular',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            GestureDetector(
              onTap: () async {
                // Ждем, пока пользователь вернется со страницы всех продуктов
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProductPage()),
                );
                // Теперь setState сработает без ошибок и обновит экран при возврате!
                setState(() {});
              },
              child: const Text(
                'See All',
                style: TextStyle(
                  color: Color(0xff6055D8),
                  fontWeight: FontWeight.w400,
                  fontSize: 18,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 152, 
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: widget.products.length, // Добавили widget.
            itemBuilder: (context, index) {
              final item = widget.products[index]; // Добавили widget.
              return Padding(
                padding: const EdgeInsets.only(right: 16),
                child: ProductCard(imageUrl: item.image_url, items: item),
              );
            },
          ),
        ),
      ],
    );
  }
}