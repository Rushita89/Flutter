import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    String path = join(
      await getDatabasesPath(),
      'food_orders.db',
    );

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE orders (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            item_name TEXT,
            quantity INTEGER
          )
        ''');
      },
    );

    // Check whether table is empty
    final db = _database!;

    final result = await db.rawQuery(
      'SELECT COUNT(*) FROM orders',
    );

    int count = Sqflite.firstIntValue(result) ?? 0;

    // Insert sample records only if empty
    if (count == 0) {
      await db.insert('orders', {
        'item_name': 'Pizza',
        'quantity': 2,
      });

      await db.insert('orders', {
        'item_name': 'Burger',
        'quantity': 1,
      });

      await db.insert('orders', {
        'item_name': 'Pasta',
        'quantity': 3,
      });
    }

    return _database!;
  }

  // Fetch all orders
  static Future<List<Map<String, dynamic>>> getOrders() async {
    final db = await database;

    return await db.query(
      'orders',
      orderBy: 'id DESC',
    );
  }

  // Update quantity
  static Future<int> updateOrder(
      int id,
      int quantity,
      ) async {
    final db = await database;

    return await db.update(
      'orders',
      {'quantity': quantity},
      where: 'id = ?',
      whereArgs: [id],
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
