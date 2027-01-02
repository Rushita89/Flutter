<p>Create a Flutter project named 'fest_cart' for a fictional fest pass shop. Add the `provider` package (`flutter pub add provider`). 
Create `lib/models/fest_pass.dart` (name, price) and `lib/providers/cart_provider.dart` with `CartProvider extends ChangeNotifier`, an 
`items` getter and an `add` method that calls `notifyListeners()`. Wrap the app in `ChangeNotifierProvider` and show 'Passes in cart: 0' 
on HomeScreen using `context.watch<CartProvider>()`.</p>

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/cart_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fest Cart',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: const HomeScreen(),
    );
  }
}
