import 'package:flutter/material.dart';
import '../models/app_user.dart';

class AuthProvider extends ChangeNotifier {
  final List<AppUser> _users = [
    AppUser(
      name: 'Rushita',
      email: 'rushita@gmail.com',
      password: '123456',
    ),
  ];

  AppUser? currentUser;

  bool get isLoggedIn => currentUser != null;

  bool login(String email, String password) {
    for (final user in _users) {
      if (user.email.toLowerCase() == email.trim().toLowerCase() &&
          user.password == password) {
        currentUser = user;
        notifyListeners();
        return true;
      }
    }

    return false;
  }

  String? register(String name, String email, String password) {
    final cleanEmail = email.trim().toLowerCase();

    final exists = _users.any(
          (user) => user.email.toLowerCase() == cleanEmail,
    );

    if (exists) {
      return 'Email already exists';
    }

    final newUser = AppUser(
      name: name.trim(),
      email: cleanEmail,
      password: password,
    );

    _users.add(newUser);
    currentUser = newUser;

    notifyListeners();

    return null;
  }

  void logout() {
    currentUser = null;
    notifyListeners();
  }
}
