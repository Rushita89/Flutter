import 'package:flutter/material.dart';

import '../database/db_helper.dart';
import '../models/expense.dart';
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

  // LOAD EXPENSES WITH TRY-CATCH
  Future<void> loadExpenses() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      // Database call
      final data = await DatabaseHelper.instance.getExpenses(
        category: selectedCategory,
      );

      // Calculate total using for loop
      double total = 0;

      for (var expense in data) {
        total += expense.amount;
      }

      if (!mounted) return;

      setState(() {
        expenses = data;
        totalAmount = total;
        isLoading = false;
        errorMessage = null;
      });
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

  // DELETE EXPENSE WITH UNDO
  Future<void> deleteExpense(Expense expense) async {
    try {
      await DatabaseHelper.instance.deleteExpense(expense.id!);

      await loadExpenses();

      if (!mounted) return;

      ScaffoldMessenger.of(context).hideCurrentSnackBar();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Deleted ${expense.title}'),
          action: SnackBarAction(
            label: 'UNDO',
            onPressed: () async {
              await DatabaseHelper.instance.insertExpenseWithId(
                expense,
              );

              loadExpenses();
            },
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Delete failed: $e')),
      );
    }
  }

  // OPEN SCHEMA SCREEN
  Future<void> openSchemaScreen() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SchemaScreen(),
      ),
    );

    if (!mounted) return;

    loadExpenses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Tracker'),
        actions: [
          IconButton(
            onPressed: openSchemaScreen,
            icon: const Icon(Icons.storage),
            tooltip: 'Database Schema',
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: openAddExpense,
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          // TOTAL EXPENSE CARD
          Card(
            margin: const EdgeInsets.all(15),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Text(
                    'Total Expenses',
                    style: TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '₹${totalAmount.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // CATEGORY FILTER
          SizedBox(
            height: 55,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: selectedCategory == category,
                    onSelected: (value) {
                      if (value) {
                        setState(() {
                          selectedCategory = category;
                        });

                        loadExpenses();
                      }
                    },
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 10),

          // MAIN CONTENT
          Expanded(
            child: isLoading
                ? const Center(
              child: CircularProgressIndicator(),
            )

            // ERROR SCREEN WITH RETRY BUTTON
                : errorMessage != null
                ? Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 55,
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      'Something went wrong!',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      errorMessage!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.red,
                      ),
                    ),

                    const SizedBox(height: 20),

                    ElevatedButton.icon(
                      onPressed: loadExpenses,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            )

            // EMPTY SCREEN
                : expenses.isEmpty
                ? const Center(
              child: Text('No Expenses Found'),
            )

            // EXPENSE LIST
                : ListView.builder(
              itemCount: expenses.length,
              itemBuilder: (context, index) {
                final expense = expenses[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Icon(
                        expense.category == 'Food'
                            ? Icons.restaurant
                            : expense.category == 'Travel'
                            ? Icons.directions_bus
                            : Icons.receipt,
                      ),
                    ),

                    title: Text(expense.title),

                    subtitle: Text(
                      '${expense.category} | ${expense.date}',
                    ),

                    trailing: SizedBox(
                      width: 125,
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              '₹${expense.amount.toStringAsFixed(0)}',
                            ),
                          ),

                          IconButton(
                            icon: const Icon(
                              Icons.edit,
                              color: Colors.blue,
                              size: 20,
                            ),
                            onPressed: () {
                              openEditExpense(expense);
                            },
                          ),

                          IconButton(
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                              size: 20,
                            ),
                            onPressed: () {
                              deleteExpense(expense);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
