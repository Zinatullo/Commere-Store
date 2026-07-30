import 'package:commerce/services/MarkerItems.dart';

List<dynamic> globalFavorites = [];

bool isLiked(dynamic item) {
  if (item == null) return false;
  
  return globalFavorites.any((element) {
    // ЗАЩИТА: если в список случайно попало число или строка, пропускаем его
    if (element is! Markeritems) return false; 
    
    // Сравниваем картинку товара в избранном с текущим товаром
    return element.image_url == item.image_url;
  });
}

bool toggleLike(dynamic item) {
  if (item == null) return false;

  // Ищем индекс товара, проверяя только объекты Markeritems
  final index = globalFavorites.indexWhere((element) {
    if (element is! Markeritems) return false;
    return element.image_url == item.image_url;
  });

  if (index != -1) {
    globalFavorites.removeAt(index); // Если нашли — удаляем
    return false;
  } else {
    globalFavorites.add(item); // Если не нашли — добавляем товар целиком
    return true;
  }
}