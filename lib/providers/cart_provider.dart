import 'package:flutter/material.dart';
import 'package:newapp/models/product.dart';

class CartProvider extends ChangeNotifier {
  final List<Product> _cartItem = [];

  List<Product> get cartItems => _cartItem;

  void addToCart(Product product) {
    if (!_cartItem.contains(product)) {
      product.isCart = true;
      product.quantity = 1;
      _cartItem.add(product);
    } else {
      product.quantity++;
    }
    notifyListeners();
  }

  void removeFromCart(Product product) {
    product.quantity--;
    if (product.quantity <= 0) {
      product.quantity = 0;
      product.isCart = false;
      _cartItem.remove(product);
    }
    notifyListeners();
  }

  double get totalPrice {
    return _cartItem.fold(0, (sum, item) => sum + (item.price * item.quantity));
  }

  int get totalQuantity =>
      _cartItem.fold(0, (sum, item) => sum + item.quantity);
}
