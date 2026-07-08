import 'package:commerce/services/MarkerItems.dart';
import 'package:commerce/ui/ProductCard.dart';
import 'package:flutter/material.dart';
class FeaturedProducts extends StatelessWidget {
  final List<Markeritems> products;

  const FeaturedProducts({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Featured',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              GestureDetector(
                onTap: () {},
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
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 152, 
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            itemBuilder: (context, index) {
              final item = products[index];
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

// --- ВИДЖЕТ ДЛЯ MOST POPULAR PRODUCTS ---
