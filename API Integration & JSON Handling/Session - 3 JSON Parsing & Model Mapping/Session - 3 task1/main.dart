import 'package:flutter/material.dart';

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

            // Page 1 Button
            ElevatedButton(
              onPressed: () {
                fetchProductsPage(
                  limit: 5,
                  skip: 0,
                );
              },
              child: const Text('Page 1'),
            ),

            const SizedBox(height: 20),

            // Page 3 Button
            ElevatedButton(
              onPressed: () {
                fetchProductsPage(
                  limit: 5,
                  skip: 10,
                );
              },
              child: const Text('Page 3'),
            ),

            const SizedBox(height: 20),

            // Previous Load Products Button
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
