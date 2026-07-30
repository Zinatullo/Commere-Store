import 'package:flutter/material.dart';
import 'package:commerce/pages/search_page.dart'; // Укажи свой путь к SearchPage

class CustomSearchInput extends StatelessWidget {
  const CustomSearchInput({super.key});

  void _search(BuildContext context, String query) {
    final text = query.trim();
    if (text.isEmpty) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SearchPage(searchQuery: text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();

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
              controller: controller,
              style: const TextStyle(color: Colors.black, fontSize: 16),
              textAlignVertical: TextAlignVertical.center,
              textInputAction: TextInputAction.search, // Меняет кнопку Enter на "Поиск"
              onSubmitted: (value) => _search(context, value), // Срабатывает при Enter
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                hintText: 'Search here',
                hintStyle: TextStyle(color: Colors.grey[600], fontSize: 14),
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 60,
                  minHeight: 52,
                ),
                prefixIcon: IconButton(
                  icon: Icon(Icons.search, color: Colors.grey[800], size: 28),
                  onPressed: () => _search(context, controller.text),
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