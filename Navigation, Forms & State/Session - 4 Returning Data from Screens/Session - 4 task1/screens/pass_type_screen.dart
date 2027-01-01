import 'package:flutter/material.dart';
import '../models/pass_choice.dart';

class PassTypeScreen extends StatelessWidget {
  const PassTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<PassChoice> passes = const [
      PassChoice(name: 'General', price: 100),
      PassChoice(name: 'Workshop', price: 300),
      PassChoice(name: 'All-Access', price: 500),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Pass Type'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            for (final pass in passes)
              Card(
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 16),
                child: ListTile(
                  title: Text(
                    pass.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text('Price: ₹${pass.price}'),
                  trailing: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context, pass);
                    },
                    child: const Text('Select'),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}