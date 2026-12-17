import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/tugas_viewmodel.dart';
import '../data/models/tugas_model.dart';

class TugasFormScreen extends StatefulWidget {
  final TugasModel? tugasEdit;

  const TugasFormScreen({super.key, this.tugasEdit});

  @override
  State<TugasFormScreen> createState() => _TugasFormScreenState();
}

class _TugasFormScreenState extends State<TugasFormScreen> {
  static const Color _plumCalm = Color(0xFF5E4FA2);
  static const Color _bgCalm = Color(0xFFF6F5FA);
  static const Color _inkCalm = Color(0xFF222132);
  static const Color _mutedCalm = Color(0xFF6F6E82);
  static const Color _borderCalm = Color(0xFFE9E7F2);

  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _judulController;

  int? _selectedMataKuliahId;
  DateTime? _selectedDeadline;
  bool _isSelesai = false;

  @override
  void initState() {
    super.initState();
    final edit = widget.tugasEdit;
    // Kosong saat tambah baru, terisi saat mode edit
    _judulController = TextEditingController(text: edit?.judul ?? '');
    _selectedMataKuliahId = edit?.mataKuliahId;
    _selectedDeadline = edit?.deadline; // Kosong (null) saat tambah baru
    _isSelesai = edit?.isSelesai ?? false;
  }

  @override
  void dispose() {
    _judulController.dispose();
    super.dispose();
  }

  Future<void> _pilihTanggal() async {
    final now = DateTime.now();
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDeadline ?? now,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
      builder: (context, child) => Theme(
        data: Theme.of(context)
            .copyWith(colorScheme: const ColorScheme.light(primary: _plumCalm)),
        child: child!,
      ),
    );

