import 'package:flutter/material.dart';
import '../models/product.dart';

class CartLine {
  final Product product;
  int quantity;

  CartLine({required this.product, this.quantity = 1});

  double get lineTotal => product.price * quantity;
}

class CartProvider extends ChangeNotifier {
  final Map<String, CartLine> _lines = {};

  List<CartLine> get lines => _lines.values.toList();
  int get itemCount => _lines.values.fold(0, (sum, l) => sum + l.quantity);
  double get subtotal => _lines.values.fold(0.0, (sum, l) => sum + l.lineTotal);
  double get shipping => _lines.isEmpty ? 0 : 9.99;
  double get total => subtotal + shipping;

  bool isInCart(String productId) => _lines.containsKey(productId);

  void add(Product product) {
    if (_lines.containsKey(product.id)) {
      _lines[product.id]!.quantity += 1;
    } else {
      _lines[product.id] = CartLine(product: product);
    }
    notifyListeners();
  }

  void remove(String productId) {
    _lines.remove(productId);
    notifyListeners();
  }

  void incrementQuantity(String productId) {
    _lines[productId]?.quantity += 1;
    notifyListeners();
  }

  void decrementQuantity(String productId) {
    final line = _lines[productId];
    if (line == null) return;
    if (line.quantity <= 1) {
      _lines.remove(productId);
    } else {
      line.quantity -= 1;
    }
    notifyListeners();
  }

  void clear() {
    _lines.clear();
    notifyListeners();
  }
}
