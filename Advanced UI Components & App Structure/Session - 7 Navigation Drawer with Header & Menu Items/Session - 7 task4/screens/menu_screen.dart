import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../widgets/app_drawer.dart';
import '../providers/filter_provider.dart';

class FoodItem {
  final String name;
  final double price;
  final String category;
  final bool isVeg;

  const FoodItem({
    required this.name,
    required this.price,
    required this.category,
    required this.isVeg,
  });
}

class MenuScreen extends StatefulWidget {
  final Function(int) onTabSelected;

  const MenuScreen({
    super.key,
    required this.onTabSelected,
  });

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  bool isGrid = false;

  final List<FoodItem> foodItems = const [
    FoodItem(
      name: 'Masala Dosa',
      price: 80,
      category: 'Breakfast',
      isVeg: true,
    ),
    FoodItem(
      name: 'Idli Sambhar',
      price: 50,
      category: 'Breakfast',
      isVeg: true,
    ),
    FoodItem(
      name: 'Veg Sandwich',
      price: 70,
      category: 'Snacks',
      isVeg: true,
    ),
    FoodItem(
      name: 'Veg Burger',
      price: 100,
      category: 'Snacks',
      isVeg: true,
    ),
    FoodItem(
      name: 'Chicken Burger',
      price: 130,
      category: 'Snacks',
      isVeg: false,
    ),
    FoodItem(
      name: 'Chicken Biryani',
      price: 180,
      category: 'Lunch',
      isVeg: false,
    ),
    FoodItem(
      name: 'Paneer Thali',
      price: 150,
      category: 'Lunch',
      isVeg: true,
    ),
    FoodItem(
      name: 'Cold Coffee',
      price: 60,
      category: 'Drinks',
      isVeg: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final vegOnly = context.watch<FilterProvider>().vegOnly;

    final filteredFoodItems = vegOnly
        ? foodItems.where((item) => item.isVeg).toList()
        : foodItems;

    final categories = filteredFoodItems
        .map((item) => item.category)
        .toSet()
        .toList();

    return Scaffold(
      drawer: const AppDrawer(),

      appBar: AppBar(
        title: const Text('Menu'),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(
            icon: Icon(
              isGrid ? Icons.list : Icons.grid_view,
            ),
            onPressed: () {
              setState(() {
                isGrid = !isGrid;
              });
            },
          ),
        ],
      ),

      body: filteredFoodItems.isEmpty
          ? const Center(
        child: Text('No food items available'),
      )
          : ListView(
        padding: const EdgeInsets.all(12),
        children: categories.map((category) {
          final categoryItems = filteredFoodItems
              .where((item) => item.category == category)
              .toList();

          if (categoryItems.isEmpty) {
            return const SizedBox.shrink();
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                ),
                child: Text(
                  category,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              if (isGrid)
                GridView.builder(
                  shrinkWrap: true,
                  physics:
                  const NeverScrollableScrollPhysics(),
                  itemCount: categoryItems.length,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 1.4,
                  ),
                  itemBuilder: (context, index) {
                    final item = categoryItems[index];
                    return foodCard(item);
                  },
                )
              else
                Column(
                  children: categoryItems.map((item) {
                    return foodCard(item);
                  }).toList(),
                ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget foodCard(FoodItem item) {
    return Card(
      child: ListTile(
        leading: Icon(
          Icons.circle,
          color: item.isVeg ? Colors.green : Colors.red,
        ),
        title: Text(item.name),
        subtitle: Text(
          item.isVeg ? 'Veg' : 'Non-Veg',
        ),
        trailing: Text(
          '₹${item.price.toStringAsFixed(0)}',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
