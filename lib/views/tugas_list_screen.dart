import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/tugas_viewmodel.dart';
import '../data/models/mata_kuliah_model.dart';
import '../data/models/tugas_model.dart';
import 'tugas_form_screen.dart';

class TugasListScreen extends StatefulWidget {
  const TugasListScreen({super.key});

  @override
  State<TugasListScreen> createState() => _TugasListScreenState();
}

class _TugasListScreenState extends State<TugasListScreen> {
  static const Color _plumCalm = Color(0xFF5E4FA2);
  static const Color _lavenderSoft = Color(0xFF7D6DBA);
  static const Color _bgCalm = Color(0xFFF6F5FA);
  static const Color _inkCalm = Color(0xFF222132);
  static const Color _mutedCalm = Color(0xFF6F6E82);
  static const Color _borderCalm = Color(0xFFE9E7F2);

  int _navIndex = 1; // 0: Ringkasan, 1: Tugas (default), 2: Mata kuliah
  int? _selectedMkFilter;
  String _selectedStatusFilter = 'Semua';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgCalm,
      body: SafeArea(
        child: Consumer<TugasViewModel>(
          builder: (context, vm, _) {
            if (_navIndex == 0) return _buildRingkasanTab(context, vm);
            if (_navIndex == 2) return _buildMataKuliahTab(context, vm);
            return _buildTugasTab(context, vm);
          },
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: _borderCalm)),
        ),
        child: BottomNavigationBar(
          currentIndex: _navIndex,
          onTap: (i) => setState(() => _navIndex = i),
          selectedItemColor: _plumCalm,
          unselectedItemColor: const Color(0xFF9190A5),
          backgroundColor: Colors.white,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 11),
          unselectedLabelStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.grid_view_rounded),
              label: 'Ringkasan',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.notes_rounded),
              label: 'Tugas',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.menu_book_outlined),
              label: 'Mata kuliah',
            ),
          ],
        ),
      ),
    );
  }

  // ===========================================================================
  // 01 · RINGKASAN
  // ===========================================================================
  Widget _buildRingkasanTab(BuildContext context, TugasViewModel vm) {
    final belumSelesai = vm.listTugas.where((t) => !t.isSelesai).toList();
    final terlambat = belumSelesai.where((t) => t.isTerlambat).toList();
    final mendatang = belumSelesai.where((t) => !t.isTerlambat).toList();
    final selesaiCount = vm.listTugas.where((t) => t.isSelesai).length;
    final totalCount = vm.listTugas.length;
    final progress = totalCount == 0 ? 0.0 : selesaiCount / totalCount;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFECE9F8),
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: const Icon(Icons.auto_stories_outlined, color: _plumCalm, size: 18),
                      ),
                      const SizedBox(width: 9),
                      const Text(
                        'semester.',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          color: _inkCalm,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ],
                  ),
                  _buildAddButton(context),
                ],
              ),
              const SizedBox(height: 18),
              const Text(
                'SEMESTER AKTIF',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.0,
                  color: _plumCalm,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Ringkasan tugas',
                style: TextStyle(
                  fontSize: 29,
                  fontWeight: FontWeight.w700,
                  color: _inkCalm,
                  letterSpacing: -0.4,
                ),
              ),
              const SizedBox(height: 3),
              const Text(
                'Pantau tenggat dan tugas yang perlu didahulukan.',
                style: TextStyle(fontSize: 13.5, color: _mutedCalm),
              ),
              const SizedBox(height: 18),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [_plumCalm, _lavenderSoft],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: _plumCalm.withValues(alpha: 0.14),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'PROGRES SEMESTER',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.1,
                          ),
                        ),
                        Icon(Icons.bar_chart_rounded, color: Colors.white70, size: 18),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        _buildStatTile(
                          belumSelesai.length.toString().padLeft(2, '0'),
                          'Belum selesai',
                          const Color(0xFFFDE8B8),
                        ),
                        const SizedBox(width: 10),
                        _buildStatTile(
                          terlambat.length.toString().padLeft(2, '0'),
                          'Terlambat',
                          const Color(0xFFF9C6C9),
                        ),
                        const SizedBox(width: 10),
                        _buildStatTile(
                          selesaiCount.toString().padLeft(2, '0'),
                          'Selesai',
                          const Color(0xFFC8EBD7),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 6,
                        backgroundColor: Colors.white.withValues(alpha: 0.22),
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFD8F0E3)),
                      ),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      '$selesaiCount dari $totalCount tugas sudah selesai',
                      style: const TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Butuh perhatian',
                    style: TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w700,
                      color: _inkCalm,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => setState(() => _navIndex = 1),
                    child: const Text(
                      'Lihat tugas >',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: _plumCalm,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              if (terlambat.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(bottom: 10),
                  child: Text(
                    'Tidak ada tugas terlambat.',
                    style: TextStyle(fontSize: 12.5, color: _mutedCalm),
                  ),
                )
              else
                ...terlambat.map((t) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildTugasCard(context, vm, t),
                    )),

              const SizedBox(height: 12),
              const Text(
                'Tenggat berikutnya',
                style: TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w700,
                  color: _inkCalm,
                ),
              ),
              const SizedBox(height: 10),
              if (mendatang.isEmpty)
                const Text(
                  'Belum ada tugas mendatang.',
                  style: TextStyle(fontSize: 12.5, color: _mutedCalm),
                )
              else
                ...mendatang.map((t) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildTugasCard(context, vm, t),
                    )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatTile(String angka, String label, Color angkaColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.13),
          borderRadius: BorderRadius.circular(13),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              angka,
              style: TextStyle(
                color: angkaColor,
                fontSize: 23,
                fontWeight: FontWeight.w700,
                height: 1.15,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 11),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // ===========================================================================
  // 02 · TUGAS (ListView.builder + Filter Dropdown + Loading + Error + Kosong)
  // ===========================================================================
  Widget _buildTugasTab(BuildContext context, TugasViewModel vm) {
    // Reset pilihan filter jika ID mata kuliah sudah terhapus dari database
    if (_selectedMkFilter != null &&
        !vm.daftarMataKuliah.any((mk) => mk.id == _selectedMkFilter)) {
      _selectedMkFilter = null;
    }

    const statusOptions = <String>[
      'Semua',
      'Terlambat',
      'Belum Selesai',
      'Selesai',
    ];

    final filtered = vm.listTugas.where((t) {
      final matchMk =
          _selectedMkFilter == null || t.mataKuliahId == _selectedMkFilter;
      final matchStatus =
          _selectedStatusFilter == 'Semua' || t.statusLabel == _selectedStatusFilter;
      return matchMk && matchStatus;
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(22, 16, 22, 0),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Semester aktif',
                        style: TextStyle(
                          color: _plumCalm,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                      _buildAddButton(context),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'DAFTAR TUGAS',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.0,
                      color: _plumCalm,
                    ),
                  ),
                  const SizedBox(height: 3),
                  const Text(
                    'Tugas',
                    style: TextStyle(
                      fontSize: 29,
                      fontWeight: FontWeight.w700,
                      color: _inkCalm,
                      letterSpacing: -0.4,
                    ),
                  ),
                  const SizedBox(height: 3),
                  const Text(
                    'Saring tugas berdasarkan mata kuliah atau status.',
                    style: TextStyle(fontSize: 13.5, color: _mutedCalm),
                  ),
                  const SizedBox(height: 14),

                  // Dropdown Filter Mata Kuliah & Status
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(13),
                            border: Border.all(color: _borderCalm),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<int?>(
                              value: _selectedMkFilter,
                              isExpanded: true,
                              icon: const Icon(Icons.keyboard_arrow_down_rounded, color: _plumCalm),
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: _inkCalm,
                              ),
                              items: [
                                const DropdownMenuItem<int?>(
                                  value: null,
                                  child: Text(
                                    'MK: Semua',
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                ...vm.daftarMataKuliah.map(
                                  (mk) => DropdownMenuItem<int?>(
                                    value: mk.id,
                                    child: Text(
                                      mk.namaMk,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                              ],
                              onChanged: (v) => setState(() => _selectedMkFilter = v),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(13),
                            border: Border.all(color: _borderCalm),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _selectedStatusFilter,
                              isExpanded: true,
                              icon: const Icon(Icons.keyboard_arrow_down_rounded, color: _plumCalm),
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: _inkCalm,
                              ),
                              items: statusOptions
                                  .map((st) => DropdownMenuItem(
                                        value: st,
                                        child: Text(
                                          st == 'Semua' ? 'Status: Semua' : st,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ))
                                  .toList(),
                              onChanged: (v) {
                                if (v != null) setState(() => _selectedStatusFilter = v);
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${filtered.length} tugas ditampilkan',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: _inkCalm,
                        ),
                      ),
                      if (_selectedMkFilter != null || _selectedStatusFilter != 'Semua')
                        GestureDetector(
                          onTap: () => setState(() {
                            _selectedMkFilter = null;
                            _selectedStatusFilter = 'Semua';
                          }),
                          child: const Text(
                            'Reset filter',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: _plumCalm,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),

        Expanded(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: vm.isLoading
                  ? const Center(
                      child: CircularProgressIndicator(color: _plumCalm),
                    )
                  : vm.errorMessage != null
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.error_outline, size: 42, color: Color(0xFFC2595F)),
                                const SizedBox(height: 10),
                                Text(
                                  vm.errorMessage!,
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFFC2595F),
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        )
                      : filtered.isEmpty
                          ? const Center(
                              child: Padding(
                                padding: EdgeInsets.all(24),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.inbox_outlined, size: 42, color: Color(0xFFA2A0B5)),
                                    SizedBox(height: 10),
                                    Text(
                                      'Data Kosong',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: _inkCalm,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      'Belum ada tugas yang sesuai dengan filter ini.',
                                      style: TextStyle(fontSize: 12.5, color: _mutedCalm),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : ListView.builder(
                              padding: const EdgeInsets.fromLTRB(22, 0, 22, 28),
                              itemCount: filtered.length,
                              itemBuilder: (context, index) {
                                final tugas = filtered[index];
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: _buildTugasCard(context, vm, tugas),
                                );
                              },
                            ),
            ),
          ),
        ),
      ],
    );
  }

  // ===========================================================================
  // 03 · MATA KULIAH
  // ===========================================================================
  Widget _buildMataKuliahTab(BuildContext context, TugasViewModel vm) {
    final totalTugas = vm.listTugas.length;
    final selesaiTugas = vm.listTugas.where((t) => t.isSelesai).length;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Semester 3',
                    style: TextStyle(
                      color: _plumCalm,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                  _buildAddMKButton(context, vm),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'TAHUN AJARAN 2025/2026',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.0,
                  color: _plumCalm,
                ),
              ),
              const SizedBox(height: 3),
              const Text(
                'Mata kuliah',
                style: TextStyle(
                  fontSize: 29,
                  fontWeight: FontWeight.w700,
                  color: _inkCalm,
                  letterSpacing: -0.4,
                ),
              ),
              const SizedBox(height: 3),
              const Text(
                'Lihat tenggat dan progres tugas tiap mata kuliah.',
                style: TextStyle(fontSize: 13.5, color: _mutedCalm),
              ),
              const SizedBox(height: 18),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [_plumCalm, _lavenderSoft],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: _plumCalm.withValues(alpha: 0.14),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'SEMESTER GANJIL',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.1,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        _buildStatTile(
                          vm.daftarMataKuliah.length.toString().padLeft(2, '0'),
                          'Mata kuliah',
                          Colors.white,
                        ),
                        const SizedBox(width: 10),
                        _buildStatTile(
                          totalTugas.toString().padLeft(2, '0'),
                          'Total tugas',
                          Colors.white,
                        ),
                        const SizedBox(width: 10),
                        _buildStatTile(
                          selesaiTugas.toString().padLeft(2, '0'),
                          'Sudah selesai',
                          const Color(0xFFC8EBD7),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),

              const Text(
                'Daftar mata kuliah',
                style: TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w700,
                  color: _inkCalm,
                ),
              ),
              const SizedBox(height: 12),

              ...vm.daftarMataKuliah.map((mk) {
                final tugasMk = vm.listTugas.where((t) => t.mataKuliahId == mk.id).toList();
                final selesaiMk = tugasMk.where((t) => t.isSelesai).length;
                final terlambatMk = tugasMk.where((t) => t.isTerlambat).length;
                final ratio = tugasMk.isEmpty ? 0.0 : selesaiMk / tugasMk.length;
                final persen = (ratio * 100).round();

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailMataKuliahScreen(mataKuliah: mk),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(18),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: _borderCalm),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.025),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: mk.warna.withValues(alpha: 0.11),
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: Icon(Icons.menu_book_rounded, color: mk.warna, size: 22),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        mk.namaMk,
                                        style: const TextStyle(
                                          fontSize: 15.5,
                                          fontWeight: FontWeight.w700,
                                          color: _inkCalm,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: mk.warna.withValues(alpha: 0.10),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        mk.kodeMk,
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                          color: mk.warna,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '$selesaiMk/${tugasMk.length} tugas selesai · $persen%',
                                      style: const TextStyle(fontSize: 11.5, color: _mutedCalm),
                                    ),
                                    if (terlambatMk > 0)
                                      Text(
                                        '$terlambatMk terlambat',
                                        style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFFC2595F),
                                        ),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: LinearProgressIndicator(
                                    value: ratio,
                                    minHeight: 5,
                                    backgroundColor: const Color(0xFFEEEBF6),
                                    valueColor: AlwaysStoppedAnimation<Color>(mk.warna),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Icon(Icons.chevron_right_rounded, color: Color(0xFF9F9EB3)),
                        ],
                      ),
                    ),
                  ),
                );
              }),

              const SizedBox(height: 6),
              SizedBox(
                width: double.infinity,
                child: TextButton.icon(
                  onPressed: () => _bukaFormMataKuliah(context, vm),
                  icon: const Icon(Icons.add_rounded, size: 19, color: _plumCalm),
                  label: const Text(
                    'Tambah mata kuliah',
                    style: TextStyle(color: _plumCalm, fontWeight: FontWeight.w700, fontSize: 13.5),
                  ),
                  style: TextButton.styleFrom(
                    backgroundColor: const Color(0xFFECE9F8),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAddMKButton(BuildContext context, TugasViewModel vm) {
    return InkWell(
      onTap: () => _bukaFormMataKuliah(context, vm),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 38,
        height: 38,
        decoration: const BoxDecoration(
          color: _plumCalm,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.add_rounded, color: Colors.white, size: 20),
      ),
    );
  }

  // ===========================================================================
  // KOMPONEN KARTU TUGAS & TOMBOL TAMBAH
  // ===========================================================================
  Widget _buildAddButton(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const TugasFormScreen()),
        );
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 38,
        height: 38,
        decoration: const BoxDecoration(
          color: _plumCalm,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.add_rounded, color: Colors.white, size: 20),
      ),
    );
  }

  Widget _buildTugasCard(BuildContext context, TugasViewModel vm, TugasModel tugas) {
    final mkColor = vm.warnaMataKuliah(tugas.mataKuliahId);

    Color badgeBg;
    Color badgeText;
    Color dateBoxBg;
    Color dateText;

    if (tugas.isSelesai) {
      badgeBg = const Color(0xFFE7F4EE);
      badgeText = const Color(0xFF367E61);
      dateBoxBg = const Color(0xFFE7F4EE);
      dateText = const Color(0xFF367E61);
    } else if (tugas.isTerlambat) {
      badgeBg = const Color(0xFFFBEBEC);
      badgeText = const Color(0xFFC2595F);
      dateBoxBg = const Color(0xFFFBEBEC);
      dateText = const Color(0xFFC2595F);
    } else {
      badgeBg = const Color(0xFFF6EFE2);
      badgeText = const Color(0xFF9C7235);
      dateBoxBg = const Color(0xFFECE9F8);
      dateText = _plumCalm;
    }

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => TugasFormScreen(tugasEdit: tugas),
          ),
        );
      },
      borderRadius: BorderRadius.circular(17),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(color: _borderCalm),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 58,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
              decoration: BoxDecoration(
                color: dateBoxBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    tugas.tanggalSingkat,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: dateText,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.access_time, size: 10, color: dateText.withValues(alpha: 0.75)),
                      const SizedBox(width: 2),
                      Text(
                        tugas.jamSingkat,
                        style: TextStyle(fontSize: 10, color: dateText.withValues(alpha: 0.85)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tugas.judul,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: _inkCalm,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        width: 7,
                        height: 7,
                        decoration: BoxDecoration(
                          color: mkColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          tugas.mataKuliah,
                          style: const TextStyle(fontSize: 12, color: _mutedCalm),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5.5),
              decoration: BoxDecoration(
                color: badgeBg,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                tugas.statusLabel,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: badgeText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _bukaFormMataKuliah(BuildContext context, TugasViewModel vm) {
    final namaCtrl = TextEditingController();
    final kodeCtrl = TextEditingController();
    Color selectedColor = _plumCalm;
    final palette = [
      const Color(0xFF5E4FA2),
      const Color(0xFF4C78A8),
      const Color(0xFF3E8E6E),
      const Color(0xFFC88A4B),
      const Color(0xFFB56B7A),
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: _bgCalm,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            22,
            22,
            22,
            MediaQuery.of(ctx).viewInsets.bottom + 26,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'SEMESTER 3',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.9,
                      color: _plumCalm,
                    ),
                  ),
                  const SizedBox(height: 3),
                  const Text(
                    'Mata kuliah baru',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: _inkCalm),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: namaCtrl,
                    decoration: InputDecoration(
                      labelText: 'Nama mata kuliah',
                      hintText: 'Contoh: Basis Data',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(13),
                        borderSide: const BorderSide(color: _borderCalm),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(13),
                        borderSide: const BorderSide(color: _borderCalm),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: kodeCtrl,
                    decoration: InputDecoration(
                      labelText: 'Kode mata kuliah (opsional)',
                      hintText: 'Contoh: IF 205',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(13),
                        borderSide: const BorderSide(color: _borderCalm),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(13),
                        borderSide: const BorderSide(color: _borderCalm),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text('Warna penanda', style: TextStyle(fontWeight: FontWeight.w600, color: _inkCalm)),
                  const SizedBox(height: 10),
                  Row(
                    children: palette.map((c) {
                      final active = selectedColor == c;
                      return GestureDetector(
                        onTap: () => setModalState(() => selectedColor = c),
                        child: Container(
                          margin: const EdgeInsets.only(right: 12),
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: c.withValues(alpha: 0.16),
                            shape: BoxShape.circle,
                            border: active ? Border.all(color: c, width: 2) : null,
                          ),
                          child: Center(
                            child: Container(
                              width: 14,
                              height: 14,
                              decoration: BoxDecoration(color: c, shape: BoxShape.circle),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () async {
                        if (namaCtrl.text.trim().isEmpty) return;
                        final sukses = await vm.tambahMataKuliah(
                          MataKuliahModel(
                            namaMk: namaCtrl.text.trim(),
                            kodeMk: kodeCtrl.text.trim().isEmpty ? 'MK 101' : kodeCtrl.text.trim(),
                            warnaHex: selectedColor.toARGB32(),
                          ),
                        );
                        if (!ctx.mounted) return;
                        if (sukses) {
                          Navigator.pop(ctx);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(vm.errorMessage ?? 'Gagal menyimpan mata kuliah')),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _plumCalm,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      child: const Text(
                        'Simpan mata kuliah',
                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// 04 · TUGAS PER MATA KULIAH
// =============================================================================
class DetailMataKuliahScreen extends StatelessWidget {
  final MataKuliahModel mataKuliah;

  const DetailMataKuliahScreen({super.key, required this.mataKuliah});

  @override
  Widget build(BuildContext context) {
    const plumCalm = Color(0xFF5E4FA2);
    const bgCalm = Color(0xFFF6F5FA);

    return Scaffold(
      backgroundColor: bgCalm,
      appBar: AppBar(
        backgroundColor: bgCalm,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: plumCalm, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        titleSpacing: 0,
        title: const Text(
          'Mata kuliah',
          style: TextStyle(color: plumCalm, fontSize: 15, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Color(0xFFC2595F)),
            onPressed: () async {
              final yakin = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Hapus mata kuliah?'),
                  content: Text('Mata kuliah "${mataKuliah.namaMk}" akan dihapus.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx, false),
                      child: const Text('Batal'),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(ctx, true),
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFC2595F)),
                      child: const Text('Hapus', style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              );
              if (yakin != true || !context.mounted) return;
              final error = await context.read<TugasViewModel>().hapusMataKuliah(mataKuliah.id!);
              if (!context.mounted) return;
              if (error != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(error)),
                );
              } else {
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
      body: Consumer<TugasViewModel>(
        builder: (context, vm, _) {
          final semua = vm.listTugas.where((t) => t.mataKuliahId == mataKuliah.id).toList();
          final belum = semua.where((t) => !t.isSelesai).toList();
          final selesai = semua.where((t) => t.isSelesai).toList();
          final progress = semua.isEmpty ? 0.0 : selesai.length / semua.length;

          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(22, 6, 22, 28),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFFECE9F8),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${mataKuliah.kodeMk} / SEMESTER 3',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.8,
                              color: plumCalm,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            mataKuliah.namaMk,
                            style: const TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF222132),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            '${selesai.length} dari ${semua.length} tugas selesai',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: plumCalm,
                            ),
                          ),
                          const SizedBox(height: 7),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: progress,
                              minHeight: 6,
                              backgroundColor: Colors.white,
                              valueColor: AlwaysStoppedAnimation<Color>(mataKuliah.warna),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Belum selesai · ${belum.length}',
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF222132)),
                    ),
                    const SizedBox(height: 8),
                    ...belum.map((t) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            tileColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                              side: const BorderSide(color: Color(0xFFE9E7F2)),
                            ),
                            title: Text(t.judul, style: const TextStyle(fontWeight: FontWeight.w700)),
                            subtitle: Text('${t.tanggalSingkat} · ${t.statusLabel}'),
                            trailing: const Icon(Icons.chevron_right_rounded, color: Color(0xFF9F9EB3)),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => TugasFormScreen(tugasEdit: t)),
                            ),
                          ),
                        )),
                    const SizedBox(height: 12),
                    Text(
                      'Selesai · ${selesai.length}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF3E8E6E),
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...selesai.map((t) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            tileColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                              side: const BorderSide(color: Color(0xFFE9E7F2)),
                            ),
                            title: Text(t.judul, style: const TextStyle(fontWeight: FontWeight.w700)),
                            subtitle: Text('${t.tanggalSingkat} · ${t.statusLabel}'),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => TugasFormScreen(tugasEdit: t)),
                            ),
                          ),
                        )),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: TextButton.icon(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const TugasFormScreen()),
                        ),
                        icon: const Icon(Icons.add_rounded, size: 19, color: plumCalm),
                        label: const Text(
                          'Tambah tugas',
                          style: TextStyle(color: plumCalm, fontWeight: FontWeight.w700),
                        ),
                        style: TextButton.styleFrom(
                          backgroundColor: const Color(0xFFECE9F8),
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}