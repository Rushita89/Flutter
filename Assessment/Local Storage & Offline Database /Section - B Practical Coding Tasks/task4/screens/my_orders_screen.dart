import 'package:flutter/material.dart';
import '../database/db_helper.dart';

class MyOrdersScreen extends StatefulWidget {
  const MyOrdersScreen({super.key});

  @override
  State<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen> {
  List<Map<String, dynamic>> orders = [];

  @override
  void initState() {
    super.initState();
    fetchOrders();
  }

  // Fetch orders from SQLite
  Future<void> fetchOrders() async {
    final data = await DBHelper.getOrders();

    if (!mounted) return;

    setState(() {
      orders = data;
    });
  }

  // Delete order from SQLite
  Future<void> deleteOrder(int id) async {
    await DBHelper.deleteOrder(id);

    if (!mounted) return;

    setState(() {
      orders.removeWhere((order) => order['id'] == id);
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
        title: const Text('My Orders'),
        backgroundColor: Colors.orange,
      ),

      body: orders.isEmpty
          ? const Center(
        child: Text(
          'No orders found',
          style: TextStyle(fontSize: 18),
        ),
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

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        onPressed: () {
          Navigator.pushNamed(context, '/');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
