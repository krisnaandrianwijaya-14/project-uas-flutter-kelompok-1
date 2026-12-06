import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/tugas_viewmodel.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Mendaftarkan ViewModel ke seluruh aplikasi
        ChangeNotifierProvider(create: (_) => TugasViewModel()..loadTugas()),
      ],
      child: MaterialApp(
        title: 'Aplikasi Tugas Kuliah',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        // Tampilan Dummy sementara untuk ngetes apakah ViewModel jalan
        home: Scaffold(
          appBar: AppBar(title: const Text("Cek ViewModel")),
          body: Consumer<TugasViewModel>(
            builder: (context, viewModel, child) {
              if (viewModel.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              return ListView.builder(
                itemCount: viewModel.listTugas.length,
                itemBuilder: (context, index) {
                  final tugas = viewModel.listTugas[index];
                  final isOverdue = viewModel.cekOverdue(tugas);
                  return ListTile(
                    title: Text(tugas.judul),
                    subtitle: Text("${tugas.mataKuliah} | ${tugas.deadline.toLocal()}"),
                    trailing: Text(
                      isOverdue ? "TERLAMBAT" : (tugas.isSelesai ? "SELESAI" : "AKTIF"),
                      style: TextStyle(color: isOverdue ? Colors.red : Colors.green),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}