import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase({String? customPath}) async {
    final String path;
    if (customPath != null) {
      path = customPath;
    } else {
      final dbPath = await getDatabasesPath();
      path = join(dbPath, 'pengelola_tugas_kuliah.db');
    }

    return await openDatabase(
      path,
      version: 1,
      onConfigure: (db) async {
        // Wajib diaktifkan agar SQLite menegakkan aturan FOREIGN KEY
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _onCreate,
    );
  }

  // Dipakai khusus saat menjalankan unit test (flutter test)
  Future<Database> initTestDatabase() async {
    await close();
    _database = await _initDatabase(customPath: inMemoryDatabasePath);
    return _database!;
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE mata_kuliah (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        kode_mk TEXT NOT NULL,
        nama_mk TEXT NOT NULL,
        dosen TEXT,
        sks INTEGER,
        warna_hex INTEGER NOT NULL DEFAULT 4284370850
      )
    ''');

    await db.execute('''
      CREATE TABLE tugas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        mata_kuliah_id INTEGER NOT NULL,
        judul TEXT NOT NULL,
        deskripsi TEXT,
        deadline TEXT NOT NULL,
        is_selesai INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (mata_kuliah_id) REFERENCES mata_kuliah (id) ON DELETE RESTRICT
      )
    ''');

    await db.insert('mata_kuliah', {
      'kode_mk': 'DKV 231',
      'nama_mk': 'Desain Interaksi',
      'warna_hex': 0xFF5E4FA2,
    });
    await db.insert('mata_kuliah', {
      'kode_mk': 'IF 204',
      'nama_mk': 'Pemrograman Web',
      'warna_hex': 0xFF4C78A8,
    });
    await db.insert('mata_kuliah', {
      'kode_mk': 'ST 210',
      'nama_mk': 'Statistika',
      'warna_hex': 0xFFC88A4B,
    });
  }

  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }
}