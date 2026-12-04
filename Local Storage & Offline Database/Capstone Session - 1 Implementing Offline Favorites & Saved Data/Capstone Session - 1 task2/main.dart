import 'package:flutter/material.dart';

import 'database/db_helper.dart';
import 'models/favorite_item.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Expense Tracker',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const SchemaScreen(),
    );
  }
}

class SchemaScreen extends StatefulWidget {
  const SchemaScreen({super.key});

  @override
  State<SchemaScreen> createState() => _SchemaScreenState();
}

class _SchemaScreenState extends State<SchemaScreen> {
  List<String> tables = [];
  List<FavoriteItem> favorites = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  // Load database tables and favorite items
  Future<void> loadData() async {
    try {
      final tableList =
      await DatabaseHelper.instance.getTables();

      final favoriteList =
      await DatabaseHelper.instance.getFavorites();

      if (!mounted) return;

      setState(() {
        tables = tableList;
        favorites = favoriteList;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error loading data: $e'),
        ),
      );
    }
  }

  // Add test favorite
  Future<void> addTestFavorite() async {
    try {
      await DatabaseHelper.instance.addFavorite(
        FavoriteItem(
          expenseId: 1,
          title: 'Food Expense',
          amount: 250,
          category: 'Food',
          savedOn: DateTime.now().toIso8601String(),
        ),
      );

      await loadData();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Favorite added successfully'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error adding favorite: $e'),
        ),
      );
    }
  }

  // Remove test favorite
  Future<void> removeTestFavorite() async {
    try {
      await DatabaseHelper.instance.removeFavorite(1);

      await loadData();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Favorite removed successfully'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error removing favorite: $e'),
        ),
      );
    }
  }

  // Delete individual favorite
  Future<void> deleteFavorite(int expenseId) async {
    try {
      await DatabaseHelper.instance.removeFavorite(expenseId);

      await loadData();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Favorite deleted successfully'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error deleting favorite: $e'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Database Schema'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: loadData,
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
          ),
        ],
      ),

      body: isLoading
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // Database version
            const Text(
              'Database Version: 3',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Database tables
            const Text(
              'Database Tables',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            if (tables.isEmpty)
              const Text('No tables found.')
            else
              ...tables.map(
                    (table) => Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.table_chart,
                      color: Colors.blue,
                    ),
                    title: Text(table),
                    trailing: const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                    ),
                  ),
                ),
              ),

            const SizedBox(height: 20),

            // Add test favorite button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: addTestFavorite,
                icon: const Icon(Icons.favorite),
                label: const Text('Add Test Favorite'),
              ),
            ),

            const SizedBox(height: 10),

            // Remove test favorite button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: removeTestFavorite,
                icon: const Icon(Icons.delete),
                label: const Text('Remove Test Favorite'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Favorite items heading
            const Text(
              'Favorite Items',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Display favorite items
            if (favorites.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    'No favorite items found.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ),
              )
            else
              ...favorites.map(
                    (item) => Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.favorite,
                      color: Colors.red,
                    ),
                    title: Text(item.title),
                    subtitle: Text(
                      '${item.category} - ₹${item.amount}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        deleteFavorite(item.expenseId);
                      },
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
