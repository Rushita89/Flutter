import 'package:flutter/material.dart';
import '../data/food_data.dart';

class BrowseScreen extends StatelessWidget {
  const BrowseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: foodItems.length,
      itemBuilder: (context, index) {
        final food = foodItems[index];

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.orange,
              child: Icon(
                Icons.fastfood,
                color: Colors.white,
              ),
            ),
            title: Text(
              food['name'],
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              '₹${food['price']}\n${food['description']}',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            isThreeLine: true,
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.pushNamed(
                context,
                '/detail',
                arguments: food,
              );
            },
          ),
        );
      },
    );
  }
}
