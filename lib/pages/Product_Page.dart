import 'package:commerce/pages/CartPage.dart';
import 'package:commerce/pages/home.dart'; // Твой главный экран
import 'package:commerce/services/MarkerItems.dart';
import 'package:commerce/services/api.dart';
import 'package:commerce/ui/ProductCard.dart';
import 'package:flutter/material.dart';
import './Settings_Page.dart';
class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final ApiService apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text(
          'Products',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        automaticallyImplyLeading: false,
        centerTitle: true,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 2,
      ),
      body: FutureBuilder<List<Markeritems>>(
        future: apiService.fetchProducts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Color.fromARGB(255, 132, 132, 132)),
            );
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Product not found'));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No products available'));
          }
          final productList = snapshot.data!;
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1,
            ),
            itemCount: productList.length,
            itemBuilder: (context, index) {
              final items = productList[index];
              return ProductCard(imageUrl: items.image_url, items: items);
            },
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xffF8F7F7),
        selectedItemColor: const Color(0xff6055D8),
        unselectedItemColor: const Color(0xff9E9E9E),
        
        // ВАЖНО: Мы на странице Продуктов, поэтому жестко ставим индекс 1
        currentIndex: 1, 
        
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (context, anim, sep) => const Home(),
                transitionsBuilder: (context, anim, sep, child) => FadeTransition(opacity: anim, child: child),
              ),
            );
          }
          if (index == 2) {
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (context, anim, sep) => const Cart_Page(),
                transitionsBuilder: (context, anim, sep, child) => FadeTransition(opacity: anim, child: child),
              ),
            );
          }
                                        if (index == 3) {
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (context, anim, sep) => const SettingsPage(),
                transitionsBuilder: (context, anim, sep, child) => FadeTransition(opacity: anim, child: child),
              ),
            );
          }
        },
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
        ],
      ),
    );
  }
}