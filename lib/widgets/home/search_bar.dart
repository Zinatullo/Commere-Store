import 'package:flutter/material.dart';

class CustomSearchInput extends StatelessWidget {
  const CustomSearchInput({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 52,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(30),
            ),
            child: TextField(
              style: const TextStyle(color: Colors.black, fontSize: 16),
              textAlignVertical: TextAlignVertical.center, 
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(vertical: 14), // Центрирует текст по вертикали
                hintText: 'Search here',
                hintStyle: TextStyle(color: Colors.grey[600], fontSize: 14),
                
                // Ограничиваем область иконки, чтобы она не ломала высоту
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 60,
                  minHeight: 52,
                ),
                prefixIcon: Icon(
                  Icons.search, 
                  color: Colors.grey[800], 
                  size: 28, // Оптимальный размер
                ),
                border: InputBorder.none,
              ),
            ),
          ),
        ),
      ],
    );
  }
}