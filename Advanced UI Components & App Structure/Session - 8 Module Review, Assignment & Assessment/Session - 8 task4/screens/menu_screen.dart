import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../food_data.dart';
import '../constants/app_spacing.dart';
import '../providers/filter_provider.dart';
import '../providers/order_provider.dart';
import '../widgets/app_drawer.dart';
import '../widgets/food_list_card.dart';
import '../widgets/food_grid_card.dart';
import '../widgets/empty_state.dart';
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

  void showOrderOptions(FoodItem item) {
    showModalBottomSheet(
      context: context,
      builder: (bottomSheetContext) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.add_shopping_cart),
                title: const Text('Add to order'),
                onTap: () {
                  Navigator.pop(bottomSheetContext);

                  context.read<OrderProvider>().add(item);

                  final quantity =
                  context.read<OrderProvider>().getQuantity(item);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        '${item.name} added (x$quantity)',
                      ),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.close),
                title: const Text('Cancel'),
                onTap: () {
                  Navigator.pop(bottomSheetContext);
                },
              ),
            ],
          ),
        );
      },
    );
  }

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
      appBar: AppBar(
        title: const Text(
          'Menu',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            tooltip: isGrid ? 'List View' : 'Grid View',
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
      drawer: const AppDrawer(),
      body: filteredFoodItems.isEmpty
          ? const EmptyState(
        icon: Icons.restaurant_menu,
        title: 'No food items found',
        message: 'Try turning off the Veg only menu filter.',
      )
          : ListView(
        padding: const EdgeInsets.all(kPagePadding),
        children: [
          for (final category in categories) ...[
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: kGap,
              ),
              child: Text(
                category,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            if (isGrid)
              Builder(
                builder: (context) {
                  final categoryItems = filteredFoodItems
                      .where(
                        (item) => item.category == category,
                  )
                      .toList();

                  return GridView.builder(
                    shrinkWrap: true,
                    physics:
                    const NeverScrollableScrollPhysics(),
                    itemCount: categoryItems.length,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: kGap,
                      mainAxisSpacing: kGap,
                      childAspectRatio: 0.75,
                    ),
                    itemBuilder: (context, index) {
                      final item = categoryItems[index];

                      return FoodGridCard(
                        item: item,
                        onTap: () => openItemDetails(item),
                        onLongPress: () =>
                            showOrderOptions(item),
                      );
                    },
                  );
                },
              )
            else
              ...filteredFoodItems
                  .where(
                    (item) => item.category == category,
              )
                  .map(
                    (item) => Padding(
                  padding: const EdgeInsets.only(
                    bottom: kGap,
                  ),
                  child: FoodListCard(
                    item: item,
                    onTap: () => openItemDetails(item),
                    onLongPress: () =>
                        showOrderOptions(item),
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}