import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../food_data.dart';
import '../constants/app_spacing.dart';
import '../providers/filter_provider.dart';
import '../providers/order_provider.dart';
import '../widgets/app_drawer.dart';
import '../widgets/food_list_card.dart';
import '../widgets/food_grid_card.dart';
import 'item_detail_screen.dart';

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

  void openItemDetails(FoodItem item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ItemDetailScreen(item: item),
      ),
    );
  }

  Future<void> showOrderOptions(FoodItem item) async {
    final result = await showModalBottomSheet<bool>(
      context: context,
      builder: (bottomSheetContext) {
        return SafeArea(
          child: Wrap(
            children: [
              Padding(
                padding: const EdgeInsets.all(kPagePadding),
                child: Text(
                  item.name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(
                  Icons.add_shopping_cart,
                  color: Colors.orange,
                ),
                title: const Text('Add to order'),
                onTap: () {
                  Navigator.pop(bottomSheetContext, true);
                },
              ),
              ListTile(
                leading: const Icon(Icons.close),
                title: const Text('Cancel'),
                onTap: () {
                  Navigator.pop(bottomSheetContext, false);
                },
              ),
            ],
          ),
        );
      },
    );

    if (result == true && mounted) {
      final orderProvider = context.read<OrderProvider>();

      orderProvider.add(item);

      final quantity = orderProvider.getQuantity(item);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${item.name} added (x$quantity)'),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final vegOnly = context.watch<FilterProvider>().vegOnly;

    final List<FoodItem> filteredFoodItems = vegOnly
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
        actions: [
          IconButton(
            icon: Icon(
              isGrid ? Icons.list : Icons.grid_view,
            ),
            tooltip: isGrid ? 'List View' : 'Grid View',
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
        padding: const EdgeInsets.all(kPagePadding),
        children: categories.map((category) {
          final categoryItems = filteredFoodItems
              .where((item) => item.category == category)
              .toList();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: kGap,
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
                    crossAxisSpacing: kGap,
                    mainAxisSpacing: kGap,
                    childAspectRatio: 1.1,
                  ),
                  itemBuilder: (context, index) {
                    final item = categoryItems[index];

                    return FoodGridCard(
                      item: item,
                      onTap: () => openItemDetails(item),
                      onLongPress: () => showOrderOptions(item),
                    );
                  },
                )
              else
                Column(
                  children: categoryItems.map((item) {
                    return Padding(
                      padding: const EdgeInsets.only(
                        bottom: kGap,
                      ),
                      child: FoodListCard(
                        item: item,
                        onTap: () => openItemDetails(item),
                        onLongPress: () => showOrderOptions(item),
                      ),
                    );
                  }).toList(),
                ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
