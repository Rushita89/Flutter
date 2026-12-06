import 'package:flutter/material.dart';
import 'db_helper.dart'

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> orders = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadOrders();
  }

  // Fetch orders
  Future<void> loadOrders() async {
    final data = await DBHelper.getOrders();

    if (!mounted) return;

    setState(() {
      orders = data;
      isLoading = false;
    });
  }

  // Update quantity using dialog
  Future<void> updateQuantity(int id) async {
    final controller = TextEditingController();

    final quantity = await showDialog<int>(
      context: context,
      builder: (dialogContext) {
        String? errorMessage;

        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Update Quantity'),

              content: TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'Enter new quantity',
                  errorText: errorMessage,
                ),
              ),

              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Cancel'),
                ),

                ElevatedButton(
                  onPressed: () {
                    int? newQuantity = int.tryParse(
                      controller.text.trim(),
                    );

                    if (newQuantity == null || newQuantity <= 0) {
                      setDialogState(() {
                        errorMessage = 'Enter a positive quantity';
                      });
                    } else {
                      Navigator.pop(
                        dialogContext,
                        newQuantity,
                      );
                    }
                  },
                  child: const Text('Update'),
                ),
              ],
            );
          },
        );
      },
    );

    controller.dispose();

    if (quantity != null) {
      await DBHelper.updateOrder(id, quantity);
      await loadOrders();
    }
  }

  // Delete order
  Future<void> deleteOrder(int id) async {
    await DBHelper.deleteOrder(id);

    if (!mounted) return;

    setState(() {
      orders.removeWhere(
            (order) => order['id'] == id,
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Order deleted successfully'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Food Orders'),
        backgroundColor: Colors.orange,
      ),

      body: isLoading
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : orders.isEmpty
          ? const Center(
        child: Text('No orders found'),
      )
          : ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];

          return Card(
            margin: const EdgeInsets.all(10),

            child: ListTile(
              leading: const Icon(
                Icons.fastfood,
                color: Colors.orange,
                size: 35,
              ),

              title: Text(
                order['item_name'],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              subtitle: Text(
                'Quantity: ${order['quantity']}',
              ),

              onTap: () {
                updateQuantity(order['id']);
              },

              trailing: IconButton(
                icon: const Icon(
                  Icons.delete,
                  color: Colors.red,
                ),
                onPressed: () {
                  deleteOrder(order['id']);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
