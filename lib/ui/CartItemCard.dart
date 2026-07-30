import 'package:flutter/material.dart';
import 'package:commerce/services/MarkerItems.dart';
import '../cartStorage.dart'; // Твой файл с addToCart, removeFromCart и getProductQuantity

class CartItemCard extends StatefulWidget {
  final Markeritems item;
  final VoidCallback onChanged; // 1. ПРАВИЛЬНО ОБЪЯВЛЯЕМ КОЛБЭК

  const CartItemCard({
    super.key, 
    required this.item, 
    required this.onChanged, // Передаем нормальный onChanged
  });

  @override
  State<CartItemCard> createState() => _CartItemCardState();
}

class _CartItemCardState extends State<CartItemCard> {
  @override
  Widget build(BuildContext context) {
    int quantity = getProductQuantity(widget.item);

    if (quantity == 0) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xffF8F7F7),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. КАРТИНКА ТОВАРА
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'images/${widget.item.image_url}',
              width: 126,
              height: 99,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 85,
                  height: 85,
                  color: Colors.grey[200],
                  child: const Icon(Icons.broken_image, color: Colors.grey),
                );
              },
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(
                  widget.item.title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                const SizedBox(height: 8),
                Text(
                  "\$${widget.item.price}",
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6055D8),
                  ),
                ),
              ],
            ),
          ),

          // ПРАВАЯ ЧАСТЬ: ИКОНКА УДАЛЕНИЯ И СЧЕТЧИК СНИЗУ
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Кнопка удаления (Иконка корзины)
              GestureDetector(
                onTap: () {
                  setState(() {
                    while (getProductQuantity(widget.item) > 0) {
                      removeFromCart(widget.item);
                    }
                  });
                  widget.onChanged(); // 2. ПИНАЕМ СТРАНИЦУ КОРЗИНЫ ДЛЯ ОБНОВЛЕНИЯ ЧЕКА
                },
                child: const Icon(
                  Icons.delete_outline_rounded,
                  color: Color(0xFFF65A5A),
                  size: 22,
                ),
              ),
              const SizedBox(height: 24),

              // Блок счетчика (Минус, Цифра, Плюс)
              Row(
                children: [
                  // Кнопка Минус
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        removeFromCart(widget.item);
                      });
                      widget.onChanged(); // 3. ПИНАЕМ СТРАНИЦУ КОРЗИНЫ ДЛЯ ОБНОВЛЕНИЯ ЧЕКА
                    },
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: const BoxDecoration(
                        color: Color(0xFF6055D8),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.remove, color: Colors.white, size: 14),
                    ),
                  ),
                  
                  // Количество товара
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      quantity < 10 ? '0$quantity' : '$quantity',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  // Кнопка Плюс
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        addToCart(widget.item);
                      });
                      widget.onChanged(); // 4. ПИНАЕМ СТРАНИЦУ КОРЗИНЫ ДЛЯ ОБНОВЛЕНИЯ ЧЕКА
                    },
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: const BoxDecoration(
                        color: Color(0xFF6055D8),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.add, color: Colors.white, size: 14),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}