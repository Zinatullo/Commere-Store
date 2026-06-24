import 'dart:async'; // Этот импорт нужен, чтобы работал Timer
import 'package:flutter/material.dart';

// 1. Сам виджет. Наружная оболочка.
class BannerSlider extends StatefulWidget {
  const BannerSlider({super.key});

  @override
  State<BannerSlider> createState() => _BannerSliderState();
}

// 2. А вот тут живут наши "мозги" и стейт
class _BannerSliderState extends State<BannerSlider> {
  
  // НАШИ ПЕРЕМЕННЫЕ (СОСТОЯНИЕ):
  
  // Нам нужен пульт управления для свайпов. Во Flutter это PageController.
  late final PageController _pageController;
  
  // Нам нужно хранить номер текущей страницы (0, 1, 2...)
  int _currentPage = 0;
  
  // Нам нужен объект Таймера, который будет тикать в фоне
  Timer? _timer;

  // МЕТОД ЖИЗНЕННОГО ЦИКЛА №1: initState
  // Он вызывается САМЫМ ПЕРВЫМ и всего один раз, когда виджет рождается.
  @override
  void initState() {
    super.initState();
    
    // Инициализируем наш пульт управления с первой страницы (индекс 0)
    _pageController = PageController(initialPage: 0);
    
    // Запускаем таймер, который будет срабатывать КАЖДЫЕ 5 секунд
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      
      // Логика переключения индекса:
      if (_currentPage < 2) { 
        // Если страниц всего 3 (индексы 0, 1, 2), и мы не на последней — плюсуем
        _currentPage++;
      } else {
        // Если дошли до конца (индекс 2) — сбрасываем на начало
        _currentPage = 0;
      }

      // А теперь магия Flutter: дергаем пульт управления, чтобы он плавно перелистнул
      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 400), // Время анимации (0.4 секунды)
        curve: Curves.easeInOut, // Тип плавности анимации
      );
      
    });
  }

  // МЕТОД ЖИЗНЕННОГО ЦИКЛА №2: dispose
  // Он вызывается, когда виджет уничтожается (например, юзер ушел на другой экран).
  // Если тут не закрыть таймер, он продолжит тикать в памяти вечно, и приложение начнет лагать!
  @override
  void dispose() {
    _timer?.cancel(); // Выключаем таймер
    _pageController.dispose(); // Уничтожаем пульт управления
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Сюда мы сейчас вернемся!
    return Container();
  }
}