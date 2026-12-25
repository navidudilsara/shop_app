import 'package:sqflite/sqflite.dart' as sql;
import 'package:path/path.dart' as path;

class ShopDatabase {
  sql.Database? _db;

  Future<sql.Database> get database async {
    if (_db != null) {
      return _db!;
    }
    final dbPath = await sql.getDatabasesPath();
    _db = await sql.openDatabase(
      path.join(dbPath, 'shop.db'),
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: (db, version) async {
        await db.execute(
          'CREATE TABLE items(id TEXT PRIMARY KEY, imagePath TEXT NOT NULL, name TEXT NOT NULL, priceModel TEXT NOT NULL, category TEXT NOT NULL)',
        );
        await db.execute(
          'CREATE TABLE stock(stockId TEXT PRIMARY KEY, itemId TEXT NOT NULL, quantity INTEGER NOT NULL, wholesalePrice INTEGER NOT NULL, retailPrice INTEGER NOT NULL, receivedDate TEXT NOT NULL, expireDate TEXT NOT NULL, FOREIGN KEY (itemId) REFERENCES items(id) ON DELETE CASCADE)',
        );
      },
      version: 1,
    );
    return _db!;
  }
}
