import 'dart:async';
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../models/computer.dart';

class DBHelper {
  static const _dbName = 'computers.db';
  static const _dbVersion = 1;
  static const table = 'computers';

  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  // ✅ Usar getDatabasesPath() (propio de sqflite) en lugar de path_provider
  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath(); // <-- ruta segura Android/iOS
    final path = p.join(dbPath, _dbName);
    return openDatabase(path, version: _dbVersion, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $table(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        tipo TEXT NOT NULL,
        marca TEXT NOT NULL,
        cpu TEXT NOT NULL,
        ram TEXT NOT NULL,
        hdd TEXT NOT NULL
      )
    ''');

    // Seed inicial
    final seeds = [
      Computer(
        tipo: 'Escritorio',
        marca: 'Lenovo',
        cpu: 'i7',
        ram: '16 GB',
        hdd: '1 TB',
      ),
      Computer(
        tipo: 'Laptop',
        marca: 'Acer',
        cpu: 'i5',
        ram: '16 GB',
        hdd: '500 GB',
      ),
      Computer(
        tipo: 'Escritorio',
        marca: 'Asus',
        cpu: 'i7',
        ram: '32 GB',
        hdd: '1 TB',
      ),
      Computer(
        tipo: 'Escritorio',
        marca: 'iMac',
        cpu: 'M4',
        ram: '32 GB',
        hdd: '2 TB',
      ),
    ];
    for (final c in seeds) {
      await db.insert(table, c.toMap());
    }
  }

  // CRUD
  Future<int> insert(Computer c) async {
    final db = await database;
    return db.insert(table, c.toMap());
  }

  Future<List<Computer>> getAll({String? filtro}) async {
    final db = await database;
    List<Map<String, dynamic>> maps;
    if (filtro != null && filtro.trim().isNotEmpty) {
      final q = '%${filtro.trim()}%';
      maps = await db.query(
        table,
        where:
            'tipo LIKE ? OR marca LIKE ? OR cpu LIKE ? OR ram LIKE ? OR hdd LIKE ?',
        whereArgs: [q, q, q, q, q],
        orderBy: 'id DESC',
      );
    } else {
      maps = await db.query(table, orderBy: 'id DESC');
    }
    return maps.map((e) => Computer.fromMap(e)).toList();
  }

  Future<int> update(Computer c) async {
    final db = await database;
    return db.update(table, c.toMap(), where: 'id = ?', whereArgs: [c.id]);
  }

  Future<int> delete(int id) async {
    final db = await database;
    return db.delete(table, where: 'id = ?', whereArgs: [id]);
  }
}
