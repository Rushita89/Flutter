import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../models/expense.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  int readCalls = 0;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDB('expense_tracker.db');

    return _database!;
  }

  // CREATE DATABASE
  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();

    final path = join(dbPath, fileName);

    return await openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE expenses(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            amount REAL NOT NULL,
            category TEXT NOT NULL,
            date TEXT NOT NULL,
            note TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE categories(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT UNIQUE
          )
        ''');
      },

      // DATABASE UPGRADE
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute(
            'ALTER TABLE expenses ADD COLUMN note TEXT',
          );
        }
      },
    );
  }

  // INSERT EXPENSE
  Future<int> insertExpense(Expense expense) async {
    final db = await database;

    return await db.insert(
      'expenses',
      expense.toMap(),
    );
  }

  // GET EXPENSES - ONLY ONE READ QUERY
  Future<List<Expense>> getExpenses({
    String? category,
  }) async {
    readCalls++;

    print('Read calls: $readCalls');

    final db = await database;

    final List<Map<String, dynamic>> result = await db.query(
      'expenses',
      where: category == null || category == 'All'
          ? null
          : 'category = ?',
      whereArgs: category == null || category == 'All'
          ? null
          : [category],
      orderBy: 'id DESC',
    );

    return result.map((e) => Expense.fromMap(e)).toList();
  }

  // UPDATE EXPENSE
  Future<int> updateExpense(Expense expense) async {
    final db = await database;

    return await db.update(
      'expenses',
      expense.toMap(),
      where: 'id = ?',
      whereArgs: [expense.id],
    );
  }

  // DELETE EXPENSE
  Future<int> deleteExpense(int id) async {
    final db = await database;

    return await db.delete(
      'expenses',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // RESTORE EXPENSE WITH SAME ID
  Future<int> insertExpenseWithId(Expense expense) async {
    final db = await database;

    return await db.insert(
      'expenses',
      expense.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // RESET DATABASE
  Future<void> resetDatabase() async {
    final db = await database;

    final path = db.path;

    await db.close();

    _database = null;

    await deleteDatabase(path);

    // Create a fresh database
    _database = await _initDB('expense_tracker.db');

    // Reset read counter
    readCalls = 0;
  }
}