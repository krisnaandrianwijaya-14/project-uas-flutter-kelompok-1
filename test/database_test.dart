import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:project_uas_flutter_kelompok_1/data/database_helper.dart';
import 'package:project_uas_flutter_kelompok_1/data/models/mata_kuliah_model.dart';
import 'package:project_uas_flutter_kelompok_1/data/models/tugas_model.dart';
import 'package:project_uas_flutter_kelompok_1/data/repositories/tugas_repository.dart';

void main() {
  // Inisialisasi SQLite FFI agar bisa jalan di VM testing tanpa emulator
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  late DatabaseHelper dbHelper;
  late TugasRepository repository;

  setUp(() async {
    dbHelper = DatabaseHelper.instance;
    await dbHelper.initTestDatabase();
    repository = TugasRepository(dbHelper: dbHelper);
  });

  tearDown(() async {
    await dbHelper.close();
  });

  test('Aturan Bisnis: Tugas lewat tenggat dan belum selesai berstatus Terlambat', () {
    final tugasTelat = TugasModel(
      mataKuliahId: 1,
      judul: 'Laporan Praktikum',
      deadline: DateTime.now().subtract(const Duration(days: 1)),
      isSelesai: false,
    );

    final tugasSelesai = TugasModel(
      mataKuliahId: 1,
      judul: 'Laporan Praktikum',
      deadline: DateTime.now().subtract(const Duration(days: 1)),
      isSelesai: true,
    );

    expect(tugasTelat.isTerlambat, isTrue);
    expect(tugasTelat.statusLabel, 'Terlambat');
    expect(tugasSelesai.isTerlambat, isFalse);
    expect(tugasSelesai.statusLabel, 'Selesai');
  });

  test('Insert dan Read mata kuliah beserta tugas dengan relasi JOIN', () async {
    final mkId = await repository.insertMataKuliah(
      MataKuliahModel(
        kodeMk: 'TRPL302',
        namaMk: 'Pemrograman Perangkat Bergerak',
        dosen: 'Dosen Pengampu',
        sks: 3,
      ),
    );
    expect(mkId, greaterThan(0));

    final deadline = DateTime(2026, 12, 20, 23, 59);
    final tugasId = await repository.insertTugas(
      TugasModel(
        mataKuliahId: mkId,
        judul: 'Laporan Proyek Flutter Offline',
        deskripsi: 'Implementasi SQLite dan MVVM',
        deadline: deadline,
        isSelesai: false,
      ),
    );
    expect(tugasId, greaterThan(0));

    final daftarTugas = await repository.getAllTugas();
    expect(daftarTugas.length, 1);
    expect(daftarTugas.first.judul, 'Laporan Proyek Flutter Offline');
    expect(daftarTugas.first.namaMataKuliah, 'Pemrograman Perangkat Bergerak');
    expect(daftarTugas.first.isSelesai, false);
  });

  test('Update status tugas dan Delete tugas berhasil dijalankan', () async {
    final mkId = await repository.insertMataKuliah(
      MataKuliahModel(kodeMk: 'TRPL305', namaMk: 'Basis Data Lanjut'),
    );

    final tugasId = await repository.insertTugas(
      TugasModel(
        mataKuliahId: mkId,
        judul: 'Normalisasi Tabel',
        deadline: DateTime(2026, 12, 15),
      ),
    );

    // Update status menjadi selesai tanpa copyWith
    final tugasAwal = (await repository.getAllTugas()).first;
    await repository.updateTugas(
      TugasModel(
        id: tugasAwal.id,
        mataKuliahId: tugasAwal.mataKuliahId,
        judul: tugasAwal.judul,
        deskripsi: tugasAwal.deskripsi,
        deadline: tugasAwal.deadline,
        isSelesai: true,
      ),
    );

    final tugasTerupdate = (await repository.getAllTugas()).first;
    expect(tugasTerupdate.isSelesai, true);

    // Hapus tugas
    await repository.deleteTugas(tugasId);
    final daftarKosong = await repository.getAllTugas();
    expect(daftarKosong, isEmpty);
  });

  test('Integritas Relasi: Mata kuliah tidak bisa dihapus jika masih ada tugas', () async {
    final mkId = await repository.insertMataKuliah(
      MataKuliahModel(kodeMk: 'TRPL308', namaMk: 'Rekayasa Perangkat Lunak'),
    );

    await repository.insertTugas(
      TugasModel(
        mataKuliahId: mkId,
        judul: 'Diagram Use Case',
        deadline: DateTime(2026, 12, 18),
      ),
    );

    expect(
      () async => await repository.deleteMataKuliah(mkId),
      throwsException,
    );
  });
}