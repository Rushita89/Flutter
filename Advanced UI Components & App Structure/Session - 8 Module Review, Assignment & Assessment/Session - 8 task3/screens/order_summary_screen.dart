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
          title: const Text('My Orders'),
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
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor:
                                  Colors.orange.shade100,
                                  child: Icon(
                                    item.icon,
                                    color: Colors.orange,
                                  ),
                                ),
                                title: Text(
                                  item.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  '₹${item.price} x $quantity = ₹${item.price * quantity}',
                                ),
                                trailing: SizedBox(
                                  width: 112,
                                  child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.end,
                                    children: [
                                      IconButton(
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
                                      Text(
                                        '$quantity',
                                        style: const TextStyle(
                                          fontWeight:
                                          FontWeight.bold,
                                        ),
                                      ),
                                      IconButton(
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
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                ),

                // TOTAL AND CLEAR ORDER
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
                    children: [
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total Amount',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '₹${orderProvider.totalAmount.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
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
                          label: const Text('Clear Order'),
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
                    padding: const EdgeInsets.all(kPagePadding),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Order #${pastOrder.orderNo}',
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              pastOrder.dateLabel,
                              style: const TextStyle(
                                color: Colors.grey,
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
                            Text(
                              pastOrder.status,
                              style: TextStyle(
                                color: isDelivered
                                    ? Colors.green
                                    : Colors.red,
                                fontWeight: FontWeight.bold,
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