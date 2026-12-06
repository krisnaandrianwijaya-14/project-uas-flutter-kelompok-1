// lib/viewmodels/tugas_viewmodel.dart
import 'package:flutter/material.dart';
import '../models/tugas_model.dart';

class TugasViewModel extends ChangeNotifier {
  // 1. State Management
  bool _isLoading = false;
  String _errorMessage = '';
  List<TugasModel> _listTugas = [];

  // Getter untuk dibaca oleh UI Putri
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  List<TugasModel> get listTugas => _listTugas;

  // 2. Simulasi Ambil Data (Sementara pakai Data Dummy)
  Future<void> loadTugas() async {
    _isLoading = true;
    notifyListeners(); // Beri tahu UI: "Sedang Loading..."

    try {
      await Future.delayed(const Duration(seconds: 1)); // Pura-pura loading 1 detik
      
      // Nanti ini diganti dengan fungsi dari Bayu (Repository)
      _listTugas = [
        TugasModel(id: 1, judul: "Buat Laporan UAS", mataKuliah: "Pemrograman Mobile", deadline: DateTime(2026, 12, 20), isSelesai: false),
        TugasModel(id: 2, judul: "Kuis Kalkulus", mataKuliah: "Kalkulus", deadline: DateTime(2026, 11, 10), isSelesai: false), // Telat
        TugasModel(id: 3, judul: "Tugas Basis Data", mataKuliah: "Basis Data", deadline: DateTime(2026, 12, 1), isSelesai: true), // Selesai
      ];
      _errorMessage = '';
    } catch (e) {
      _errorMessage = 'Gagal memuat data: $e';
    } finally {
      _isLoading = false;
      notifyListeners(); // Beri tahu UI: "Loading Selesai, data siap ditampilkan!"
    }
  }

  // 3. LOGIKA BISNIS (Aturan Khusus Produk B - Wajib untuk UAS)
  bool cekOverdue(TugasModel tugas) {
    // Ambil tanggal hari ini (jam, menit, detik di-reset ke 0 agar adil)
    final hariIni = DateTime.now();
    final batasWaktu = DateTime(tugas.deadline.year, tugas.deadline.month, tugas.deadline.day);
    final hariIniReset = DateTime(hariIni.year, hariIni.month, hariIni.day);

    // Jika deadline sudah lewat dari hari ini DAN tugas belum selesai
    if (batasWaktu.isBefore(hariIniReset) && !tugas.isSelesai) {
      return true;
    }
    return false;
  }

  // 4. Fungsi CRUD Sementara (Nanti disambung ke Database Bayu)
  void tambahTugas(TugasModel tugasBaru) {
    _listTugas.add(tugasBaru);
    notifyListeners(); // UI akan otomatis terupdate
  }

  void hapusTugas(int id) {
    _listTugas.removeWhere((tugas) => tugas.id == id);
    notifyListeners();
  }

  void toggleStatus(int id) {
    final index = _listTugas.indexWhere((tugas) => tugas.id == id);
    if (index != -1) {
      _listTugas[index] = TugasModel(
        id: _listTugas[index].id,
        judul: _listTugas[index].judul,
        mataKuliah: _listTugas[index].mataKuliah,
        deadline: _listTugas[index].deadline,
        isSelesai: !_listTugas[index].isSelesai, // Balik statusnya
      );
      notifyListeners();
    }
  }
}