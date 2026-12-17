import 'package:catalogue_app/screens/product_list_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const CatalogueApp());
}

class CatalogueApp extends StatelessWidget {
  const CatalogueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Catalogue',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),

      home: const ProductListScreen(),
    );
  }
}
