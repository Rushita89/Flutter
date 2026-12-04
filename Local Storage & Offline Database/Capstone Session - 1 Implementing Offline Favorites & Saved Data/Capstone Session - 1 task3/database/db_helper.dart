import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../models/expense.dart';
import '../models/favorite_item.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  static const String _databaseName = 'expense_tracker.db';
  static const int _databaseVersion = 3;

  Future<Database> get database async {
    if (_database != null && _database!.isOpen) {
      return _database!;
    }

    _database = await _initDatabase();
    return _database!;
  }

  // Initialize database
  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _databaseName);

    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  // Create tables for a new database
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE expenses (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        amount REAL NOT NULL,
        category TEXT NOT NULL,
        date TEXT NOT NULL,
        note TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE categories (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL UNIQUE
      )
    ''');

    await _createFavoritesTable(db);

    await _insertDefaultCategories(db);
  }

  // Upgrade existing database
  Future<void> _onUpgrade(
      Database db,
      int oldVersion,
      int newVersion,
      ) async {
    if (oldVersion < 2) {
      await db.execute('''
        CREATE TABLE IF NOT EXISTS categories (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT NOT NULL UNIQUE
        )
      ''');

      await _insertDefaultCategories(db);
    }

    if (oldVersion < 3) {
      await _createFavoritesTable(db);
    }
  }

  // Create favorites table
  Future<void> _createFavoritesTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS favorites (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        expense_id INTEGER NOT NULL UNIQUE,
        title TEXT NOT NULL,
        amount REAL NOT NULL,
        category TEXT NOT NULL,
        saved_on TEXT NOT NULL
      )
    ''');
  }

  // Insert default categories
  Future<void> _insertDefaultCategories(Database db) async {
    final categories = ['Food', 'Travel', 'Bills'];

    for (final category in categories) {
      await db.insert(
        'categories',
        {'name': category},
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }
  }

  // ---------------- EXPENSE METHODS ----------------

  Future<int> insertExpense(Expense expense) async {
    final db = await database;

    return await db.insert(
      'expenses',
      expense.toMap(),
    );
  }

  Future<int> insertExpenseWithId(Expense expense) async {
    final db = await database;

    return await db.insert(
      'expenses',
      expense.toMap(),
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  Future<List<Expense>> getExpenses({
    String category = 'All',
  }) async {
    final db = await database;

    final List<Map<String, dynamic>> maps;

    if (category == 'All') {
      maps = await db.query(
        'expenses',
        orderBy: 'date DESC, id DESC',
      );
    } else {
      maps = await db.query(
        'expenses',
        where: 'category = ?',
        whereArgs: [category],
        orderBy: 'date DESC, id DESC',
      );
    }

    return maps.map((map) => Expense.fromMap(map)).toList();
  }

  Future<Expense?> getExpenseById(int id) async {
    final db = await database;

    final result = await db.query(
      'expenses',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (result.isEmpty) return null;

    return Expense.fromMap(result.first);
  }

  Future<int> updateExpense(Expense expense) async {
    final db = await database;

    return await db.update(
      'expenses',
      expense.toMap(),
      where: 'id = ?',
      whereArgs: [expense.id],
    );
  }

  Future<int> deleteExpense(int id) async {
    final db = await database;

    return await db.delete(
      'expenses',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ---------------- FAVORITE METHODS ----------------

  // Add favorite
  Future<int> addFavorite(FavoriteItem favorite) async {
    final db = await database;

    return await db.insert(
      'favorites',
      favorite.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Remove favorite using expense ID
  Future<int> removeFavorite(int expenseId) async {
    final db = await database;

    return await db.delete(
      'favorites',
      where: 'expense_id = ?',
      whereArgs: [expenseId],
    );
  }

  // Get all favorites
  Future<List<FavoriteItem>> getFavorites() async {
    final db = await database;

    final result = await db.query(
      'favorites',
      orderBy: 'saved_on DESC',
    );

    return result.map((map) => FavoriteItem.fromMap(map)).toList();
  }

  // Get all table names
  Future<List<String>> getTables() async {
    final db = await database;

    final result = await db.rawQuery('''
      SELECT name
      FROM sqlite_master
      WHERE type = 'table'
      AND name NOT LIKE 'sqlite_%'
      ORDER BY name
    ''');

    return result.map((row) => row['name'] as String).toList();
  }

  // Reset database (deletes all existing data)
  Future<void> resetDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _databaseName);

    if (_database != null && _database!.isOpen) {
      await _database!.close();
      _database = null;
    }

    await deleteDatabase(path);

    _database = await _initDatabase();
  }

  // Close database
  Future<void> closeDatabase() async {
    if (_database != null && _database!.isOpen) {
      await _database!.close();
      _database = null;
    }
  }
}
