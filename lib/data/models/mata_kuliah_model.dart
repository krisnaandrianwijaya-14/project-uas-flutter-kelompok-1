import 'package:flutter/material.dart';

class MataKuliahModel {
  final int? id;
  final String kodeMk;
  final String namaMk;
  final String? dosen;
  final int? sks;
  final int warnaHex; // Menyimpan kode warna (misal: 0xFF5E4FA2)

  MataKuliahModel({
    this.id,
    required this.kodeMk,
    required this.namaMk,
    this.dosen,
    this.sks,
    this.warnaHex = 0xFF5E4FA2,
  });

  Color get warna => Color(warnaHex);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'kode_mk': kodeMk,
      'nama_mk': namaMk,
      'dosen': dosen,
      'sks': sks,
      'warna_hex': warnaHex,
    };
  }

  factory MataKuliahModel.fromMap(Map<String, dynamic> map) {
    return MataKuliahModel(
      id: map['id'] as int?,
      kodeMk: map['kode_mk'] as String,
      namaMk: map['nama_mk'] as String,
      dosen: map['dosen'] as String?,
      sks: map['sks'] as int?,
      warnaHex: (map['warna_hex'] as int?) ?? 0xFF5E4FA2,
    );
  }
}