import 'package:flutter/material.dart';

import '../database/db_helper.dart';
import '../models/expense.dart';
import '../models/favorite_item.dart';
import 'add_expense_screen.dart';
import 'edit_expense_screen.dart';
import 'schema_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Expense> expenses = [];

  double totalAmount = 0;

  String selectedCategory = 'All';

  bool _loading = true;

  String? errorMessage;

  // Store favorite expense IDs
  Set<int> favoriteExpenseIds = {};

  final List<String> categories = [
    'All',
    'Food',
    'Travel',
    'Bills',
  ];

  @override
  void initState() {
    super.initState();
    loadExpenses();
  }

  // Load expenses and favorites from database
  Future<void> loadExpenses() async {
    if (!mounted) return;

    setState(() {
      _loading = true;
      errorMessage = null;
    });

    try {
      final data = await DatabaseHelper.instance.getExpenses(
        category: selectedCategory,
      );

      // Load saved favorites
      final favoriteList =
      await DatabaseHelper.instance.getFavorites();

      // Convert favorite list into a Set of expense IDs
      final favoriteIds = favoriteList
          .map((item) => item.expenseId)
          .toSet();

      double total = 0;

      for (var expense in data) {
        total += expense.amount;
      }

      if (!mounted) return;

      setState(() {
        expenses = data;
        totalAmount = total;
        favoriteExpenseIds = favoriteIds;
        _loading = false;
        errorMessage = null;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _loading = false;
        errorMessage = e.toString();
      });
    }
  }

  // Add or remove expense from favorites
  Future<void> toggleFavorite(Expense expense) async {
    if (expense.id == null) return;

    final expenseId = expense.id!;

    final isSaved = favoriteExpenseIds.contains(expenseId);

    try {
      if (isSaved) {
        // Remove favorite from database
        await DatabaseHelper.instance.removeFavorite(expenseId);
      } else {
        // Save favorite in database
        await DatabaseHelper.instance.addFavorite(
          FavoriteItem(
            expenseId: expenseId,
            title: expense.title,
            amount: expense.amount,
            category: expense.category,
            savedOn: DateTime.now().toIso8601String(),
          ),
        );
      }

      if (!mounted) return;

      // Update favorite IDs immediately
      setState(() {
        if (isSaved) {
          favoriteExpenseIds.remove(expenseId);
        } else {
          favoriteExpenseIds.add(expenseId);
        }
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isSaved
                ? '${expense.title} removed from favorites'
                : '${expense.title} added to favorites',
          ),
          duration: const Duration(seconds: 1),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Favorite operation failed: $e'),
        ),
      );
    }
  }

  // Open Add Expense screen
  Future<void> openAddExpense() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddExpenseScreen(),
      ),
    );

    if (result == true && mounted) {
      loadExpenses();
    }
  }

  // Open Edit Expense screen
  Future<void> openEditExpense(Expense expense) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditExpenseScreen(
          expense: expense,
        ),
      ),
    );

    if (result == true && mounted) {
      loadExpenses();
    }
  }

  // Delete expense with Undo
  Future<void> deleteExpense(Expense expense) async {
    try {
      await DatabaseHelper.instance.deleteExpense(expense.id!);

      if (!mounted) return;

      await loadExpenses();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Deleted ${expense.title}'),
          action: SnackBarAction(
            label: 'UNDO',
            onPressed: () async {
              try {
                await DatabaseHelper.instance.insertExpenseWithId(
                  expense,
                );

                if (!mounted) return;

                loadExpenses();
              } catch (e) {
                if (!mounted) return;

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Undo failed: $e'),
                  ),
                );
              }
            },
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Delete failed: $e'),
        ),
      );
    }
  }

  // Open Schema screen
  Future<void> openSchemaScreen() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SchemaScreen(),
      ),
    );

    if (mounted) {
      loadExpenses();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Tracker'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.storage),
            tooltip: 'Database Schema',
            onPressed: openSchemaScreen,
          ),
        ],
      ),

      body: Column(
        children: [
          // Total Expense Card
          Card(
            margin: const EdgeInsets.all(12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    const Text(
                      'Total Expense',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '₹${totalAmount.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 25,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Category Filters
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: categories.map((category) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: selectedCategory == category,
                    onSelected: (selected) {
                      if (selected) {
                        setState(() {
                          selectedCategory = category;
                        });

                        loadExpenses();
                      }
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 10),

          // Loading, Error, Empty or List State
          Expanded(
            child: _loading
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
                    const Text(
                      'Something went wrong!',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      errorMessage!,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 15),
                    ElevatedButton(
                      onPressed: loadExpenses,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            )
                : expenses.isEmpty
                ? const Center(
              child: Text(
                'No expenses yet. Tap + to add one.',
                style: TextStyle(fontSize: 16),
              ),
            )
                : ListView.builder(
              itemCount: expenses.length,
              itemBuilder: (context, index) {
                final expense = expenses[index];

                // Check whether expense is favorite
                final isFavorite =
                favoriteExpenseIds.contains(expense.id);

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.currency_rupee),
                    ),

                    title: Text(
                      expense.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Text(
                      '${expense.category} • ${expense.date}',
                    ),

                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Favorite Star Button
                        IconButton(
                          icon: Icon(
                            isFavorite
                                ? Icons.star
                                : Icons.star_border,
                            color: isFavorite
                                ? Colors.amber
                                : Colors.grey,
                          ),
                          tooltip: isFavorite
                              ? 'Remove from favorites'
                              : 'Add to favorites',
                          onPressed: () {
                            toggleFavorite(expense);
                          },
                        ),

                        // Expense Amount
                        Text(
                          '₹${expense.amount.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        // Edit Button
                        IconButton(
                          icon: const Icon(
                            Icons.edit,
                            color: Colors.blue,
                          ),
                          onPressed: () {
                            openEditExpense(expense);
                          },
                        ),

                        // Delete Button
                        IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),
                          onPressed: () {
                            deleteExpense(expense);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // Add Expense Button
      floatingActionButton: FloatingActionButton(
        onPressed: openAddExpense,
        child: const Icon(Icons.add),
      ),
    );
  }
}
