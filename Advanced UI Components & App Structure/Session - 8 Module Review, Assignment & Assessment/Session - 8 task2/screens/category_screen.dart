import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';
import '../widgets/app_drawer.dart';

class CategoryScreen extends StatelessWidget {
  final Function(int) onTabSelected;

  const CategoryScreen({
    super.key,
    required this.onTabSelected,
  });

  final List<String> categories = const [
    'Breakfast',
    'Lunch',
    'Dinner',
    'Snacks',
    'Drinks',
    'Desserts',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: const Text('Categories'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(kPagePadding),
        itemCount: categories.length,
        gridDelegate:
        const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: kGap,
          mainAxisSpacing: kGap,
        ),
        itemBuilder: (context, index) {
          return Card(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(kGap),
                child: Text(
                  categories[index],
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
