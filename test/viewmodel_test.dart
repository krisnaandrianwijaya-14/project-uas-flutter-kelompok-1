// test/viewmodel_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:project_uas_flutter_kelompok_1/models/tugas_model.dart';
import 'package:project_uas_flutter_kelompok_1/viewmodels/tugas_viewmodel.dart';

void main() {
  group('Test Logika Overdue (Tugas Telat)', () {
    final viewModel = TugasViewModel();

    test('Tugas harus Overdue jika tanggal sudah lewat dan belum selesai', () {
      final tugasTelat = TugasModel(
        judul: "Tugas Telat",
        mataKuliah: "Test",
        deadline: DateTime(2020, 1, 1), // Tanggal masa lalu
        isSelesai: false,
      );
      expect(viewModel.cekOverdue(tugasTelat), true);
    });

    test('Tugas TIDAK Overdue jika sudah selesai', () {
      final tugasSelesai = TugasModel(
        judul: "Tugas Selesai",
        mataKuliah: "Test",
        deadline: DateTime(2020, 1, 1), // Tanggal masa lalu
        isSelesai: true,
      );
      expect(viewModel.cekOverdue(tugasSelesai), false);
    });

    test('Tugas TIDAK Overdue jika deadline masih di masa depan', () {
      final tugasMasaDepan = TugasModel(
        judul: "Tugas Masa Depan",
        mataKuliah: "Test",
        deadline: DateTime(2030, 1, 1),
        isSelesai: false,
      );
      expect(viewModel.cekOverdue(tugasMasaDepan), false);
    });
  });
}