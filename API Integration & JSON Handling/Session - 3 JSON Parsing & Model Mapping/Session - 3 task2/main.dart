import 'package:flutter/material.dart';

import 'product.dart';
import 'product_api.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Catalogue App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Fetch products and print details
  Future<void> loadProducts() async {
    try {
      List<Product> products = await fetchProducts();

      print('========== PRODUCT LIST ==========');

      print('Total Products: ${products.length}');

      if (products.isNotEmpty) {
        Product firstProduct = products.first;
        Product lastProduct = products.last;

        print('\nFIRST PRODUCT');
        print('Title: ${firstProduct.title}');
        print('Price: ${firstProduct.price}');

        print('\nLAST PRODUCT');
        print('Title: ${lastProduct.title}');
        print('Price: ${lastProduct.price}');
      }

      print('==================================');
    } catch (e) {
      print('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalogue App'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(
              onPressed: loadProducts,
              child: const Text('Fetch 20 Products'),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {
                fetchProductsPage(
                  limit: 5,
                  skip: 0,
                );
              },
              child: const Text('Page 1'),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {
                fetchProductsPage(
                  limit: 5,
                  skip: 10,
                );
              },
              child: const Text('Page 3'),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {
                fetchAndPrintProducts();
              },
              child: const Text('Load products'),
            ),
          ],
        ),
      ),
    );
  }
}
