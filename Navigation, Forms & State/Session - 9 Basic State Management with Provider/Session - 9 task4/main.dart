<p>Finish 'fest_cart' by stopping the same pass from being added twice: in CatalogueScreen, an 'Add' button becomes 'Added' and disabled 
(`onPressed: null`) when that pass is in the cart and works again after removal on CartScreen. Test: add all four, remove Workshop, 
check the total reads ₹800, add it again, then submit the folder. Hint: `contains` compares object identity, so define the four passes 
once in a top-level list.</p>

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
