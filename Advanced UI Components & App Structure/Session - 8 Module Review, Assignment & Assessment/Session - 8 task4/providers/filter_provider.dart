import 'package:flutter/material.dart';

class FilterProvider extends ChangeNotifier {
  bool _vegOnly = false;

  bool get vegOnly => _vegOnly;

  void setVegOnly(bool value) {
    _vegOnly = value;
    notifyListeners();
  }
}
