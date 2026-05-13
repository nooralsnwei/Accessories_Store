import 'package:flutter/material.dart';
import '../models/product.dart';

class ShopProvider with ChangeNotifier {

  final List<Product> _cartItems = [];

  final List<Product> _favoriteItems = [];

  List<Product> get cartItems => _cartItems;
  List<Product> get favoriteItems => _favoriteItems;

  void toggleFavorite(Product product) {
    if (_favoriteItems.contains(product)) {
      _favoriteItems.remove(product);
      product.isFavorite = false;
    } else {
      _favoriteItems.add(product);
      product.isFavorite = true;
    }
    notifyListeners();
  }

  void addToCart(Product product) {
    _cartItems.add(product);
    notifyListeners();
  }

  void removeFromCart(Product product) {
    _cartItems.remove(product);
    notifyListeners();
  }

  double get totalAmount {
    double total = 0.0;
    for (var item in _cartItems) {
      total += item.price;
    }
    return total;
  }
}