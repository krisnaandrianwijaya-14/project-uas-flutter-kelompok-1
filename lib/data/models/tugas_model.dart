class TugasModel {
  final int? id;
  final int mataKuliahId;
  final String judul;
  final String? deskripsi;
  final DateTime deadline;
  final bool isSelesai;
  final String? namaMataKuliah;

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

  // --- INI DIA "PENERJEMAH" UNTUK UI PUTRI ---
  String get statusLabel {
    if (isSelesai) return 'Selesai';
    if (deadline.isBefore(DateTime.now())) return 'Terlambat';
    return 'Belum Selesai';
  }

  bool get isTerlambat => !isSelesai && deadline.isBefore(DateTime.now());

  String get tanggalSingkat {
    const bulan = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    return '${deadline.day} ${bulan[deadline.month - 1]}';
  }

  String get jamSingkat =>
      '${deadline.hour.toString().padLeft(2, '0')}.${deadline.minute.toString().padLeft(2, '0')}';

  // Mengakali pemanggilan mataKuliah di UI
  String get mataKuliah => namaMataKuliah ?? 'Umum';
}
