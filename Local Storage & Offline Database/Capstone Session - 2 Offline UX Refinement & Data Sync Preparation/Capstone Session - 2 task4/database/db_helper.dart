import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/expense.dart';
import '../models/favorite_item.dart';

class DatabaseHelper {
  DatabaseHelper._privateConstructor();

  static final DatabaseHelper instance =
  DatabaseHelper._privateConstructor();

  static const String _databaseName = 'expense_tracker.db';
  static const int _databaseVersion = 4;

  static Database? _database;

  // GET DATABASE
  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();
    return _database!;
  }

  // INITIALIZE DATABASE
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

  // CREATE TABLES
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE expenses (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        amount REAL NOT NULL,
        category TEXT NOT NULL,
        date TEXT NOT NULL,
        note TEXT,
        synced INTEGER NOT NULL DEFAULT 0,
        updated_at TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE categories (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE favorites (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        expense_id INTEGER UNIQUE,
        title TEXT NOT NULL,
        amount REAL NOT NULL,
        category TEXT NOT NULL,
        saved_on TEXT NOT NULL
      )
    ''');

    await _insertDefaultCategories(db);
  }

  // INSERT DEFAULT CATEGORIES
  Future<void> _insertDefaultCategories(Database db) async {
    await db.insert('categories', {'name': 'Food'});
    await db.insert('categories', {'name': 'Travel'});
    await db.insert('categories', {'name': 'Bills'});
  }

  // DATABASE MIGRATION
  Future<void> _onUpgrade(
      Database db,
      int oldVersion,
      int newVersion,
      ) async {
    if (oldVersion < 2) {
      await db.execute('''
        CREATE TABLE categories (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT NOT NULL
        )
      ''');

      await _insertDefaultCategories(db);
    }

    if (oldVersion < 3) {
      await db.execute('''
        CREATE TABLE favorites (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          expense_id INTEGER UNIQUE,
          title TEXT NOT NULL,
          amount REAL NOT NULL,
          category TEXT NOT NULL,
          saved_on TEXT NOT NULL
        )
      ''');
    }

    if (oldVersion < 4) {
      await db.execute('''
        ALTER TABLE expenses
        ADD COLUMN synced INTEGER NOT NULL DEFAULT 0
      ''');

      await db.execute('''
        ALTER TABLE expenses
        ADD COLUMN updated_at TEXT
      ''');
    }
  }

  // INSERT NEW EXPENSE
  Future<int> insertExpense(Expense expense) async {
    final db = await database;

    final data = expense.toMap();

    data.remove('id');
    data['synced'] = 0;
    data['updated_at'] = DateTime.now().toIso8601String();

    return await db.insert('expenses', data);
  }

  // INSERT EXPENSE WITH EXISTING ID (UNDO)
  Future<int> insertExpenseWithId(Expense expense) async {
    final db = await database;

    final data = expense.toMap();

    data['synced'] = 0;
    data['updated_at'] = DateTime.now().toIso8601String();

    return await db.insert('expenses', data);
  }

  // GET EXPENSES
  Future<List<Expense>> getExpenses({
    String category = 'All',
  }) async {
    final db = await database;

    final List<Map<String, dynamic>> result;

    if (category == 'All') {
      result = await db.query(
        'expenses',
        orderBy: 'id DESC',
      );
    } else {
      result = await db.query(
        'expenses',
        where: 'category = ?',
        whereArgs: [category],
        orderBy: 'id DESC',
      );
    }

    return result.map((map) => Expense.fromMap(map)).toList();
  }

  // GET EXPENSE BY ID
  Future<Expense?> getExpenseById(int id) async {
    final db = await database;

    final result = await db.query(
      'expenses',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (result.isEmpty) {
      return null;
    }

    return Expense.fromMap(result.first);
  }

  // UPDATE EXPENSE
  Future<int> updateExpense(Expense expense) async {
    final db = await database;

    final data = expense.toMap();

    data.remove('id');
    data['synced'] = 0;
    data['updated_at'] = DateTime.now().toIso8601String();

    return await db.update(
      'expenses',
      data,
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

  // ADD FAVORITE
  Future<int> addFavorite(FavoriteItem favorite) async {
    final db = await database;

    return await db.insert(
      'favorites',
      favorite.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // REMOVE FAVORITE
  Future<int> removeFavorite(int expenseId) async {
    final db = await database;

    return await db.delete(
      'favorites',
      where: 'expense_id = ?',
      whereArgs: [expenseId],
    );
  }

  // GET FAVORITES
  Future<List<FavoriteItem>> getFavorites() async {
    final db = await database;

    final result = await db.query(
      'favorites',
      orderBy: 'id DESC',
    );

    return result.map((map) => FavoriteItem.fromMap(map)).toList();
  }

  // GET PENDING SYNC COUNT
  Future<int> getPendingSyncCount() async {
    final db = await database;

    final result = await db.rawQuery(
      'SELECT COUNT(*) FROM expenses WHERE synced = ?',
      [0],
    );

    return Sqflite.firstIntValue(result) ?? 0;
  }

  // SIMULATE SYNC
  Future<int> simulateSync() async {
    final db = await database;

    return await db.update(
      'expenses',
      {'synced': 1},
      where: 'synced = ?',
      whereArgs: [0],
    );
  }

  // GET TABLE NAMES
  Future<List<String>> getTables() async {
    final db = await database;

    final result = await db.rawQuery('''
      SELECT name
      FROM sqlite_master
      WHERE type = 'table'
      AND name NOT LIKE 'sqlite_%'
    ''');

    return result.map((table) => table['name'] as String).toList();
  }

  // GET DATABASE SCHEMA
  Future<Map<String, List<Map<String, dynamic>>>>
  getDatabaseSchema() async {
    final db = await database;

    final tableNames = await getTables();

    final Map<String, List<Map<String, dynamic>>> schema = {};

    for (final tableName in tableNames) {
      final columns = await db.rawQuery(
        'PRAGMA table_info("$tableName")',
      );

      schema[tableName] = columns;
    }

    return schema;
  }

  // CLOSE DATABASE
  Future<void> closeDatabase() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }

  // RESET DATABASE
  Future<void> resetDatabase() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _databaseName);

    await deleteDatabase(path);

    _database = await _initDatabase();
  }
}
