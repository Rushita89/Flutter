import 'package:flutter/material.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, dynamic>> restaurants = const [
    {
      'name': 'Pizza Palace',
      'cuisine': 'Italian',
      'rating': 4.5,
    },
    {
      'name': 'Burger House',
      'cuisine': 'Fast Food',
      'rating': 4.2,
    },
    {
      'name': 'Spice Garden',
      'cuisine': 'Indian',
      'rating': 4.8,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Restaurant List'),
        backgroundColor: Colors.orange,
      ),

      body: ListView.builder(
        itemCount: restaurants.length,
        itemBuilder: (context, index) {
          final restaurant = restaurants[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: const Icon(
                Icons.restaurant,
                color: Colors.orange,
                size: 35,
              ),

              title: Text(
                restaurant['name'],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              subtitle: Text(
                restaurant['cuisine'],
              ),

              trailing: Text(
                '⭐ ${restaurant['rating']}',
              ),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      arguments: {
                        'name': restaurant['name'],
                        'rating': restaurant['rating'],
                      },
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
