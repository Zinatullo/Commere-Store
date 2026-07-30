final Map<dynamic, int> globalCart = {};

int getProductQuantity(dynamic item) {
  return globalCart[item] ?? 0;
}
List getCartItems() {
  return globalCart.keys.cast().toList();
}

// Добавить товар (или увеличить количество на 1)
void addToCart(dynamic item) {
  if (globalCart.containsKey(item)) {
    globalCart[item] = globalCart[item]! + 1;
  } else {
    globalCart[item] = 1;
  }
}

void removeFromCart(dynamic item) {
  if (globalCart.containsKey(item)) {
    if (globalCart[item] == 1) {
      globalCart.remove(item); // Если был 1 элемент, полностью убираем из корзины
    } else {
      globalCart[item] = globalCart[item]! - 1;
    }
  }
}