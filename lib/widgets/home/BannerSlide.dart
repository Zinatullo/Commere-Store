import 'dart:async'; // Этот импорт нужен, чтобы работал Timer
import 'dart:ui';
import 'package:flutter/material.dart';

// 1. Сам виджет. Наружная оболочка.
class BannerSlider extends StatefulWidget {
  const BannerSlider({super.key});

  @override
  State<BannerSlider> createState() => _BannerSliderState();
}

// 2. А вот тут живут наши "мозги" и стейт
class _BannerSliderState extends State<BannerSlider> {
  late final PageController _pageController;
  int _currentPage = 0;
  Timer? _timer;

@override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);

    // Ждем, пока выполнится первый layout, и только потом запускаем таймер
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
        // Проверяем, примонтирован ли виджет и есть ли у контроллера клиенты
        if (!mounted || !_pageController.hasClients) return;

        int nextPage = _pageController.page!.round() + 1;

        if (nextPage >= 4) {
          nextPage = 0;
        }

        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<BannerItem> myBanners = [
      BannerItem(
        title: 'Get Winter Discount\n20% Off\nFor Childern',
        backgroundColor: const Color(0xff6350E9), // Фиолетовый из Figma
        imageUrl: 'images/black_girl.png',
      ),
      BannerItem(
        title: 'New Kids Collection\nUp to 30% Off',
        backgroundColor: const Color(0xff0EA5E9), // Голубой
        imageUrl: 'images/black_girl.png',
      ),
      BannerItem(
        title: 'Warm Outfits\nSpecial Offers Now',
        backgroundColor: const Color(0xffF97316), // Оранжевый
        imageUrl: 'images/black_girl.png',
      ),
      BannerItem(
        title: 'Winter Sale\nBest Prices Only',
        backgroundColor: const Color(0xff10B981), // Зеленый
        imageUrl: 'images/black_girl.png',
      ),
    ];

    return Column(
      children: [
        // 1. Наш слайдер
        SizedBox(
          height: 200,
          child: PageView.builder(
            controller: _pageController,
            itemCount: myBanners.length,
            onPageChanged: (int index) {
              setState(() {
                _currentPage = index; // Синхронизируем индекс для точек
              });
            },

            itemBuilder: (context, index) {
              final item = myBanners[index];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 6),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: item.backgroundColor,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    // 1. Текст слева
                    Expanded(
                      child: Text(
                        item.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    // 2. Картинка справа (теперь она внутри Row)
                    Expanded(
                      child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(24),
                          bottomRight: Radius.circular(24),
                        ),
                        child: Image.asset(
                          item.imageUrl,
                          height: double.infinity,
                        ),
                      ),
                    ),
                  ],
                ), // Конец Row
              );
            },
          ),
        ),

        const SizedBox(height: 16),

        // 2. Умные анимированные точки вместо 4-х ручных контейнеров
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(4, (index) {
            final bool isActive = _currentPage == index;

            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              // Если точка активна — она превращается в красивую длинную полоску
              width: isActive ? 20 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: isActive ? const Color(0xff6350E9) : Colors.grey[300],
                borderRadius: BorderRadius.circular(
                  4,
                ), // Округление для полоски
              ),
            );
          }),
        ),
        const SizedBox(height: 14),
      ],
    );
  }
}

class BannerItem {
  final String title;
  final Color backgroundColor;
  final String imageUrl; // Сюда будет прилетать ссылка из интернета

  BannerItem({
    required this.title,
    required this.backgroundColor,
    required this.imageUrl, // Делаем её обязательной
  });
}
