import 'package:commerce/pages/Detail_Page.dart';
import 'package:flutter/material.dart';
import 'package:commerce/services/api.dart';
import 'package:commerce/services/MarkerItems.dart';

class SearchPage extends StatefulWidget {
  final String searchQuery;

  const SearchPage({super.key, required this.searchQuery});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  late TextEditingController _controller;
  late String _currentQuery;
  late Future<List<Markeritems>> _allProductsFuture;

  @override
  void initState() {
    super.initState();
    _currentQuery = widget.searchQuery;
    _controller = TextEditingController(text: _currentQuery);
    _allProductsFuture = ApiService().fetchProducts();

    // Live-update as the user types: keeps the filtered list and the
    // clear ("x") button in sync with the current text, instead of only
    // reacting when the search is submitted.
    _controller.addListener(_onQueryChanged);
  }

  void _onQueryChanged() {
    if (_controller.text.trim() != _currentQuery) {
      setState(() {
        _currentQuery = _controller.text.trim();
      });
    } else {
      // Text changed (e.g. only whitespace) but trimmed value is the same —
      // still rebuild so the suffixIcon (clear button) reflects the field.
      setState(() {});
    }
  }

  void _onSearchSubmitted(String query) {
    setState(() {
      _currentQuery = query.trim();
    });
  }

  @override
  void dispose() {
    _controller.removeListener(_onQueryChanged);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFFF8F7F7),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_back, color: Colors.black, size: 20),
            ),
          ),
        ),
        title: const Text(
          'Search Results',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 52,
              decoration: BoxDecoration(
                color: const Color(0xFFF8F7F7),
                borderRadius: BorderRadius.circular(30),
              ),
              child: TextField(
                controller: _controller,
                textInputAction: TextInputAction.search,
                onSubmitted: _onSearchSubmitted,
                style: const TextStyle(color: Colors.black, fontSize: 16),
                textAlignVertical: TextAlignVertical.center,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  hintText: 'Search here',
                  prefixIconConstraints: const BoxConstraints(minWidth: 60, minHeight: 52),
                  prefixIcon: const Icon(Icons.search, color: Colors.black54),
                  suffixIcon: _controller.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, color: Colors.grey),
                          onPressed: () {
                            _controller.clear();
                            _onSearchSubmitted('');
                          },
                        )
                      : null,
                  border: InputBorder.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            if (_currentQuery.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0, left: 4.0),
                child: Text(
                  'Results for "$_currentQuery"',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),

            Expanded(
              child: FutureBuilder<List<Markeritems>>(
                future: _allProductsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(color: Color(0xFF6055D8)),
                    );
                  }

                  if (snapshot.hasError) {
                    return Center(
                      child: Text('Ошибка сети: ${snapshot.error}'),
                    );
                  }

                  final allProducts = snapshot.data ?? [];

                  final filteredProducts = allProducts
                      .where((item) =>
                          item.title.toLowerCase().contains(_currentQuery.toLowerCase()))
                      .toList();

                  if (filteredProducts.isEmpty) {
                    return const Center(
                      child: Text(
                        'No results found',
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                      final item = filteredProducts[index];

                      return GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailPage(item: item),
                            ),
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8F7F7),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: item.image_url.isNotEmpty
                                    ? Image.asset(
                                        'images/${item.image_url}',
                                        width: 65,
                                        height: 65,
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) {
                                          return Container(
                                            width: 65,
                                            height: 65,
                                            color: Colors.grey[300],
                                            child: const Icon(Icons.broken_image, color: Colors.grey),
                                          );
                                        },
                                      )
                                    : Container(
                                        width: 65,
                                        height: 65,
                                        color: Colors.grey[300],
                                        child: const Icon(Icons.image, color: Colors.grey),
                                      ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      '\$${item.price}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF6055D8),
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}