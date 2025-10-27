import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/currency.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  Future<Database> initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'currency_app.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
CREATE TABLE currencies(
id INTEGER PRIMARY KEY AUTOINCREMENT,
code TEXT NOT NULL UNIQUE,
name TEXT NOT NULL,
symbol TEXT,
country TEXT,
exchange_rate REAL,
is_crypto INTEGER,
created_at TEXT
)
''');
      },
    );
  }

  // CRUD
  Future<int> insertCurrency(Currency c) async {
    final db = await database;
    final id = await db.insert(
      'currencies',
      c.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    print('Inserted currency with id: $id'); //
    return id;
  }

  Future<int> updateCurrency(Currency c) async {
    final db = await database;
    return await db.update(
      'currencies',
      c.toMap(),
      where: 'id = ?',
      whereArgs: [c.id],
    );
  }

  Future<int> deleteCurrency(int id) async {
    final db = await database;
    return await db.delete('currencies', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Currency>> getAllCurrencies() async {
    final db = await database;
    final maps = await db.query('currencies', orderBy: 'code ASC');
    return maps.map((m) => Currency.fromMap(m)).toList();
  }
}
