import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _database;

  // Get database
  static Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    String path = join(
      await getDatabasesPath(),
      'food_bookmarks.db',
    );

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE bookmarks (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT UNIQUE,
            price REAL,
            description TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE orders (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            item_name TEXT,
            quantity INTEGER
          )
        ''');
      },
    );

    return _database!;
  }

  // Add bookmark
  static Future<int> addBookmark(
      Map<String, dynamic> food,
      ) async {
    final db = await database;

    return await db.insert(
      'bookmarks',
      {
        'name': food['name'],
        'price': food['price'],
        'description': food['description'],
      },
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  // Check bookmark
  static Future<bool> isBookmarked(String name) async {
    final db = await database;

    final result = await db.query(
      'bookmarks',
      where: 'name = ?',
      whereArgs: [name],
    );

    return result.isNotEmpty;
  }

  // Remove bookmark using name
  static Future<int> removeBookmark(String name) async {
    final db = await database;

    return await db.delete(
      'bookmarks',
      where: 'name = ?',
      whereArgs: [name],
    );
  }

  // Get all bookmarks
  static Future<List<Map<String, dynamic>>> getBookmarks() async {
    final db = await database;

    return await db.query(
      'bookmarks',
      orderBy: 'id DESC',
    );
  }

  // Delete bookmark using ID
  static Future<int> deleteBookmark(int id) async {
    final db = await database;

    return await db.delete(
      'bookmarks',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Insert order
  static Future<int> insertOrder(
      String itemName,
      int quantity,
      ) async {
    final db = await database;

    return await db.insert(
      'orders',
      {
        'item_name': itemName,
        'quantity': quantity,
      },
    );
  }

  // Get all orders
  static Future<List<Map<String, dynamic>>> getOrders() async {
    final db = await database;

    return await db.query(
      'orders',
      orderBy: 'id DESC',
    );
  }

  // Delete order
  static Future<int> deleteOrder(int id) async {
    final db = await database;

    return await db.delete(
      'orders',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
