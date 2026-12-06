import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await initDatabase();
    return _database!;
  }

  static Future<Database> initDatabase() async {
    String path = join(
      await getDatabasesPath(),
      'orders.db',
    );

    return await openDatabase(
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

  // Fetch all orders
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
