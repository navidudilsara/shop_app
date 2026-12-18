import 'package:sqflite/sqflite.dart' as sql;
import 'package:path/path.dart' as path;
import 'package:sqflite/sqlite_api.dart';

class ShopDatabase {

  Database? _db;

  Future<Database> get database async {
    if (_db != null) {
      return _db!;
    }
    final dbPath = await sql.getDatabasesPath();
    _db = await sql.openDatabase(
      path.join(dbPath, 'shop.db'),
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE items(id TEXT PRIMARY KEY, imagePath TEXT, name TEXT, priceModel TEXT, category TEXT)',
        );
      },
      version: 1,
    );
    return _db!;
  }
}