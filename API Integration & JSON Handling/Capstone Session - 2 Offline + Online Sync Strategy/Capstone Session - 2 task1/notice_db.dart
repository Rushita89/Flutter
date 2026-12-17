import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import 'notice.dart';

class NoticeDB {
  static Database? _database;

  // Open database
  static Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'notices.db');

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE notices (
            id INTEGER PRIMARY KEY,
            user_id INTEGER,
            title TEXT,
            body TEXT,
            saved_at TEXT
          )
        ''');
      },
    );

    return _database!;
  }

  // Delete old tower notices and save new notices
  static Future<void> saveTower(
      int userId,
      List<Notice> notices,
      ) async {
    final db = await database;

    await db.transaction((txn) async {
      // Delete previous notices for this tower
      await txn.delete(
        'notices',
        where: 'user_id = ?',
        whereArgs: [userId],
      );

      // Insert new notices
      for (final notice in notices) {
        await txn.insert(
          'notices',
          {
            'id': notice.id,
            'user_id': userId,
            'title': notice.title,
            'body': notice.body,
            'saved_at': DateTime.now().toIso8601String(),
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    });
  }

  // Load notices for a particular tower
  static Future<List<Notice>> loadTower(int userId) async {
    final db = await database;

    final List<Map<String, dynamic>> rows = await db.query(
      'notices',
      where: 'user_id = ?',
      whereArgs: [userId],
      orderBy: 'id ASC',
    );

    return rows.map((row) {
      return Notice(
        id: row['id'] as int,
        title: row['title'] as String,
        body: row['body'] as String,
      );
    }).toList();
  }
}
