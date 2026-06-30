import 'package:flutter/material.dart';
class ProductCard extends StatelessWidget {
  const ProductCard({super.key,required this.imageUrl});
  final String imageUrl;

  @override
  Widget build(BuildContext context) {

    return SizedBox(
      width: 126,
      height: 142,
      
        child: Column(
          children: [
ClipRRect(
  borderRadius: const BorderRadius.only(
    topLeft: Radius.circular(28),
    topRight: Radius.circular(28),
  ),
  child: Image.asset(
    imageUrl,
    height: 99,
    fit: BoxFit.cover,
    width: double.infinity, 
  ),
  
)
            

          ],
        ),
    );
  }
}