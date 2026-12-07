import 'package:flutter/foundation.dart';

class CartProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _cartItems = [];

  List<Map<String, dynamic>> get cartItems =>
      List.unmodifiable(_cartItems);

  int get itemCount => _cartItems.length;

  double get totalAmount {
    return _cartItems.fold<double>(
      0.0,
          (total, item) =>
      total +
          (item['price'] as num).toDouble() *
              (item['quantity'] as num).toDouble(),
    );
  }

  void addItem(Map<String, dynamic> item) {
    _cartItems.add(Map<String, dynamic>.from(item));
    notifyListeners();
  }

  void removeItem(int index) {
    _cartItems.removeAt(index);
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}