class TugasModel {
  final int? id;
  final int mataKuliahId;
  final String judul;
  final String? deskripsi;
  final DateTime deadline;
  final bool isSelesai;
  final String? namaMataKuliah; // Diisi otomatis saat query JOIN

  TugasModel({
    this.id,
    required this.mataKuliahId,
    required this.judul,
    this.deskripsi,
    required this.deadline,
    this.isSelesai = false,
    this.namaMataKuliah,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'mata_kuliah_id': mataKuliahId,
      'judul': judul,
      'deskripsi': deskripsi,
      'deadline': deadline.toIso8601String(),
      'is_selesai': isSelesai ? 1 : 0,
    };
  }

  factory TugasModel.fromMap(Map<String, dynamic> map) {
    return TugasModel(
      id: map['id'] as int?,
      mataKuliahId: map['mata_kuliah_id'] as int,
      judul: map['judul'] as String,
      deskripsi: map['deskripsi'] as String?,
      deadline: DateTime.parse(map['deadline'] as String),
      isSelesai: (map['is_selesai'] as int) == 1,
      namaMataKuliah: map['nama_mk'] as String?,
    );
  }

  TugasModel copyWith({
    int? id,
    int? mataKuliahId,
    String? judul,
    String? deskripsi,
    DateTime? deadline,
    bool? isSelesai,
    String? namaMataKuliah,
  }) {
    return TugasModel(
      id: id ?? this.id,
      mataKuliahId: mataKuliahId ?? this.mataKuliahId,
      judul: judul ?? this.judul,
      deskripsi: deskripsi ?? this.deskripsi,
      deadline: deadline ?? this.deadline,
      isSelesai: isSelesai ?? this.isSelesai,
      namaMataKuliah: namaMataKuliah ?? this.namaMataKuliah,
    );
  }
}