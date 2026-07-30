import 'package:commerce/pages/Product_Page.dart';
import 'package:commerce/services/MarkerItems.dart';
import 'package:commerce/ui/ProductCard.dart';
import 'package:flutter/material.dart';
class FeaturedProducts extends StatefulWidget {
  final List<Markeritems> products;

  const FeaturedProducts({super.key, required this.products});

  @override
  State<FeaturedProducts> createState() => _FeaturedProductsState();
}

class _FeaturedProductsState extends State<FeaturedProducts> {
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
              'Featured',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            GestureDetector(
              onTap: () async{
               await Navigator.push(
                  context,
                    MaterialPageRoute(builder: (context)=>const ProductPage())
                   );
                   setState(() {
                     
                   });
                   
                   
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
        const SizedBox(height: 12),
        SizedBox(
          height: 152, 
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: widget.products.length,
            itemBuilder: (context, index) {
              final item = widget.products[index];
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
