import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/item.dart';

class DatabaseValidationException implements Exception {
  final String message;
  DatabaseValidationException(this.message);

  @override
  String toString() => message;
}

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'inventory_database.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE items(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        itemCode TEXT UNIQUE NOT NULL,
        itemName TEXT NOT NULL,
        itemBrand TEXT,
        quantity INTEGER NOT NULL,
        entryDate INTEGER NOT NULL,
        exitDate INTEGER,
        itemStatus TEXT NOT NULL,
        description TEXT
      )
    ''');
  }

  void _validateItem(Item item) {
    if (item.quantity < 0) {
      throw DatabaseValidationException('Jumlah barang tidak boleh negatif.');
    }

    if (item.exitDate != null && item.exitDate!.isBefore(item.entryDate)) {
      throw DatabaseValidationException(
        'Tanggal keluar harus pada atau setelah tanggal masuk.',
      );
    }
  }

  Future<int> insertItem(Item item) async {
    _validateItem(item);

    final db = await database;
    try {
      return await db.insert(
        'items',
        item.toMap(),
        conflictAlgorithm: ConflictAlgorithm.fail,
      );
    } on DatabaseException catch (e) {
      if (e.isUniqueConstraintError()) {
        throw DatabaseValidationException(
          'Kode Barang "${item.itemCode}" sudah digunakan.',
        );
      }
      rethrow;
    }
  }

  Future<List<Item>> getItems() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'items',
      orderBy: 'itemName ASC',
    );

    return List.generate(maps.length, (i) {
      return Item.fromMap(maps[i]);
    });
  }

  Future<int> updateItem(Item item) async {
    _validateItem(item);

    final db = await database;
    try {
      return await db.update(
        'items',
        item.toMap(),
        where: 'id = ?',
        whereArgs: [item.id],
        conflictAlgorithm: ConflictAlgorithm.fail,
      );
    } on DatabaseException catch (e) {
      if (e.isUniqueConstraintError()) {
        throw DatabaseValidationException(
          'Kode Barang "${item.itemCode}" sudah digunakan oleh item lain.',
        );
      }
      rethrow;
    }
  }

  Future<int> deleteItem(int id) async {
    final db = await database;
    return await db.delete('items', where: 'id = ?', whereArgs: [id]);
  }
}
