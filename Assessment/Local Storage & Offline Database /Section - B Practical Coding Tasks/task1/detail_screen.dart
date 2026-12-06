import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final Map<String, dynamic> arguments;

  const DetailScreen({
    super.key,
    required this.arguments,
  });

  @override
  Widget build(BuildContext context) {
    String name = arguments['name'];
    double rating = arguments['rating'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Restaurant Details'),
        backgroundColor: Colors.orange,
      ),

      body: Center(
        child: Card(
          margin: const EdgeInsets.all(20),
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.restaurant_menu,
                  size: 70,
                  color: Colors.orange,
                ),

                const SizedBox(height: 20),

                const Text(
                  'Restaurant Name:',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  name,
                  style: const TextStyle(fontSize: 22),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Restaurant Rating:',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  '⭐ $rating',
                  style: const TextStyle(fontSize: 22),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
