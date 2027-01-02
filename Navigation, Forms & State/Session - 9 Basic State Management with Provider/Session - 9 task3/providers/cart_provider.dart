import 'package:flutter/material.dart';
import '../models/fest_pass.dart';

class CartProvider extends ChangeNotifier {
  final List<FestPass> _items = [];

  // Get cart items
  List<FestPass> get items => _items;

  // Calculate total price
  double get total {
    double amount = 0;

    for (final pass in _items) {
      amount += pass.price;
    }

    return amount;
  }

  // Add pass
  void add(FestPass pass) {
    _items.add(pass);
    notifyListeners();
  }

  // Remove pass
  void remove(FestPass pass) {
    _items.remove(pass);
    notifyListeners();
  }
}
