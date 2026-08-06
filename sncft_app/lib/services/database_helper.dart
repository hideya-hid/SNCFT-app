import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'sncft_users.db');

    return await openDatabase(
      path,
      version: 2,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');
    await _createFavoritesTables(db);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await _createFavoritesTables(db);
    }
  }

  Future<void> _createFavoritesTables(Database db) async {
    await db.execute('''
      CREATE TABLE favorite_stations (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        name TEXT NOT NULL,
        name_ar TEXT NOT NULL,
        line TEXT NOT NULL,
        FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE
      )
    ''');
    await db.execute('''
      CREATE TABLE favorite_trains (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        train_id TEXT NOT NULL,
        route TEXT NOT NULL,
        dep TEXT NOT NULL,
        arr TEXT NOT NULL,
        FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE
      )
    ''');
  }


  // FAVORITES: Stations
  Future<List<Map<String, dynamic>>> getFavoriteStations(int userId) async {
    final db = await database;
    return await db.query(
      'favorite_stations',
      where: 'user_id = ?',
      whereArgs: [userId],
    );
  }

  Future<int> insertFavoriteStation(
      int userId, String name, String nameAr, String line) async {
    final db = await database;
    return await db.insert('favorite_stations', {
      'user_id': userId,
      'name': name,
      'name_ar': nameAr,
      'line': line,
    });
  }

  Future<int> deleteFavoriteStation(int userId, String name) async {
    final db = await database;
    return await db.delete(
      'favorite_stations',
      where: 'user_id = ? AND name = ?',
      whereArgs: [userId, name],
    );
  }

  Future<bool> isFavoriteStation(int userId, String name) async {
    final db = await database;
    final results = await db.query(
      'favorite_stations',
      where: 'user_id = ? AND name = ?',
      whereArgs: [userId, name],
    );
    return results.isNotEmpty;
  }

  // FAVORITES: Trains
  Future<List<Map<String, dynamic>>> getFavoriteTrains(int userId) async {
    final db = await database;
    return await db.query(
      'favorite_trains',
      where: 'user_id = ?',
      whereArgs: [userId],
    );
  }

  Future<int> insertFavoriteTrain(
      int userId, String trainId, String route, String dep, String arr) async {
    final db = await database;
    return await db.insert('favorite_trains', {
      'user_id': userId,
      'train_id': trainId,
      'route': route,
      'dep': dep,
      'arr': arr,
    });
  }

  Future<int> deleteFavoriteTrain(int userId, String trainId) async {
    final db = await database;
    return await db.delete(
      'favorite_trains',
      where: 'user_id = ? AND train_id = ?',
      whereArgs: [userId, trainId],
    );
  }

  Future<bool> isFavoriteTrain(int userId, String trainId) async {
    final db = await database;
    final results = await db.query(
      'favorite_trains',
      where: 'user_id = ? AND train_id = ?',
      whereArgs: [userId, trainId],
    );
    return results.isNotEmpty;
  }

  // Close the database
  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}
