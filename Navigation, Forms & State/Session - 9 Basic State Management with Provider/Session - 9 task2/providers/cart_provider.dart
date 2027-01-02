import 'package:flutter/material.dart';
import '../models/fest_pass.dart';

class CartProvider extends ChangeNotifier {
  final List<FestPass> _items = [];

  List<FestPass> get items => _items;

  void add(FestPass pass) {
    _items.add(pass);

    notifyListeners();
  }
}