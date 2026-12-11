class MataKuliahModel {
  final int? id;
  final String kodeMk;
  final String namaMk;
  final String? dosen;
  final int? sks;

  MataKuliahModel({
    this.id,
    required this.kodeMk,
    required this.namaMk,
    this.dosen,
    this.sks,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'kode_mk': kodeMk,
      'nama_mk': namaMk,
      'dosen': dosen,
      'sks': sks,
    };
  }

  factory MataKuliahModel.fromMap(Map<String, dynamic> map) {
    return MataKuliahModel(
      id: map['id'] as int?,
      kodeMk: map['kode_mk'] as String,
      namaMk: map['nama_mk'] as String,
      dosen: map['dosen'] as String?,
      sks: map['sks'] as int?,
    );
  }

  MataKuliahModel copyWith({
    int? id,
    String? kodeMk,
    String? namaMk,
    String? dosen,
    int? sks,
  }) {
    return MataKuliahModel(
      id: id ?? this.id,
      kodeMk: kodeMk ?? this.kodeMk,
      namaMk: namaMk ?? this.namaMk,
      dosen: dosen ?? this.dosen,
      sks: sks ?? this.sks,
    );
  }
}