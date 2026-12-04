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

      final total = data.fold<double>(
        0,
            (sum, expense) => sum + expense.amount,
      );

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

  // Add expense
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

  // Edit expense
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

    final deletedExpense = expense;

    try {
      await DatabaseHelper.instance.deleteExpense(
        expense.id!,
      );

      if (!mounted) return;

      await loadExpenses();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${expense.title} deleted'),
          action: SnackBarAction(
            label: 'UNDO',
            onPressed: () async {
              await DatabaseHelper.instance.insertExpenseWithId(
                deletedExpense,
              );

              if (mounted) {
                loadExpenses();
              }
            },
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error deleting expense: $e'),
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

  // Open Saved Expenses screen
  Future<void> openSavedExpensesScreen() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SavedExpensesScreen(),
      ),
    );

    if (mounted) {
      loadExpenses();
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
          // Total expense card
          Card(
            margin: const EdgeInsets.all(12),
            elevation: 4,
            color: Colors.blue,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Text(
                    'Total Expenses',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '₹${totalAmount.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Category filters
          SizedBox(
            height: 55,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: selectedCategory == category,
                    onSelected: (_) {
                      changeCategory(category);
                    },
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 8),

          // Expense list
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
                    Text(
                      errorMessage!,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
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
                    margin: const EdgeInsets.only(
                      bottom: 10,
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor:
                        Colors.blue.shade100,
                        child: const Icon(
                          Icons.currency_rupee,
                          color: Colors.blue,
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
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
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
                          Text(
                            '₹${expense.amount.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.edit,
                              color: Colors.blue,
                            ),
                            onPressed: () {
                              openEditExpense(expense);
                            },
                          ),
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

      floatingActionButton: FloatingActionButton(
        onPressed: openAddExpense,
        child: const Icon(Icons.add),
      ),
    );
  }
}