    if (pickedDate == null || !mounted) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: _selectedDeadline != null
          ? TimeOfDay.fromDateTime(_selectedDeadline!)
          : const TimeOfDay(hour: 23, minute: 59),
      builder: (context, child) => Theme(
        data: Theme.of(context)
            .copyWith(colorScheme: const ColorScheme.light(primary: _plumCalm)),
        child: child!,
      ),
    );

    if (!mounted) return;
    setState(() {
      _selectedDeadline = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime?.hour ?? 23,
        pickedTime?.minute ?? 59,
      );
    });
  }

  Future<void> _simpanPerubahan() async {
    final isFormValid = _formKey.currentState!.validate();

    // Validasi wajib isi tenggat waktu + pesan kesalahan yang jelas
    if (_selectedDeadline == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tenggat waktu wajib dipilih terlebih dahulu.'),
          backgroundColor: Color(0xFFC2595F),
        ),
      );
      return;
    }

    if (!isFormValid || _selectedMataKuliahId == null) return;

    final vm = context.read<TugasViewModel>();

    final tugasBaru = TugasModel(
      id: widget.tugasEdit?.id,
      mataKuliahId: _selectedMataKuliahId!,
      judul: _judulController.text.trim(),
      deadline: _selectedDeadline!,
      isSelesai: _isSelesai,
    );

    final sukses = widget.tugasEdit == null
        ? await vm.tambahTugas(tugasBaru)
        : await vm.updateTugas(tugasBaru);

    if (!mounted) return;
    if (sukses) {
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(vm.errorMessage ?? 'Gagal menyimpan tugas')),
      );
    }
  }

  Future<void> _konfirmasiHapus() async {
    final edit = widget.tugasEdit;
    if (edit == null) return;

    final yakin = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text(
          'Yakin ingin menghapus?',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: _inkCalm,
          ),
        ),
        content: Text(
          'Tugas "${edit.judul}" akan dihapus dari daftar.',
          style: const TextStyle(fontSize: 13.5, color: _mutedCalm),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text(
              'Batal',
              style: TextStyle(color: _mutedCalm, fontWeight: FontWeight.w600),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFC2595F),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'Hapus',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );

    if (yakin == true && mounted) {
      await context.read<TugasViewModel>().hapusTugas(edit.id!);
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<TugasViewModel>();
    if (_selectedMataKuliahId == null && vm.daftarMataKuliah.isNotEmpty) {
      _selectedMataKuliahId = vm.daftarMataKuliah.first.id;
    }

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
    final d = _selectedDeadline;
    final jamStr = d == null
        ? ''
        : '${d.hour.toString().padLeft(2, '0')}.${d.minute.toString().padLeft(2, '0')}';
    final tanggalLabel = d == null
        ? 'Pilih tenggat waktu'
        : '${d.day} ${bulan[d.month - 1]} ${d.year}, $jamStr';

    final isTerlambat =
        !_isSelesai &&
        _selectedDeadline != null &&
        _selectedDeadline!.isBefore(DateTime.now());

    return Scaffold(
      backgroundColor: _bgCalm,
      appBar: AppBar(
        backgroundColor: _bgCalm,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: _plumCalm, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        titleSpacing: 0,
        title: Text(
          widget.tugasEdit == null ? 'Tambah tugas' : 'Edit tugas',
          style: const TextStyle(
            color: _plumCalm,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(22, 6, 22, 30),
              children: [
                const Text(
                  'DETAIL TUGAS',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
                    color: _plumCalm,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.tugasEdit == null
                      ? 'Tugas baru'
                      : (_judulController.text.isEmpty
                            ? 'Edit tugas'
                            : _judulController.text),
                  style: const TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.w700,
                    color: _inkCalm,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 3),
                const Text(
                  'Atur nama tugas, tenggat waktu, dan status pengerjaan.',
                  style: TextStyle(fontSize: 13.5, color: _mutedCalm),
                ),
                const SizedBox(height: 20),

                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: _borderCalm),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.02),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Nama tugas',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: _inkCalm,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _judulController,
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          hintText: 'Masukkan Nama Tugas',
                          filled: true,
                          fillColor: _bgCalm,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(13),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 14,
                          ),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Nama tugas wajib diisi'
                            : null,
                      ),
                      const SizedBox(height: 16),

                      const Text(
                        'Mata kuliah',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: _inkCalm,
                        ),
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<int>(
                        value: _selectedMataKuliahId,
                        isExpanded: true, // Mencegah overflow teks panjang
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: _bgCalm,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(13),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 14,
                          ),
                        ),
                        items: vm.daftarMataKuliah
                            .map(
                              (mk) => DropdownMenuItem<int>(
                                value: mk.id,
                                child: Text(
                                  mk.namaMk,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (v) =>
                            setState(() => _selectedMataKuliahId = v),
                        validator: (v) => v == null
                            ? 'Pilih mata kuliah terlebih dahulu'
                            : null,
                      ),
                      const SizedBox(height: 16),

                      const Text(
                        'Tenggat waktu',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: _inkCalm,
                        ),
                      ),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: _pilihTanggal,
                        borderRadius: BorderRadius.circular(13),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: _bgCalm,
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                tanggalLabel,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: d == null ? _mutedCalm : _inkCalm,
                                ),
                              ),
                              const Icon(
                                Icons.calendar_today_outlined,
                                size: 18,
                                color: _mutedCalm,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      const Text(
                        'Status',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: _inkCalm,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        decoration: BoxDecoration(
                          color: _bgCalm,
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: SwitchListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                          ),
                          title: Text(
                            _isSelesai ? 'Selesai' : 'Belum selesai',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: _inkCalm,
                            ),
                          ),
                          activeThumbColor: _plumCalm,
                          value: _isSelesai,
                          onChanged: (v) => setState(() => _isSelesai = v),
                        ),
                      ),
                    ],
                  ),
                ),

                if (isTerlambat) ...[
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFBEBEC),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.access_time_filled,
                          color: Color(0xFFC2595F),
                          size: 20,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Terlambat',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFFC2595F),
                                ),
                              ),
                              Text(
                                'Tenggat sudah lewat dan tugas belum selesai.',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF9E474C),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                if (widget.tugasEdit != null) ...[
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: _konfirmasiHapus,
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Color(0xFFC2595F),
                        size: 18,
                      ),
                      label: const Text(
                        'Hapus tugas',
                        style: TextStyle(
                          color: Color(0xFFC2595F),
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _simpanPerubahan,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _plumCalm,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      widget.tugasEdit == null
                          ? 'Simpan tugas'
                          : 'Simpan perubahan',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}