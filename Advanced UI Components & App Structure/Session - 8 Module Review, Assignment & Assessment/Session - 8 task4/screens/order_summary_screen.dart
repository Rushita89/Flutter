import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../food_data.dart';
import '../providers/order_provider.dart';
import '../widgets/app_drawer.dart';
import '../widgets/empty_state.dart';
import '../constants/app_spacing.dart';

class OrderSummaryScreen extends StatelessWidget {
  final Function(int) onTabSelected;

  const OrderSummaryScreen({
    super.key,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    final orderProvider = context.watch<OrderProvider>();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'My Orders',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Current'),
              Tab(text: 'Past Orders'),
            ],
          ),
        ),
        drawer: const AppDrawer(),
        body: TabBarView(
          children: [
            // CURRENT ORDERS TAB
            orderProvider.orders.isEmpty
                ? const EmptyState(
              icon: Icons.shopping_cart_outlined,
              title: 'Your order is empty',
              message:
              'Add some delicious food items to get started.',
            )
                : Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(
                      kPagePadding,
                    ),
                    children: [
                      for (final entry
                      in orderProvider.orders.entries)
                        Builder(
                          builder: (context) {
                            final item = foodItems.firstWhere(
                                  (food) =>
                              food.name == entry.key,
                            );

                            final quantity = entry.value;

                            return Card(
                              margin: const EdgeInsets.only(
                                bottom: kGap,
                              ),
                              child: Padding(
                                padding:
                                const EdgeInsets.all(8),
                                child: Row(
                                  children: [
                                    Icon(
                                      item.icon,
                                      size: 32,
                                      color: Colors.orange,
                                    ),

                                    const SizedBox(width: 8),

                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.name,
                                            maxLines: 2,
                                            overflow:
                                            TextOverflow.ellipsis,
                                            style:
                                            const TextStyle(
                                              fontWeight:
                                              FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '₹${item.price} x $quantity',
                                            maxLines: 1,
                                            overflow:
                                            TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),

                                    const SizedBox(width: 4),

                                    Column(
                                      mainAxisSize:
                                      MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          visualDensity:
                                          VisualDensity.compact,
                                          constraints:
                                          const BoxConstraints(
                                            minWidth: 36,
                                            minHeight: 36,
                                          ),
                                          padding: EdgeInsets.zero,
                                          onPressed: () {
                                            context
                                                .read<OrderProvider>()
                                                .add(item);
                                          },
                                          icon: const Icon(
                                            Icons.add_circle,
                                            color: Colors.green,
                                          ),
                                        ),
                                        Text('$quantity'),
                                        IconButton(
                                          visualDensity:
                                          VisualDensity.compact,
                                          constraints:
                                          const BoxConstraints(
                                            minWidth: 36,
                                            minHeight: 36,
                                          ),
                                          padding: EdgeInsets.zero,
                                          onPressed: () {
                                            context
                                                .read<OrderProvider>()
                                                .remove(item);
                                          },
                                          icon: const Icon(
                                            Icons.remove_circle,
                                            color: Colors.red,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                ),

                // TOTAL SECTION
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(
                    kPagePadding,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .surface,
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Total Amount',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              '₹${orderProvider.totalAmount.toStringAsFixed(2)}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: kGap),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            context
                                .read<OrderProvider>()
                                .clearOrder();

                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Order cleared successfully',
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.delete),
                          label: const Text(
                            'Clear Order',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // PAST ORDERS TAB
            orderProvider.pastOrders.isEmpty
                ? const EmptyState(
              icon: Icons.receipt_long_outlined,
              title: 'No past orders',
              message:
              'Your completed orders will appear here.',
            )
                : ListView.builder(
              padding: const EdgeInsets.all(
                kPagePadding,
              ),
              itemCount: orderProvider.pastOrders.length,
              itemBuilder: (context, index) {
                final pastOrder =
                orderProvider.pastOrders[index];

                final isDelivered =
                    pastOrder.status == 'Delivered';

                return Card(
                  margin: const EdgeInsets.only(
                    bottom: kGap,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(
                      kPagePadding,
                    ),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Order #${pastOrder.orderNo}',
                                maxLines: 1,
                                overflow:
                                TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                pastOrder.dateLabel,
                                maxLines: 1,
                                overflow:
                                TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: kGap),

                        Text(
                          'Items: ${pastOrder.itemCount}',
                        ),

                        const SizedBox(height: 5),

                        Text(
                          'Total: ₹${pastOrder.total}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: kGap),

                        Row(
                          children: [
                            Icon(
                              isDelivered
                                  ? Icons.check_circle
                                  : Icons.cancel,
                              color: isDelivered
                                  ? Colors.green
                                  : Colors.red,
                              size: 18,
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                pastOrder.status,
                                maxLines: 1,
                                overflow:
                                TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: isDelivered
                                      ? Colors.green
                                      : Colors.red,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}