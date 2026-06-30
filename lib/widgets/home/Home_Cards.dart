import 'package:flutter/material.dart';
import '../../services/api.dart'; // Твой импорт сервиса

class HomeCards extends StatefulWidget {
  const HomeCards({super.key});

  @override
  State<HomeCards> createState() => _HomeCardsState();
}

class _HomeCardsState extends State<HomeCards> {
  // Создаем экземпляр твоего апи-сервиса
  final ApiService _apiService = ApiService(); 
  late Future<List<dynamic>> _productsFuture;

  @override
  void initState() {
    super.initState();
    // Инициализируем запрос при старте виджета
    _productsFuture = _apiService.fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: _productsFuture,
      builder: (context, snapshot) {
        // 1. Пока данные грузятся — показываем крутилку
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: CircularProgressIndicator(),
            ),
          );
        }

        // 2. Если прилетела ошибка (например, урл недоступен)
        if (snapshot.hasError) {
          return Center(
            child: Text(
              'Ошибка: ${snapshot.error}',
              style: const TextStyle(color: Colors.red),
            ),
          );
        }

        // 3. Если данные пришли пустыми
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(
            child: Text('Нет доступных товаров'),
          );
        }

        // Данные успешно получены!
        final products = snapshot.data!;

        // 4. Отрендеренный список
        return ListView.builder(
          // ==== КРИТИЧЕСКИ ВАЖНЫЕ СТРОКИ ДЛЯ COLUMN ====
          shrinkWrap: true, // Заставляет ListView занять высоту только своих элементов, а не бесконечность
          physics: const NeverScrollableScrollPhysics(), // Отключает внутренний скролл списка, так как скроллиться будет весь экран Home
          // =============================================
          itemCount: products.length,
          itemBuilder: (BuildContext context, int index) {
            final product = products[index];
            
            // Временная разметка карточки, пока не сделаешь красивый дизайн
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                leading: product['avatar'] != null 
                    ? Image.network(product['avatar'], width: 50, errorBuilder: (context, error, stackTrace) => const Icon(Icons.image))
                    : const Icon(Icons.shopping_bag),
                title: Text(product['name'] ?? 'Без названия'),
                subtitle: Text('${product['price'] ?? '0'} \$'),
              ),
            );
          },
        );
      },
    );
  }
}