<div align="center">

<!-- Header Wave Banner Animasi -->
<img src="https://capsule-render.vercel.app/api?type=waving&color=0:5E4FA2,50:7C6BC4,100:4C78A8&height=210&section=header&text=Pengelola%20Tugas%20Kuliah&fontSize=38&fontColor=ffffff&fontAlignY=38&desc=Aplikasi%20Pemantau%20Tenggat%20Tugas%20Mahasiswa%20(100%25%20Offline)&descSize=16&descAlignY=58&animation=fadeIn" width="100%" alt="Banner Pengelola Tugas Kuliah" />

<!-- Animasi Teks Mengetik (Typing SVG) -->
<a href="https://github.com/krisnaandrianwijaya-14/Project-UAS-flutter-kelompok-1">
  <img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=17&duration=3000&pause=1000&color=5E4FA2&center=true&vCenter=true&width=720&lines=UAS+Pemrograman+Perangkat+Bergerak+%E2%80%94+Politeknik+Negeri+Banyuwangi;Arsitektur+MVVM+Berlapis+%2B+Provider+%2B+SQLite+(sqflite);Kelompok+1+%7C+Pilihan+Soal+B+%E2%80%94+100%25+Offline+First" alt="Typing SVG" />
</a>

<br/>

<!-- Badges Teknologi & Status -->

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Provider](https://img.shields.io/badge/State-Provider-5E4FA2?style=for-the-badge)
![SQLite](<https://img.shields.io/badge/Database-SQLite%20(sqflite)-003B57?style=for-the-badge&logo=sqlite&logoColor=white>)
![Offline](https://img.shields.io/badge/Mode-100%25%20Offline-16A34A?style=for-the-badge)

</div>

---

## 👥 Identitas Kelompok & Pembagian Branch Git

- **Institusi:** Politeknik Negeri Banyuwangi — D4 Teknologi Rekayasa Perangkat Lunak (TRPL)
- **Mata Kuliah:** Pemrograman Perangkat Bergerak (UAS Semester 3)
- **Pilihan Produk:** **B** — _Pengelola Tugas Kuliah untuk mahasiswa yang ingin memantau tenggat_
- **Repositori Utama:** [`krisnaandrianwijaya-14/Project-UAS-flutter-kelompok-1`](https://github.com/krisnaandrianwijaya-14/Project-UAS-flutter-kelompok-1)

|  No   | Nama Lengkap              |        NIM        |      Branch Git       | Peran & Tanggung Jawab Layer MVVM                                                                                                                                                                                                                                                                                                                                                |
| :---: | :------------------------ | :---------------: | :-------------------: | :------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **1** | **Krisna Andrian Wijaya** |  `362558302029`   |        `main`         | **Project Lead, ViewModel & Integrasi (`lib/viewmodels/`, `lib/main.dart`, `test/`)**<br>• Membuat & mengelola struktur repository GitHub serta melakukan _merge_ antar-branch.<br>• Membangun `TugasViewModel` (`Provider`) untuk state _loading_, _empty_, _success_, & _error_.<br>• Mengintegrasikan seluruh layer di `main.dart` serta menyusun unit test (`flutter test`). |
| **2** | **Bayu Wisnu**            | `[Isi NIM Bayu]`  | `fitur-database-bayu` | **Database & Data Layer (`lib/data/`)**<br>• Merancang skema database lokal SQLite (`DatabaseHelper`) dengan tabel berelasi.<br>• Menerapkan `PRAGMA foreign_keys = ON` & `ON DELETE RESTRICT` untuk integritas relasi.<br>• Membuat model (`MataKuliahModel`, `TugasModel`) dan lapisan akses query (`TugasRepository`).                                                        |
| **3** | **Putri**                 | `[Isi NIM Putri]` |   `fitur-ui-putri`    | **UI/UX & View Layer (`lib/views/`)**<br>• Merancang antarmuka ringkasan progres & daftar tugas (`TugasListScreen`) beserta filter.<br>• Membangun formulir tambah/ubah data (`TugasFormScreen`) dengan validasi input.<br>• Menampilkan penanda visual status terlambat dan dialog konfirmasi penghapusan data.                                                                 |

---

## 📌 Deskripsi Produk & Aturan Bisnis

**Pengelola Tugas Kuliah** adalah aplikasi mobile berbasis Flutter yang membantu mahasiswa mencatat mata kuliah, memantau tenggat waktu tugas, dan mengetahui prioritas pengerjaan secara **100% offline** tanpa memerlukan koneksi internet, login daring, maupun layanan cloud.

### ✨ Fitur Utama

- **Manajemen Mata Kuliah & Tugas (CRUD Lengkap):** Tambah, lihat, ubah, dan hapus data mata kuliah serta tugas yang saling berelasi.
- **Ringkasan Progres Real-time:** Menampilkan jumlah tugas _Belum Selesai_, _Terlambat_, dan _Selesai_ beserta persentase progres semester.
- **Filter Multi-Kriteria:** Menyaring daftar tugas berdasarkan **Mata Kuliah** atau **Status Pengerjaan** (`Semua`, `Terlambat`, `Belum Selesai`, `Selesai`).
- **Aturan Bisnis Deteksi Keterlambatan:** Tugas dengan status _Belum Selesai_ yang tenggat waktunya telah melewati waktu saat ini (`deadline < DateTime.now()`) secara otomatis ditandai dengan peringatan **`Terlambat — Tenggat sudah lewat dan tugas belum selesai`** serta memperbarui penghitung status terlambat pada halaman ringkasan.
- **Integritas Relasi Data:** Mencegah penghapusan mata kuliah (data induk) apabila masih memiliki tugas di dalamnya (`ON DELETE RESTRICT`) serta menampilkan dialog konfirmasi sebelum penghapusan data.

---

## 🏗️ Arsitektur Aplikasi (MVVM Berlapis)

Aplikasi menerapkan pola **Model-View-ViewModel (MVVM)** dengan pembagian tanggung jawab yang ketat antar-folder sesuai alur kerja tim:

```mermaid
flowchart TB
    subgraph VIEW ["1. View Layer — lib/views/ (Putri)"]
        direction LR
        V1["TugasFormScreen<br/>(Input Form & Klik Simpan)"]
        V2["TugasListScreen<br/>(Daftar, Filter & Ringkasan)"]
    end

    subgraph VM ["2. ViewModel Layer — lib/viewmodels/ (Krisna)"]
        VM1["TugasViewModel (Provider / ChangeNotifier)<br/>Kelola State: isLoading, listTugas, ringkasan, errorMessage"]
    end

    subgraph REPO ["3. Repository Layer — lib/data/repositories/ (Bayu)"]
        R1["TugasRepository<br/>Konversi TugasModel <-> Map & Abstraksi Query"]
    end

    subgraph DB ["4. Data Source Layer — lib/data/database_helper.dart (Bayu)"]
        DB1[("DatabaseHelper (sqflite)<br/>Tabel mata_kuliah & tugas (FK)")]
    end

    V1 -->|"1. Panggil vm.tambahTugas()"| VM1
    VM1 -->|"2. Panggil repo.insertTugas()"| R1
    R1 -->|"3. Eksekusi SQL INSERT"| DB1
    DB1 -->|"4. Kembalikan ID baris baru"| R1
    R1 -->|"5. Ambil data terbaru (SELECT)"| VM1
    VM1 -->|"6. notifyListeners() -> UI Rebuild"| V2

    style VIEW fill:#F3F0FF,stroke:#5E4FA2,stroke-width:2px,color:#000000
    style VM fill:#EBF3FA,stroke:#4C78A8,stroke-width:2px,color:#000000
    style REPO fill:#FFF7EB,stroke:#C88A4B,stroke-width:2px,color:#000000
    style DB fill:#E6F7EA,stroke:#2E7D32,stroke-width:2px,color:#000000

    style V1 fill:#FFFFFF,stroke:#5E4FA2,color:#000000
    style V2 fill:#FFFFFF,stroke:#5E4FA2,color:#000000
    style VM1 fill:#FFFFFF,stroke:#4C78A8,color:#000000
    style R1 fill:#FFFFFF,stroke:#C88A4B,color:#000000
    style DB1 fill:#FFFFFF,stroke:#2E7D32,color:#000000
```

### 🔄 Penelusuran Alur Data (Tombol Simpan $\rightarrow$ Daftar Diperbarui)

1. **View (`TugasFormScreen`):** Pengguna mengisi nama tugas, memilih mata kuliah, dan mengatur tenggat waktu, lalu menekan tombol **Simpan tugas**. Form memvalidasi input dan meneruskan objek `TugasModel` ke `TugasViewModel`.
2. **ViewModel (`TugasViewModel`):** Mengatur state ke kondisi memuat (_loading_) dan meneruskan permintaan penyimpanan ke `TugasRepository`.
3. **Repository (`TugasRepository`):** Mengonversi objek `TugasModel` menjadi format `Map<String, dynamic>` dan memanggil operasi tulis pada `DatabaseHelper`.
4. **Data Layer (`DatabaseHelper`):** Menjalankan _query_ `INSERT` ke dalam tabel `tugas` dengan penegakan aturan _Foreign Key_ (`PRAGMA foreign_keys = ON`).
5. **Pembaruan State:** Setelah penyimpanan berhasil, `TugasViewModel` memuat ulang daftar tugas terbaru, menghitung ulang ringkasan status, lalu memanggil `notifyListeners()`.
6. **Reaksi UI (`TugasListScreen`):** Seluruh widget yang terhubung dengan `Provider` (`context.watch<TugasViewModel>()`) otomatis membangun ulang (_rebuild_) tampilan daftar dan kartu ringkasan tanpa perlu _refresh_ manual.

---

## 🗄️ Skema Database SQLite & Relasi Tabel

Penyimpanan lokal menggunakan paket `sqflite` dengan dua tabel yang berelasi (_One-to-Many_): satu mata kuliah dapat memiliki banyak tugas.

```mermaid
erDiagram
    MATA_KULIAH ||--o{ TUGAS : "memiliki (ON DELETE RESTRICT)"
    MATA_KULIAH {
        INTEGER id PK "AUTOINCREMENT"
        TEXT kode_mk "NOT NULL"
        TEXT nama_mk "NOT NULL"
        TEXT dosen "NULLABLE"
        INTEGER sks "NULLABLE"
        INTEGER warna_hex "NOT NULL"
    }
    TUGAS {
        INTEGER id PK "AUTOINCREMENT"
        INTEGER mata_kuliah_id FK "NOT NULL (Ref: mata_kuliah.id)"
        TEXT judul "NOT NULL"
        TEXT deskripsi "NULLABLE"
        TEXT deadline "NOT NULL (ISO-8601)"
        INTEGER is_selesai "NOT NULL DEFAULT 0"
    }
```

### Penjelasan Integritas Relasi

- **Primary Key (`id`):** Menggunakan `INTEGER PRIMARY KEY AUTOINCREMENT` pada kedua tabel untuk menjamin keunikan setiap baris data.
- **Foreign Key (`mata_kuliah_id`):** Menghubungkan setiap baris pada tabel `tugas` ke `id` pada tabel `mata_kuliah`.
- **Proteksi Penghapusan Data Induk:** Perintah `PRAGMA foreign_keys = ON` diaktifkan pada `onConfigure` dengan aturan `ON DELETE RESTRICT`, sehingga penghapusan mata kuliah yang masih memiliki tugas akan ditolak oleh database dan menampilkan pesan peringatan yang jelas.

---

## 🚀 Cara Menjalankan Proyek & Pengujian Otomatis

### Prasyarat

- Flutter SDK versi `3.x` atau lebih baru
- Dart SDK versi `3.x`
- Perangkat Android / Emulator (dapat dijalankan 100% dalam mode pesawat)

### 1. Clone Repositori & Jalankan Aplikasi

```bash
# 1. Clone repositori kelompok
git clone https://github.com/krisnaandrianwijaya-14/Project-UAS-flutter-kelompok-1.git

# 2. Masuk ke direktori proyek
cd Project-UAS-flutter-kelompok-1

# 3. Unduh seluruh dependensi paket
flutter pub get

# 4. Jalankan aplikasi ke perangkat atau emulator
flutter run
```

### 2. Menjalankan Tes Otomatis (`flutter test`)

Proyek ini menyertakan pengujian otomatis untuk memverifikasi aturan bisnis keterlambatan tugas serta perubahan state & persistensi database menggunakan database in-memory:

```bash
flutter test
```

---

## 🧪 Catatan Hasil Uji Manual

Pengujian manual dilakukan langsung pada perangkat fisik Android (**Infinix X6833B**) untuk memverifikasi seluruh alur fungsional dan keandalan offline:

|  No   | Skenario Pengujian                       | Langkah Pengujian                                                                                                        | Hasil yang Diharapkan                                                                                                  |  Status  |
| :---: | :--------------------------------------- | :----------------------------------------------------------------------------------------------------------------------- | :--------------------------------------------------------------------------------------------------------------------- | :------: |
| **1** | **Penggunaan Mode Pesawat**              | Mengaktifkan **Mode Pesawat** (Wi-Fi & data seluler mati), lalu menjalankan seluruh fitur aplikasi.                      | Aplikasi berjalan normal 100% tanpa error jaringan karena seluruh data disimpan lokal di SQLite.                       | ✅ Lulus |
| **2** | **Validasi Input Form**                  | Menekan tombol **Simpan tugas** saat nama tugas atau tenggat waktu masih kosong.                                         | Penyimpanan ditolak dan muncul pesan peringatan validasi yang jelas kepada pengguna.                                   | ✅ Lulus |
| **3** | **CRUD Mata Kuliah & Tugas**             | Menambah mata kuliah baru, menambah tugas ke dalamnya, melihat hasil pada filter, dan mengubah status menjadi _Selesai_. | Data tersimpan di tabel berelasi, daftar terfilter akurat, dan kartu ringkasan ter-update otomatis.                    | ✅ Lulus |
| **4** | **Aturan Bisnis Terlambat**              | Membuat atau membuka tugas dengan tenggat waktu yang sudah lewat dan status _Belum Selesai_.                             | Tugas otomatis ditandai **Terlambat** dengan peringatan **`Terlambat — Tenggat sudah lewat dan tugas belum selesai`**. | ✅ Lulus |
| **5** | **Konfirmasi Hapus & Integritas Relasi** | Menghapus tugas (uji dialog konfirmasi) dan mencoba menghapus mata kuliah yang masih memiliki tugas.                     | Dialog konfirmasi muncul sebelum tugas dihapus; penghapusan mata kuliah yang masih berisi tugas ditolak sistem.        | ✅ Lulus |
| **6** | **Persistensi Setelah Force Close**      | Menutup paksa (_force close_ / hapus dari _Recent Apps_) aplikasi, lalu membukanya kembali.                              | Seluruh data mata kuliah, tugas, dan perubahan status terakhir tetap tersimpan utuh di SQLite.                         | ✅ Lulus |

<div align="center">

<!-- Footer Wave Banner Animasi -->
<img src="https://capsule-render.vercel.app/api?type=waving&color=0:4C78A8,50:7C6BC4,100:5E4FA2&height=110&section=footer" width="100%" alt="Footer Banner" />

</div>
