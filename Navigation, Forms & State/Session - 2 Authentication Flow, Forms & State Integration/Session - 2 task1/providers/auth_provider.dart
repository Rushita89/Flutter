import 'package:flutter/material.dart';
import '../models/app_user.dart';

class AuthProvider extends ChangeNotifier {
  // Seeded fictional user
  final AppUser _seededUser = AppUser(
    name: 'Rushita',
    email: 'rushita@gmail.com',
    password: '123456',
  );

  AppUser? currentUser;

  bool get isLoggedIn => currentUser != null;

  // Login function
  bool login(String email, String password) {
    if (email == _seededUser.email &&
        password == _seededUser.password) {
      currentUser = _seededUser;
      notifyListeners();
      return true;
    }

    return false;
  }

  // Logout function
  void logout() {
    currentUser = null;
    notifyListeners();
  }
}