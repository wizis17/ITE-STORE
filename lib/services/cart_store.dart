import 'package:flutter/foundation.dart';

import '../models/product.dart';

class CartStore {
  static final ValueNotifier<List<CartItem>> items =
      ValueNotifier<List<CartItem>>([]);

  static void add(Product product) {
    final current = List<CartItem>.from(items.value);
    final index = current.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      final existing = current[index];
      current[index] = existing.copyWith(quantity: existing.quantity + 1);
    } else {
      current.add(CartItem(product: product, quantity: 1));
    }
    items.value = current;
  }

  static void increment(int productId) {
    final current = List<CartItem>.from(items.value);
    final index = current.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      final existing = current[index];
      current[index] = existing.copyWith(quantity: existing.quantity + 1);
      items.value = current;
    }
  }

  static void decrement(int productId) {
    final current = List<CartItem>.from(items.value);
    final index = current.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      final existing = current[index];
      final nextQuantity = existing.quantity - 1;
      if (nextQuantity <= 0) {
        current.removeAt(index);
      } else {
        current[index] = existing.copyWith(quantity: nextQuantity);
      }
      items.value = current;
    }
  }

  static void remove(int productId) {
    final current = List<CartItem>.from(items.value);
    current.removeWhere((item) => item.product.id == productId);
    items.value = current;
  }

  static void clear() {
    items.value = [];
  }
}

class CartItem {
  CartItem({
    required this.product,
    required this.quantity,
  });

  final Product product;
  final int quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(
      product: product,
      quantity: quantity ?? this.quantity,
    );
  }
}
