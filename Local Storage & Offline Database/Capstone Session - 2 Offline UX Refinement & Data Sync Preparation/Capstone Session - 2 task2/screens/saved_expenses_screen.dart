
import 'package:flutter/material.dart';

import '../database/db_helper.dart';
import '../models/expense.dart';
import '../models/favorite_item.dart';
import '../widgets/empty_state.dart';

class SavedExpensesScreen extends StatefulWidget {
  const SavedExpensesScreen({super.key});

  @override
  State<SavedExpensesScreen> createState() =>
      _SavedExpensesScreenState();
}

class _SavedExpensesScreenState
    extends State<SavedExpensesScreen> {
  List<FavoriteItem> favorites = [];

  bool isLoading = true;

  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  // Load favorites
  Future<void> loadFavorites() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final data =
      await DatabaseHelper.instance.getFavorites();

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

  // Add saved expense again
  Future<void> addAgain(FavoriteItem item) async {
    try {
      final today = DateTime.now();

      final expense = Expense(
        title: item.title,
        amount: item.amount,
        category: item.category,
        date: today.toIso8601String(),
        note: '',
      );

      await DatabaseHelper.instance.insertExpense(expense);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Added to today'),
          duration: Duration(seconds: 2),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error adding expense: $e'),
        ),
      );
    }
  }

  // Format saved date
  String formatSavedDate(String savedOn) {
    final date = DateTime.tryParse(savedOn);

    if (date == null) return savedOn;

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
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: loadFavorites,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      )
          : favorites.isEmpty
          ? EmptyState(
        icon: Icons.star_border,
        message: 'No saved expenses yet',
        buttonLabel: 'Browse expenses',
        onPressed: () {
          Navigator.pop(context);
        },
      )
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final item = favorites[index];

          return Card(
            margin: const EdgeInsets.only(
              bottom: 12,
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        child: Icon(
                          Icons.star,
                          color: Colors.amber,
                        ),
                      ),
                      const SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: const TextStyle(
                                fontWeight:
                                FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Category: ${item.category}',
                            ),
                            Text(
                              'Saved date: '
                                  '${formatSavedDate(item.savedOn)}',
                            ),
                          ],
                        ),
                      ),

                      Text(
                        '₹${item.amount.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),

                  const Divider(height: 20),

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      // Add again
                      ElevatedButton.icon(
                        onPressed: () {
                          addAgain(item);
                        },
                        icon: const Icon(
                          Icons.add,
                          size: 18,
                        ),
                        label: const Text('Add again'),
                      ),

                      // Remove favorite
                      TextButton.icon(
                        onPressed: () {
                          removeFavorite(
                            item.expenseId,
                          );
                        },
                        icon: const Icon(
                          Icons.delete,
                          color: Colors.red,
                        ),
                        label: const Text(
                          'Remove',
                          style: TextStyle(
                            color: Colors.red,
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
    );
  }
}
