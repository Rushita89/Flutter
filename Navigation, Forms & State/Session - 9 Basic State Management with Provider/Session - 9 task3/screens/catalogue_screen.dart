import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/fest_pass.dart';
import '../providers/cart_provider.dart';
import 'cart_screen.dart';

class CatalogueScreen extends StatelessWidget {
  const CatalogueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    final List<FestPass> passes = [
      FestPass(name: 'Day-1 Pass', price: 150),
      FestPass(name: 'Day-2 Pass', price: 150),
      FestPass(name: 'Workshop Pass', price: 300),
      FestPass(name: 'All-Access Pass', price: 500),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Catalogue (${cart.items.length})'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,

        actions: [
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CartScreen(),
                ),
              );
            },
            child: const Text(
              'View Cart',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: passes.length,
        itemBuilder: (context, index) {
          final pass = passes[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            child: ListTile(
              leading: const Icon(
                Icons.confirmation_number,
                color: Colors.deepPurple,
                size: 35,
              ),

              title: Text(
                pass.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),

              subtitle: Text(
                '₹${pass.price.toStringAsFixed(0)}',
                style: const TextStyle(
                  color: Colors.green,
                  fontSize: 15,
                ),
              ),

              trailing: ElevatedButton(
                onPressed: () {
                  context.read<CartProvider>().add(pass);
                },
                child: const Text('Add'),
              ),
            ),
          );
        },
      ),
    );
  }
}
