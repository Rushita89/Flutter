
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

  int pendingSyncCount = 0;

  String selectedCategory = 'All';

  bool isLoading = true;

  String errorMessage = '';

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

  // LOAD EXPENSES
  Future<void> loadExpenses() async {
    setState(() {
      isLoading = true;
    });

    try {
      final data = await DatabaseHelper.instance.getExpenses(
        category: selectedCategory,
      );

      final favorites =
      await DatabaseHelper.instance.getFavorites();

      final pendingCount =
      await DatabaseHelper.instance.getPendingSyncCount();

      if (!mounted) return;

      setState(() {
        expenses = data;

        favoriteExpenseIds =
            favorites.map((item) => item.expenseId).toSet();

        totalAmount = expenses.fold(
          0,
              (sum, item) => sum + item.amount,
        );

        pendingSyncCount = pendingCount;

        isLoading = false;
        errorMessage = '';
      });

      // DEBUG: SYNC INFORMATION
      for (final expense in data) {
        debugPrint('Expense: ${expense.title}');
        debugPrint('Synced: ${expense.synced}');
        debugPrint('Updated At: ${expense.updatedAt}');
        debugPrint('--------------------------');
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = e.toString();
      });
    }
  }

  // ADD EXPENSE
  Future<void> openAddExpense() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddExpenseScreen(),
      ),
    );

    if (result == true) {
      loadExpenses();
    }
  }

  // EDIT EXPENSE
  Future<void> openEditExpense(Expense expense) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditExpenseScreen(
          expense: expense,
        ),
      ),
    );

    if (result == true) {
      loadExpenses();
    }
  }

  // TOGGLE FAVORITE
  Future<void> toggleFavorite(Expense expense) async {
    if (expense.id == null) return;

    final isFavorite =
    favoriteExpenseIds.contains(expense.id);

    if (isFavorite) {
      await DatabaseHelper.instance.removeFavorite(
        expense.id!,
      );
    } else {
      final favorite = FavoriteItem(
        expenseId: expense.id!,
        title: expense.title,
        amount: expense.amount,
        category: expense.category,
        savedOn: DateTime.now().toIso8601String(),
      );

      await DatabaseHelper.instance.addFavorite(favorite);
    }

    await loadExpenses();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isFavorite
              ? 'Removed from saved expenses'
              : 'Expense saved successfully',
        ),
      ),
    );
  }

  // DELETE EXPENSE WITH UNDO
  Future<void> deleteExpense(Expense expense) async {
    if (expense.id == null) return;

    await DatabaseHelper.instance.deleteExpense(
      expense.id!,
    );

    await loadExpenses();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${expense.title} deleted'),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () async {
            await DatabaseHelper.instance.insertExpenseWithId(
              expense,
            );

            if (mounted) {
              loadExpenses();
            }
          },
        ),
      ),
    );
  }

  // SIMULATE SYNC
  Future<void> simulateSync() async {
    try {
      final updatedRows =
      await DatabaseHelper.instance.simulateSync();

      await loadExpenses();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '$updatedRows expenses synced successfully',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Sync failed: $e'),
        ),
      );
    }
  }

  // OPEN SAVED EXPENSES
  Future<void> openSavedExpensesScreen() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SavedExpensesScreen(),
      ),
    );

    loadExpenses();
  }

  // OPEN DATABASE SCHEMA
  Future<void> openSchemaScreen() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SchemaScreen(),
      ),
    );

    loadExpenses();
  }

  // FORMAT DATE
  String formatDate(String date) {
    final parsedDate = DateTime.tryParse(date);

    if (parsedDate == null) {
      return date;
    }

    return '${parsedDate.day}/${parsedDate.month}/${parsedDate.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Expense Tracker'),
            Text(
              'Pending sync: $pendingSyncCount',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
        actions: [
          // SIMULATE SYNC BUTTON
          IconButton(
            onPressed:
            pendingSyncCount == 0 ? null : simulateSync,
            icon: const Icon(Icons.cloud_upload),
            tooltip: 'Simulate sync',
          ),

          // SAVED EXPENSES
          IconButton(
            onPressed: openSavedExpensesScreen,
            icon: const Icon(Icons.star),
            tooltip: 'Saved Expenses',
          ),

          // DATABASE SCHEMA
          IconButton(
            onPressed: openSchemaScreen,
            icon: const Icon(Icons.storage),
            tooltip: 'Database Schema',
          ),
        ],
      ),

      body: Column(
        children: [
          // CATEGORY FILTER
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];

                final isSelected =
                    selectedCategory == category;

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        selectedCategory = category;
                      });

                      loadExpenses();
                    },
                  ),
                );
              },
            ),
          ),

          // TOTAL AMOUNT
          Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.account_balance_wallet),
              ),
              title: const Text('Total Expenses'),
              subtitle: Text(selectedCategory),
              trailing: Text(
                '₹${totalAmount.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),
            ),
          ),

          // EXPENSE LIST
          Expanded(
            child: isLoading
                ? const Center(
              child: CircularProgressIndicator(),
            )
                : errorMessage.isNotEmpty
                ? Center(
              child: Text(
                'Error: $errorMessage',
                textAlign: TextAlign.center,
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
                padding: const EdgeInsets.all(12),
                itemCount: expenses.length,
                itemBuilder: (context, index) {
                  final expense = expenses[index];

                  final isFavorite =
                      expense.id != null &&
                          favoriteExpenseIds.contains(
                            expense.id,
                          );

                  return Card(
                    margin: const EdgeInsets.only(
                      bottom: 12,
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor:
                        Colors.orange.shade100,
                        child: Icon(
                          expense.category == 'Food'
                              ? Icons.restaurant
                              : expense.category ==
                              'Travel'
                              ? Icons.directions_bus
                              : Icons.receipt,
                          color: Colors.orange,
                        ),
                      ),

                      title: Text(
                        expense.title,
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                      ),

                      subtitle: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(expense.category),
                          Text(
                            formatDate(expense.date),
                          ),
                          if (expense.synced == 0)
                            const Text(
                              'Pending sync',
                              style: TextStyle(
                                color: Colors.orange,
                                fontSize: 12,
                              ),
                            ),
                        ],
                      ),

                      trailing: SizedBox(
                        width: 125,
                        child: Row(
                          mainAxisAlignment:
                          MainAxisAlignment.end,
                          children: [
                            Flexible(
                              child: Text(
                                '₹${expense.amount.toStringAsFixed(0)}',
                                maxLines: 1,
                                overflow:
                                TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                            ),

                            IconButton(
                              onPressed: () {
                                toggleFavorite(expense);
                              },
                              icon: Icon(
                                isFavorite
                                    ? Icons.star
                                    : Icons.star_border,
                                color: isFavorite
                                    ? Colors.amber
                                    : Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),

                      onTap: () {
                        openEditExpense(expense);
                      },

                      onLongPress: () {
                        showDialog(
                          context: context,
                          builder: (dialogContext) {
                            return AlertDialog(
                              title: const Text(
                                'Delete Expense?',
                              ),
                              content: Text(
                                'Do you want to delete '
                                    '${expense.title}?',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(
                                      dialogContext,
                                    );
                                  },
                                  child: const Text(
                                    'Cancel',
                                  ),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.pop(
                                      dialogContext,
                                    );

                                    deleteExpense(expense);
                                  },
                                  style: ElevatedButton
                                      .styleFrom(
                                    backgroundColor:
                                    Colors.red,
                                    foregroundColor:
                                    Colors.white,
                                  ),
                                  child: const Text(
                                    'Delete',
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),

      // ADD EXPENSE BUTTON
      floatingActionButton: FloatingActionButton(
        onPressed: openAddExpense,
        child: const Icon(Icons.add),
      ),
    );
  }
}
