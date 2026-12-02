import 'package:flutter/material.dart';

import '../food_data.dart';
import '../constants/app_spacing.dart';

class ItemDetailScreen extends StatelessWidget {
  final FoodItem item;

  const ItemDetailScreen({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Food Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(kPagePadding),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                item.icon,
                size: 120,
                color: Colors.orange,
              ),
              const SizedBox(height: kGap),
              Text(
                item.name,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: kGap),
              Text(
                'Category: ${item.category}',
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: kGap),
              Text(
                '₹${item.price}',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
              const SizedBox(height: kGap),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.circle,
                    size: 14,
                    color: item.isVeg ? Colors.green : Colors.red,
                  ),
                  const SizedBox(width: kGap),
                  Text(
                    item.isVeg ? 'Veg' : 'Non-Veg',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
