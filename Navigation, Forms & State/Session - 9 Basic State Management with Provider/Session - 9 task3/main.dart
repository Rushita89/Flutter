<p>Add a CartScreen to 'fest_cart', opened by a 'View Cart' button on CatalogueScreen. Use `Consumer<CartProvider>` to show each pass 
as a Row with name, price and a 'Remove' button, plus 'Total: ₹X' and 'Cart is empty' when nothing is added. Add `remove` and a `total` 
getter to CartProvider. Hint: `for (final p in cart.items) Row(...)` works inside `children`. Constraint: Do not pass the cart through a 
constructor or arguments.</p>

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
