import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import 'notice.dart';

class NoticeDB {
  static Database? _database;

  // Open or create database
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

  // Save notices for a selected tower
  static Future<void> saveTower(
      int userId,
      List<Notice> notices,
      ) async {
    final db = await database;

    // Save current date and time
    final savedAt = DateTime.now().toIso8601String();

    await db.transaction((txn) async {
      // Delete old notices for this tower only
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
            'saved_at': savedAt,
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    });
  }

  // Load saved notices for a tower
  static Future<List<Notice>> loadTower(int userId) async {
    final db = await database;

    final List<Map<String, dynamic>> rows =
    await db.query(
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
        savedAt: DateTime.parse(
          row['saved_at'] as String,
        ),
      );
    }).toList();
  }

  // Get last synced date for a tower
  static Future<DateTime?> getLastSynced(int userId) async {
    final db = await database;

    final List<Map<String, dynamic>> rows =
    await db.query(
      'notices',
      columns: ['saved_at'],
      where: 'user_id = ?',
      whereArgs: [userId],
      orderBy: 'saved_at DESC',
      limit: 1,
    );

    if (rows.isEmpty) {
      return null;
    }

    return DateTime.parse(
      rows.first['saved_at'] as String,
    );
  }

  // Get total number of saved notices for a tower
  static Future<int> getTowerCount(int userId) async {
    final db = await database;

    final result = await db.rawQuery(
      'SELECT COUNT(*) FROM notices WHERE user_id = ?',
      [userId],
    );

    return Sqflite.firstIntValue(result) ?? 0;
  }
}
