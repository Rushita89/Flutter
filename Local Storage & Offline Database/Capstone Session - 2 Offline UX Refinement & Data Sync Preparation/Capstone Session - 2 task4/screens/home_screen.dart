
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
  List<Expense> _expenses = [];

  Set<int> _favoriteExpenseIds = {};

  int _pendingSyncCount = 0;

  bool _loading = true;

  String? _error;

  String _selectedCategory = 'All';

  final List<String> _categories = [
    'All',
    'Food',
    'Travel',
    'Bills',
  ];

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  // LOAD ALL HOME DATA IN ONE METHOD
  Future<void> _refresh() async {
    List<Expense> newExpenses = [];
    Set<int> newFavoriteIds = {};
    int newPendingCount = 0;
    String? newError;

    try {
      // Load expenses
      newExpenses = await DatabaseHelper.instance.getExpenses(
        category: _selectedCategory,
      );

      // Load saved expense IDs
      final favorites =
      await DatabaseHelper.instance.getFavorites();

      newFavoriteIds =
          favorites.map((item) => item.expenseId).toSet();

      // Load pending sync count
      newPendingCount =
      await DatabaseHelper.instance.getPendingSyncCount();
    } catch (e) {
      newError = e.toString();
    }

    if (!mounted) return;

    // Update all Home state together
    setState(() {
      if (newError == null) {
        _expenses = newExpenses;
        _favoriteExpenseIds = newFavoriteIds;
        _pendingSyncCount = newPendingCount;
      }

      _error = newError;
      _loading = false;
    });
  }

  // ADD EXPENSE
  Future<void> _openAddExpense() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddExpenseScreen(),
      ),
    );

    await _refresh();
  }

  // EDIT EXPENSE
  Future<void> _openEditExpense(Expense expense) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditExpenseScreen(
          expense: expense,
        ),
      ),
    );

    await _refresh();
  }

  // STAR TOGGLE
  Future<void> _toggleFavorite(Expense expense) async {
    if (expense.id == null) return;

    final isFavorite =
    _favoriteExpenseIds.contains(expense.id);

    try {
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

      await _refresh();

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
    } catch (e) {
      await _refresh();
    }
  }

  // DELETE EXPENSE
  Future<void> _deleteExpense(Expense expense) async {
    if (expense.id == null) return;

    try {
      await DatabaseHelper.instance.deleteExpense(
        expense.id!,
      );

      await _refresh();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${expense.title} deleted'),
          action: SnackBarAction(
            label: 'UNDO',
            onPressed: () async {
              try {
                await DatabaseHelper.instance.insertExpenseWithId(
                  expense,
                );

                await _refresh();
              } catch (e) {
                await _refresh();
              }
            },
          ),
        ),
      );
    } catch (e) {
      await _refresh();
    }
  }

  // SIMULATE SYNC
  Future<void> _simulateSync() async {
    try {
      final updatedRows =
      await DatabaseHelper.instance.simulateSync();

      await _refresh();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '$updatedRows expenses synced successfully',
          ),
        ),
      );
    } catch (e) {
      await _refresh();
    }
  }

  // OPEN SAVED EXPENSES
  Future<void> _openSavedExpenses() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SavedExpensesScreen(),
      ),
    );

    await _refresh();
  }

  // OPEN DATABASE SCHEMA
  Future<void> _openSchema() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SchemaScreen(),
      ),
    );

    await _refresh();
  }

  // FORMAT DATE
  String _formatDate(String date) {
    final parsedDate = DateTime.tryParse(date);

    if (parsedDate == null) {
      return date;
    }

    return '${parsedDate.day}/${parsedDate.month}/${parsedDate.year}';
  }

  // TOTAL AMOUNT
  double get _totalAmount {
    return _expenses.fold(
      0,
          (sum, expense) => sum + expense.amount,
    );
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
              'Pending sync: $_pendingSyncCount',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed:
            _pendingSyncCount == 0 ? null : _simulateSync,
            icon: const Icon(Icons.cloud_upload),
            tooltip: 'Simulate sync',
          ),
          IconButton(
            onPressed: _openSavedExpenses,
            icon: const Icon(Icons.star),
            tooltip: 'Saved Expenses',
          ),
          IconButton(
            onPressed: _openSchema,
            icon: const Icon(Icons.storage),
            tooltip: 'Database Schema',
          ),
        ],
      ),

      body: _loading
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : _error != null
          ? Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.error_outline,
                size: 55,
                color: Colors.red,
              ),
              const SizedBox(height: 12),
              const Text(
                'Something went wrong!',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _error!,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _refresh,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      )
          : Column(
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
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(category),
                    selected:
                    _selectedCategory == category,
                    onSelected: (selected) async {
                      if (!selected) return;

                      _selectedCategory = category;
                      await _refresh();
                    },
                  ),
                );
              },
            ),
          ),

          // TOTAL EXPENSES
          Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(
                  Icons.account_balance_wallet,
                ),
              ),
              title: const Text('Total Expenses'),
              subtitle: Text(_selectedCategory),
              trailing: Text(
                '₹${_totalAmount.toStringAsFixed(2)}',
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
            child: _expenses.isEmpty
                ? EmptyState(
              icon: Icons.receipt_long,
              message: 'No expenses found',
              buttonLabel: 'Add expense',
              onPressed: _openAddExpense,
            )
                : RefreshIndicator(
              onRefresh: _refresh,
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: _expenses.length,
                itemBuilder: (context, index) {
                  final expense = _expenses[index];

                  final isFavorite =
                      expense.id != null &&
                          _favoriteExpenseIds.contains(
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
                        overflow: TextOverflow.ellipsis,
                      ),

                      subtitle: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(expense.category),
                          Text(_formatDate(expense.date)),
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
                                _toggleFavorite(expense);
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
                        _openEditExpense(expense);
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
                                  child: const Text('Cancel'),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.pop(
                                      dialogContext,
                                    );
                                    _deleteExpense(expense);
                                  },
                                  style:
                                  ElevatedButton.styleFrom(
                                    backgroundColor: Colors.red,
                                    foregroundColor:
                                    Colors.white,
                                  ),
                                  child: const Text('Delete'),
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

      floatingActionButton: FloatingActionButton(
        onPressed: _openAddExpense,
        child: const Icon(Icons.add),
      ),
    );
  }
}
