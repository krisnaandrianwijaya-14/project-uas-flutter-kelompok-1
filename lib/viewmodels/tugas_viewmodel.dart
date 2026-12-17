import 'package:flutter/material.dart';
import '../data/models/mata_kuliah_model.dart';
import '../data/models/tugas_model.dart';
import '../data/repositories/tugas_repository.dart';

class TugasViewModel extends ChangeNotifier {
  final TugasRepository _repository;

  TugasViewModel({TugasRepository? repository})
      : _repository = repository ?? TugasRepository();

  bool _isLoading = false;
  String? _errorMessage;
  List<TugasModel> _listTugas = [];
  List<MataKuliahModel> _daftarMataKuliah = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<TugasModel> get listTugas => _listTugas;
  List<TugasModel> get daftarTugas => _listTugas;
  List<MataKuliahModel> get daftarMataKuliah => _daftarMataKuliah;

  Color warnaMataKuliah(int mataKuliahId) {
    for (final mk in _daftarMataKuliah) {
      if (mk.id == mataKuliahId) return mk.warna;
    }
    return const Color(0xFF5E4FA2);
  }

  Future<void> loadAllData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _daftarMataKuliah = await _repository.getAllMataKuliah();
      _listTugas = await _repository.getAllTugas();
    } catch (e) {
      _errorMessage = 'Gagal memuat data: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> tambahTugas(TugasModel tugasBaru) async {
    try {
      _errorMessage = null;
      await _repository.insertTugas(tugasBaru);
      await loadAllData();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal menyimpan tugas: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateTugas(TugasModel tugasBaru) async {
    try {
      _errorMessage = null;
      await _repository.updateTugas(tugasBaru);
      await loadAllData();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal memperbarui tugas: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> hapusTugas(int id) async {
    try {
      _errorMessage = null;
      await _repository.deleteTugas(id);
      await loadAllData();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal menghapus tugas: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> tambahMataKuliah(MataKuliahModel mkBaru) async {
    try {
      _errorMessage = null;
      await _repository.insertMataKuliah(mkBaru);
      await loadAllData();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal menambah mata kuliah: $e';
      notifyListeners();
      return false;
    }
  }

  Future<String?> hapusMataKuliah(int id) async {
    try {
      _errorMessage = null;
      await _repository.deleteMataKuliah(id);
      await loadAllData();
      return null;
    } catch (e) {
      final rawError = e.toString();
      if (rawError.contains('FOREIGN KEY constraint failed') ||
          rawError.contains('SQLITE_CONSTRAINT')) {
        return 'Mata kuliah tidak dapat dihapus karena masih memiliki tugas aktif.';
      }
      return rawError.replaceAll('Exception: ', '');
    }
  }
}