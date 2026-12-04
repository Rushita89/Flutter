import 'package:flutter/material.dart';

import '../database/db_helper.dart';
import '../models/expense.dart';
import '../models/favorite_item.dart';
import '../widgets/empty_state.dart';

import 'add_expense_screen.dart';
import 'edit_expense_screen.dart';
import 'saved_expenses_screen.dart';
import 'schema_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Expense> expenses = [];

  Set<int> favoriteExpenseIds = {};

  double totalAmount = 0;

  String selectedCategory = 'All';

  bool isLoading = true;

  String? errorMessage;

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

  // Load expenses and favorites
  Future<void> loadExpenses() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final data = await DatabaseHelper.instance.getExpenses(
        category: selectedCategory,
      );

      final favoriteList =
      await DatabaseHelper.instance.getFavorites();

      final favoriteIds = favoriteList
          .map((item) => item.expenseId)
          .toSet();

      double total = 0;

      // Print synced and updatedAt values
      for (var expense in data) {
        total += expense.amount;

        debugPrint('Expense: ${expense.title}');
        debugPrint('Synced: ${expense.synced}');
        debugPrint('Updated At: ${expense.updatedAt}');
        debugPrint('--------------------------');
      }

      if (!mounted) return;

      setState(() {
        expenses = data;
        favoriteExpenseIds = favoriteIds;
        totalAmount = total;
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

  // Change category
  void changeCategory(String category) {
    setState(() {
      selectedCategory = category;
    });

    loadExpenses();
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
      await loadExpenses();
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
      await loadExpenses();
    }
  }

  // Add or remove favorite
  Future<void> toggleFavorite(Expense expense) async {
    if (expense.id == null) return;

    final expenseId = expense.id!;
    final isFavorite = favoriteExpenseIds.contains(expenseId);

    try {
      if (isFavorite) {
        await DatabaseHelper.instance.removeFavorite(expenseId);
      } else {
        final favorite = FavoriteItem(
          expenseId: expenseId,
          title: expense.title,
          amount: expense.amount,
          category: expense.category,
          savedOn: DateTime.now().toIso8601String(),
        );

        await DatabaseHelper.instance.addFavorite(favorite);
      }

      if (!mounted) return;

      setState(() {
        if (isFavorite) {
          favoriteExpenseIds.remove(expenseId);
        } else {
          favoriteExpenseIds.add(expenseId);
        }
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isFavorite
                ? 'Removed from favorites'
                : 'Added to favorites',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Favorite error: $e'),
        ),
      );
    }
  }

  // Delete expense with Undo
  Future<void> deleteExpense(Expense expense) async {
    if (expense.id == null) return;

    try {
      await DatabaseHelper.instance.deleteExpense(
        expense.id!,
      );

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

                if (mounted) {
                  await loadExpenses();
                }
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

  // Open Database Schema screen
  Future<void> openSchemaScreen() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SchemaScreen(),
      ),
    );

    if (mounted) {
      await loadExpenses();
    }
  }

  // Open Saved Expenses screen
  Future<void> openSavedExpensesScreen() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SavedExpensesScreen(),
      ),
    );

    if (mounted) {
      await loadExpenses();
    }
  }

  // Format date
  String formatDate(String date) {
    final parsedDate = DateTime.tryParse(date);

    if (parsedDate == null) return date;

    return '${parsedDate.day.toString().padLeft(2, '0')}/'
        '${parsedDate.month.toString().padLeft(2, '0')}/'
        '${parsedDate.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Tracker'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.star),
            tooltip: 'Saved Expenses',
            onPressed: openSavedExpensesScreen,
          ),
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
            elevation: 4,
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
                        changeCategory(category);
                      }
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 10),

          // Loading, Error, Empty or List
          Expanded(
            child: isLoading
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
                ? EmptyState(
              icon: Icons.receipt_long,
              message: 'No expenses found',
              buttonLabel: 'Add expense',
              onPressed: openAddExpense,
            )
                : RefreshIndicator(
              onRefresh: loadExpenses,
              child: ListView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: expenses.length,
                itemBuilder: (context, index) {
                  final expense = expenses[index];

                  final isFavorite =
                  favoriteExpenseIds.contains(
                    expense.id,
                  );

                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 5,
                    ),
                    child: ListTile(
                      leading: const CircleAvatar(
                        child: Icon(
                          Icons.currency_rupee,
                        ),
                      ),
                      title: Text(
                        expense.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        '${expense.category} • '
                            '${formatDate(expense.date)}',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Favorite button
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
                                ? 'Remove favorite'
                                : 'Add favorite',
                            onPressed: () {
                              toggleFavorite(expense);
                            },
                          ),

                          // Amount
                          Text(
                            '₹${expense.amount.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          // Edit
                          IconButton(
                            icon: const Icon(
                              Icons.edit,
                              color: Colors.blue,
                            ),
                            onPressed: () {
                              openEditExpense(expense);
                            },
                          ),

                          // Delete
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
          ),
        ],
      ),

      // Add Expense button
      floatingActionButton: FloatingActionButton(
        onPressed: openAddExpense,
        child: const Icon(Icons.add),
      ),
    );
  }
}
