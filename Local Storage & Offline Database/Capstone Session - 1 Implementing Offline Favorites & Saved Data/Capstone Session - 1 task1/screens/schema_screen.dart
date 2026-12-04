import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';

import '../database/db_helper.dart';

class SchemaScreen extends StatefulWidget {
  const SchemaScreen({super.key});

  @override
  State<SchemaScreen> createState() => _SchemaScreenState();
}

class _SchemaScreenState extends State<SchemaScreen> {
  List<Map<String, dynamic>> tables = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadSchema();
  }

  // LOAD DATABASE SCHEMA
  Future<void> loadSchema() async {
    setState(() {
      isLoading = true;
    });

    final db = await DatabaseHelper.instance.database;

    // Get all tables
    final tableResult = await db.rawQuery('''
      SELECT name
      FROM sqlite_master
      WHERE type = 'table'
      AND name NOT LIKE 'sqlite_%'
    ''');

    List<Map<String, dynamic>> result = [];

    for (var table in tableResult) {
      final tableName = table['name'] as String;

      // Get columns dynamically
      final columns = await db.rawQuery(
        'PRAGMA table_info("$tableName")',
      );

      // Get row count
      final countResult = await db.rawQuery(
        'SELECT COUNT(*) AS count FROM "$tableName"',
      );

      final count = Sqflite.firstIntValue(countResult) ?? 0;

      result.add({
        'name': tableName,
        'columns': columns,
        'count': count,
      });
    }

    if (!mounted) return;

    setState(() {
      tables = result;
      isLoading = false;
    });
  }

  // RESET DATABASE
  Future<void> resetDatabase() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Reset Database'),
          content: const Text(
            'Are you sure you want to delete all database data '
                'and create a fresh database?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text('Reset'),
            ),
          ],
        );
      },
    );

    if (confirm != true) return;

    await DatabaseHelper.instance.resetDatabase();

    await loadSchema();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Database Reset Successfully'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Database Schema'),
        actions: [
          IconButton(
            onPressed: resetDatabase,
            icon: const Icon(Icons.refresh),
            tooltip: 'Reset Database',
          ),
        ],
      ),

      body: isLoading
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : tables.isEmpty
          ? const Center(
        child: Text('No Tables Found'),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: tables.length,
        itemBuilder: (context, index) {
          final table = tables[index];

          final columns =
          table['columns'] as List<Map<String, dynamic>>;

          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    'Table: ${table['name']}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Rows: ${table['count']}',
                    style: const TextStyle(
                      color: Colors.teal,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Divider(),

                  const Text(
                    'Columns:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  ...columns.map((column) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 4,
                      ),
                      child: Text(
                        '${column['name']}  -  '
                            '${column['type']}',
                      ),
                    );
                  }),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}