import 'package:commerce/widgets/home/featured.dart';
import 'package:commerce/widgets/home/mostPopular.dart';
import 'package:flutter/material.dart';
import '../../services/api.dart';
import '../../services/MarkerItems.dart'; // Убедись, что внутри класс называется MarkerItems

class HomeCards extends StatefulWidget {
  const HomeCards({super.key});

  @override
  State<HomeCards> createState() => _HomeCardsState();
}

class _HomeCardsState extends State<HomeCards> {
  final ApiService apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Markeritems>>(
      future: apiService.fetchProducts(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: Color.fromARGB(255, 132, 132, 132)),
          );
        }

        if (snapshot.hasError) {
          return Center(child: Text('Ошибка сервера: ${snapshot.error}'));
        }
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('Товары не найдены'));
        }

        final allProducts = snapshot.data!;

        // Разделяем логику данных здесь, а отображение отдаем виджетам
        final featuredProducts = allProducts.take(6).toList();
        final mostPopularProducts = allProducts.skip(6).take(6).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Первый блок: Избранные товары
            FeaturedProducts(products: featuredProducts),
            
            const SizedBox(height: 20), // Отступ между блоками
            
            // Второй блок: Популярные товары
            MostPopularProducts(products: mostPopularProducts),
          ],
        );
      },
    );
  }
}

// --- ВИДЖЕТ ДЛЯ FEATURED PRODUCTS ---
