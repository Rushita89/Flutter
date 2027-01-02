import 'package:flutter/material.dart';
import '../models/fest_pass.dart';

class CartProvider extends ChangeNotifier {
  final List<FestPass> _items = [];

  List<FestPass> get items => _items;

  // Calculate total
  double get total {
    double amount = 0;

    for (final pass in _items) {
      amount += pass.price;
    }

    return amount;
  }

  // Add pass
  void add(FestPass pass) {
    if (!_items.contains(pass)) {
      _items.add(pass);
      notifyListeners();
    }
  }

  // Remove pass
  void remove(FestPass pass) {
    _items.remove(pass);
    notifyListeners();
  }
}
