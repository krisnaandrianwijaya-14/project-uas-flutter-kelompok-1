import 'package:sqflite/sqflite.dart';
import '../database_helper.dart';
import '../models/mata_kuliah_model.dart';
import '../models/tugas_model.dart';

class TugasRepository {
  final DatabaseHelper _dbHelper;

  TugasRepository({DatabaseHelper? dbHelper})
      : _dbHelper = dbHelper ?? DatabaseHelper.instance;

  // ==========================================
  // 1. OPERASI DATA INDUK: MATA KULIAH
  // ==========================================

  Future<int> insertMataKuliah(MataKuliahModel mk) async {
    final db = await _dbHelper.database;
    final map = mk.toMap()..remove('id');
    return await db.insert('mata_kuliah', map);
  }

  Future<List<MataKuliahModel>> getAllMataKuliah() async {
    final db = await _dbHelper.database;
    final List maps = await db.query(
      'mata_kuliah',
      orderBy: 'nama_mk ASC',
    );
    return maps.map((map) => MataKuliahModel.fromMap(map)).toList();
  }

  Future<int> updateMataKuliah(MataKuliahModel mk) async {
    final db = await _dbHelper.database;
    return await db.update(
      'mata_kuliah',
      mk.toMap(),
      where: 'id = ?',
      whereArgs: [mk.id],
    );
  }

  Future<int> deleteMataKuliah(int id) async {
    final db = await _dbHelper.database;
    try {
      return await db.delete(
        'mata_kuliah',
        where: 'id = ?',
        whereArgs: [id],
      );
    } on DatabaseException catch (e) {
      if (e.toString().toLowerCase().contains('foreign key')) {
        throw Exception(
          'Mata kuliah tidak dapat dihapus karena masih memiliki tugas terkait.',
        );
      }
      rethrow;
    }
  }

  // ==========================================
  // 2. OPERASI DATA UTAMA: TUGAS
  // ==========================================

  Future<int> insertTugas(TugasModel tugas) async {
    final db = await _dbHelper.database;
    final map = tugas.toMap()..remove('id');
    return await db.insert('tugas', map);
  }

  Future<List<TugasModel>> getAllTugas() async {
    final db = await _dbHelper.database;
    final List maps = await db.rawQuery('''
      SELECT t.*, mk.nama_mk
      FROM tugas t
      LEFT JOIN mata_kuliah mk ON t.mata_kuliah_id = mk.id
      ORDER BY t.deadline ASC
    ''');
    return maps.map((map) => TugasModel.fromMap(map)).toList();
  }

  Future<List<TugasModel>> getTugasByMataKuliah(int mataKuliahId) async {
    final db = await _dbHelper.database;
    final List maps = await db.rawQuery('''
      SELECT t.*, mk.nama_mk
      FROM tugas t
      LEFT JOIN mata_kuliah mk ON t.mata_kuliah_id = mk.id
      WHERE t.mata_kuliah_id = ?
      ORDER BY t.deadline ASC
    ''', [mataKuliahId]);
    return maps.map((map) => TugasModel.fromMap(map)).toList();
  }

  Future<List<TugasModel>> getTugasByStatus(bool isSelesai) async {
    final db = await _dbHelper.database;
    final List maps = await db.rawQuery('''
      SELECT t.*, mk.nama_mk
      FROM tugas t
      LEFT JOIN mata_kuliah mk ON t.mata_kuliah_id = mk.id
      WHERE t.is_selesai = ?
      ORDER BY t.deadline ASC
    ''', [isSelesai ? 1 : 0]);
    return maps.map((map) => TugasModel.fromMap(map)).toList();
  }

  Future<int> updateTugas(TugasModel tugas) async {
    final db = await _dbHelper.database;
    return await db.update(
      'tugas',
      tugas.toMap(),
      where: 'id = ?',
      whereArgs: [tugas.id],
    );
  }

  Future<int> deleteTugas(int id) async {
    final db = await _dbHelper.database;
    return await db.delete(
      'tugas',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}