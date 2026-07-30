import 'package:commerce/cartStorage.dart';
import 'package:flutter/material.dart';

class Ordersummarycard extends StatelessWidget {
  // Добавляем колбэк, чтобы виджет мог сообщать родителю об изменениях, если нужно, 
  // но главное — мы убираем отсюда внутренний стейт.
  const Ordersummarycard({super.key});

  @override
  Widget build(BuildContext context) {
    int totalItems = 0;
    double subTotal = 0.0;
    double discount = 0.0;
    double delivery = 0.0;
    double total = 0.0;

    // Считаем всё заново при каждом вызове build
    // ignore: avoid_function_literals_in_foreach_calls
    globalCart.entries.forEach((entry) {
      final product = entry.key;
      final count = entry.value;

      totalItems += count;
      subTotal += (product.price * count);
    });

    delivery = subTotal / 20;
    discount = subTotal / 10;
    total = (subTotal + delivery - discount);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xffF8F7F7),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Order summary',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Items', style: TextStyle(fontSize: 15, color: Colors.grey)),
              Text('$totalItems', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('SubTotal', style: TextStyle(fontSize: 15, color: Colors.grey)),
              Text('\$${subTotal.toStringAsFixed(2)}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Discount', style: TextStyle(fontSize: 15, color: Colors.grey)),
              Text('\$${discount.toStringAsFixed(2)}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Delivery', style: TextStyle(fontSize: 15, color: Colors.grey)),
              Text('\$${delivery.toStringAsFixed(2)}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(color: Color(0xffE0E0E0), thickness: 1, height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black)),
              Text('\$${total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black)),
            ],
          ),
        ],
      ),
    );
  }
}