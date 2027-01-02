import 'package:flutter/material.dart';
import '../models/fest_pass.dart';

class CartProvider extends ChangeNotifier {
  // Cart items
  final List<FestPass> _items = [];

  // Items getter
  List<FestPass> get items => _items;

  // Add pass to cart
  void add(FestPass pass) {
    _items.add(pass);

    notifyListeners();
  }
}
