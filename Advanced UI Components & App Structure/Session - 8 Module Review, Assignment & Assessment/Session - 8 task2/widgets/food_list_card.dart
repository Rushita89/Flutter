import 'package:flutter/material.dart';
import '../food_data.dart';

class FoodListCard extends StatelessWidget {
  final FoodItem item;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const FoodListCard({
    super.key,
    required this.item,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        onLongPress: onLongPress,
        child: ListTile(
          leading: Icon(
            item.icon,
            size: 35,
            color: Colors.orange,
          ),
          title: Text(
            item.name,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Row(
            children: [
              Icon(
                Icons.circle,
                size: 12,
                color: item.isVeg ? Colors.green : Colors.red,
              ),
              const SizedBox(width: 5),
              Text(item.isVeg ? 'Veg' : 'Non-Veg'),
            ],
          ),
          trailing: Text(
            '₹${item.price}',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}
