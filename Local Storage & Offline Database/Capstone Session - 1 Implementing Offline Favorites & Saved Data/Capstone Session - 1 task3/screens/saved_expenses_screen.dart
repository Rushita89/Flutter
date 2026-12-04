import 'package:flutter/material.dart';

import '../database/db_helper.dart';
import '../models/favorite_item.dart';

class SavedExpensesScreen extends StatefulWidget {
  const SavedExpensesScreen({super.key});

  @override
  State<SavedExpensesScreen> createState() =>
      _SavedExpensesScreenState();
}

class _SavedExpensesScreenState extends State<SavedExpensesScreen> {
  List<FavoriteItem> favorites = [];

  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  // Load favorites from database
  Future<void> loadFavorites() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final data = await DatabaseHelper.instance.getFavorites();

      if (!mounted) return;

      setState(() {
        favorites = data;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = e.toString();
      });
    }
  }

  // Remove favorite
  Future<void> removeFavorite(int expenseId) async {
    try {
      await DatabaseHelper.instance.removeFavorite(expenseId);

      if (!mounted) return;

      await loadFavorites();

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

  // Format saved date
  String formatSavedDate(String savedOn) {
    final date = DateTime.tryParse(savedOn);

    if (date == null) {
      return savedOn;
    }

    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Expenses'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: loadFavorites,
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
          ),
        ],
      ),

      body: isLoading
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : errorMessage != null
          ? Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                color: Colors.red,
                size: 45,
              ),
              const SizedBox(height: 10),
              Text(
                errorMessage!,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: loadFavorites,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      )
          : favorites.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.star_border,
              size: 65,
              color: Colors.grey,
            ),
            SizedBox(height: 12),
            Text(
              'No saved expenses yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Tap the star on an expense to save it.',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final item = favorites[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(
                  Icons.star,
                  color: Colors.amber,
                ),
              ),

              title: Text(
                item.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text('Category: ${item.category}'),
                    Text(
                      'Saved date: ${formatSavedDate(item.savedOn)}',
                    ),
                  ],
                ),
              ),

              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '₹${item.amount.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                    tooltip: 'Remove favorite',
                    onPressed: () {
                      removeFavorite(item.expenseId);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
