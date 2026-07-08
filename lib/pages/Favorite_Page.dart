import 'package:commerce/favoriteStorage.dart';
import 'package:commerce/ui/ProductCard.dart';
import 'package:flutter/material.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 80,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                shape: BoxShape.circle,
              ),
              child: IconButton(
                onPressed: () => Navigator.pop(context), // Убрал лишние фигурные скобки {}
                icon: const Icon(Icons.arrow_back),
              ),
            ),
             Text(
              'Favorites',
              style: const
            TextStyle(
              fontWeight: FontWeight.bold
            ),
            ),
            const SizedBox(width: 48), // Сделал симметричную заглушку вместо SizedBox()
          ],
        ),
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: globalFavorites.isEmpty
          ? const Center(
              child: Text(
                'No favorites is yet',
                style: TextStyle(color: Colors.grey, fontSize: 18),
              ),
            )
          : // Внутри Favorite_Page.dart вместо ListView.builder вставляем это:
GridView.builder(
  padding: const EdgeInsets.all(16),
  // Настройки сетки: 2 столбца, отступы по 16 пикселей между карточками
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,          // Ровно 2 столбца
    crossAxisSpacing: 16,       // Отступ между столбцами по горизонтали
    mainAxisSpacing: 16,        // Отступ между карточками по вертикали
    childAspectRatio: 1,     // Пропорции карточки (ширина / высота). Поиграй с этим числом, если карточка сожмется!
  ),
  itemCount: globalFavorites.length,
  itemBuilder: (context, index) {
    final item = globalFavorites[index];

    if (item == null) {
      return const SizedBox.shrink();
    }

    final String cardImageUrl = (item.image_url != null && item.image_url.isNotEmpty)
        ? item.image_url
        : 'images/default_product.png';

    return ProductCard(
      imageUrl: cardImageUrl,
      items: item,
    );
  },
)
    );
  }
}