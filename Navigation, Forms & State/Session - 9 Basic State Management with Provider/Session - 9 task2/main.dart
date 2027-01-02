<p>Build a CatalogueScreen for 'fest_cart', opened from HomeScreen, with four passes: Day-1 Pass ₹150, Day-2 Pass ₹150, Workshop Pass 
₹300 and All-Access Pass ₹500. Each has an 'Add' ElevatedButton that calls `context.read<CartProvider>().add(pass)`. The AppBar title 
must read 'Catalogue (N)' and update live. Hint: Use `read` inside button callbacks and `watch` inside `build`. Constraint: Do not use 
`setState` anywhere in the project.</p>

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
