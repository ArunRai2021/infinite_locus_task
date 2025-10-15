import 'package:flutter/material.dart';
import 'package:infinite_locus_task/models/product_model.dart';

class CartViewModel extends ChangeNotifier {
  final Map<ProductModel, int> _cartItems = {};

  Map<ProductModel, int> get cartItems => _cartItems;

  void addToCart(ProductModel product) {
    if (_cartItems.containsKey(product)) {
      _cartItems[product] = _cartItems[product]! + 1;
    } else {
      _cartItems[product] = 1;
    }
    notifyListeners();
  }

  void removeFromCart(ProductModel product) {
    if (!_cartItems.containsKey(product)) return;
    if (_cartItems[product]! > 1) {
      _cartItems[product] = _cartItems[product]! - 1;
    } else {
      _cartItems.remove(product);
    }
    notifyListeners();
  }

  int getQuantity(ProductModel product) {
    return _cartItems[product] ?? 0;
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}
