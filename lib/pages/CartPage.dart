import 'package:commerce/cartStorage.dart';
import 'package:commerce/pages/Product_Page.dart';
import 'package:commerce/pages/home.dart';
import 'package:commerce/services/MarkerItems.dart';
import 'package:commerce/ui/CartItemCard.dart';
import 'package:commerce/ui/OrderSummaryCard.dart';
import 'package:flutter/material.dart';
import './Settings_Page.dart';
// ignore: camel_case_types
class Cart_Page extends StatefulWidget {
  const Cart_Page({super.key});

  @override
  State<Cart_Page> createState() => _Cart_PageState();
}

// ignore: camel_case_types
class _Cart_PageState extends State<Cart_Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Cart',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        automaticallyImplyLeading: false,
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: globalCart.isEmpty
          ? const Center(
              child: Text(
                'No items in cart yet',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : Column(
              children: [
                // 1. Список товаров занимает всё место сверху и скроллится
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: globalCart.length,
                    itemBuilder: (context, index) {
                      // Получаем актуальный список ключей прямо в момент перерисовки
                      final currentItems = globalCart.keys.cast<Markeritems>().toList();
                      
                      return CartItemCard(
                        item: currentItems[index],
                        onChanged: () {
                          // Теперь этот setState действительно обновит и карточки, и чек!
                          setState(() {
                          }); 
                        },
                      );
                    },
                  ),
                ),
                
                // 2. Чек без const, чтобы ловить все изменения
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Ordersummarycard(), 
                ),
                Padding(
                  padding: const EdgeInsetsGeometry.symmetric(horizontal: 16),
                  child:                 SizedBox(
                  width: double.infinity,
                  height: 48,
                  child:               ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff6055D8),
                  padding: EdgeInsets.symmetric(vertical: 8,horizontal: 32),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24)
                  )
                ),
                
                onPressed: (){
                  setState(() {
                    globalCart.clear();
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Sucsessful buyed'),
                      backgroundColor: Colors.green,
                    )
                  );
                },
                child: const Text(
                  'Buy',
                  style: TextStyle(color: Colors.white,fontSize: 16),
                )
              
              ),
                ),
                )

              ],
            ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xffF8F7F7),
        selectedItemColor: const Color(0xff6055D8),
        unselectedItemColor: const Color(0xff9E9E9E),
        currentIndex: 2, 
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
          if (index == 1) {
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (context, anim, sep) => const ProductPage(),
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