import 'package:flutter/material.dart';
import '../models/app_user.dart';

class AuthProvider extends ChangeNotifier {
  // Users stored in memory
  final List<AppUser> _users = [
    AppUser(
      name: 'Rushita',
      email: 'rushita@gmail.com',
      password: '123456',
    ),
  ];

  AppUser? currentUser;

  bool get isLoggedIn => currentUser != null;

  // Login
  bool login(String email, String password) {
    try {
      final user = _users.firstWhere(
            (user) =>
        user.email.toLowerCase() == email.trim().toLowerCase() &&
            user.password == password,
      );

      currentUser = user;
      notifyListeners();

      return true;
    } catch (e) {
      return false;
    }
  }

  // Register
  String? register(String name, String email, String password) {
    final trimmedEmail = email.trim().toLowerCase();

    // Check whether email already exists
    final emailExists = _users.any(
          (user) => user.email.toLowerCase() == trimmedEmail,
    );

    if (emailExists) {
      return 'Email already exists';
    }

    // Add new user
    final newUser = AppUser(
      name: name.trim(),
      email: trimmedEmail,
      password: password,
    );

    _users.add(newUser);

    // Automatically log in the new user
    currentUser = newUser;

    notifyListeners();

    return null;
  }

  // Logout
  void logout() {
    currentUser = null;
    notifyListeners();
  }
}