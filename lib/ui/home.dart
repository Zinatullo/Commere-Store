import 'package:commerce/widgets/home/BannerSlide.dart';
import 'package:flutter/material.dart';
import 'package:commerce/widgets/home/Home_Cards.dart';
import 'package:commerce/widgets/home/search_bar.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: Colors.white, 

      body: SafeArea(
        child: SingleChildScrollView( // <-- Добавили скролл, чтобы разметка не падала при DevTools
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 26), 
                
                // Сам баннер
                // Внутри Column в Home.dart:
              CustomSearchInput(),
              const SizedBox(height: 22),
              
              // Ограничиваем весь слайдер целиком по высоте
              SizedBox(
                height: 240, // 200 на сам баннер + отступы и точки
                child: BannerSlider(),
              ),
              
              const SizedBox(height: 22),

                
                
                // Твои карточки. 
                // ВАЖНО: Если внутри HomeCards лежит GridView или ListView,
                // у них внутри ДОЛЖНЫ стоять параметры: 
                // shrinkWrap: true, и physics: NeverScrollableScrollPhysics()
                HomeCards(),
                
                const SizedBox(height: 26), 
              ],
            ),
          ),
        ),
      ),
      // bottomNavigationBar: BottomNavigationBar(
      //   type: BottomNavigationBarType.fixed,
      //   backgroundColor: Colors.white,
      //   selectedItemColor: const Color(0xff6055D8),
      //   unselectedItemColor: const Color(0xff9E9E9E),
      //   onTap: (index){
      //     if (index == 1) {
      //       Navigator.push(
      //         context,
      //         PageRouteBuilder(
      //           pageBuilder:(context,animation,secondaryAnimation)=>
      //           const 
                
      //         )
      //       );
      //     }
      //   },

      // ),
    );
  }
}