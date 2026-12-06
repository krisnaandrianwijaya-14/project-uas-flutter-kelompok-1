// lib/models/tugas_model.dart
class TugasModel {
  final int? id;
  final String judul;
  final String mataKuliah;
  final DateTime deadline;
  final bool isSelesai;

  TugasModel({
    this.id,
    required this.judul,
    required this.mataKuliah,
    required this.deadline,
    required this.isSelesai,
  });
}