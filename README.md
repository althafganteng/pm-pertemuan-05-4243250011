# Tugas Rutin 5 — Dapur Medan — Aplikasi Menu UMKM Kuliner

## Identitas Mahasiswa

| Keterangan | Data |
|---|---|
| Nama | Jatmiko Althaf Aziz |
| NIM | 4243250011 |
| Program Studi | Ilmu Komputer |
| Universitas | Universitas Negeri Medan |
| Mata Kuliah | Pemrograman Mobile |
| Tugas | Tugas Rutin 5 |


## Deskripsi Aplikasi

Dapur Medan merupakan aplikasi Flutter sederhana yang menampilkan informasi UMKM kuliner khas Medan. Aplikasi ini menggunakan Material 3 dan menyediakan pengaturan tema yang dapat diubah langsung oleh pengguna.

## Fitur Aplikasi

- Menampilkan nama, gambar, dan deskripsi usaha.
- Menampilkan informasi alamat, telepon, dan jam operasional.
- Menampilkan empat menu makanan beserta harga dan kategori.
- Menambahkan dan menghapus menu dari daftar favorit.
- Menampilkan SnackBar ketika tombol favorit ditekan.
- Mengubah tampilan ke Mode Terang, Mode Gelap, atau Ikuti Sistem melalui menu pengaturan tema.

## Teknologi yang Digunakan

- Flutter
- Dart
- Material 3
- Widget Testing

## Struktur Widget

```text
DapurMedanApp (StatefulWidget)
└── MaterialApp
    ├── ThemeData
    ├── DarkTheme
    └── HalamanMenu (StatelessWidget)
        └── Scaffold
            ├── AppBar
            │   ├── PopupMenuButton (Pengaturan Tema)
            │   └── IconButton (Informasi)
            ├── SingleChildScrollView
            │   └── Column
            │       ├── Image.network
            │       ├── Text
            │       ├── FilledButton
            │       ├── OutlinedButton
            │       ├── Card
            │       │   └── ListTile
            │       └── KartuMenu (StatelessWidget)
            │           ├── Card
            │           ├── Text
            │           ├── Chip
            │           └── TombolFavorit (StatefulWidget)
            │               └── IconButton
            └── FloatingActionButton
```

## Penjelasan Konsep Widget, Element, Render Tree, Stateless, dan Stateful

Flutter menggunakan widget sebagai konfigurasi untuk membangun antarmuka aplikasi. Widget tree merupakan susunan widget yang membentuk tampilan aplikasi. Element tree menghubungkan widget dengan posisi dan siklus hidupnya, sedangkan render tree bertanggung jawab terhadap proses layout, ukuran, posisi, dan penggambaran tampilan ke layar.

Pada aplikasi Dapur Medan, StatefulWidget digunakan pada DapurMedanApp karena aplikasi membutuhkan perubahan tema secara langsung. Nilai ThemeMode disimpan sebagai state dan diperbarui menggunakan setState() ketika pengguna memilih Mode Terang, Mode Gelap, atau Ikuti Sistem. StatelessWidget digunakan pada HalamanMenu dan KartuMenu karena keduanya tidak mengelola perubahan state internal secara langsung. Data menu ditampilkan berdasarkan objek yang telah disediakan. Sementara itu, TombolFavorit menggunakan StatefulWidget karena membutuhkan perubahan ikon ketika pengguna menekan tombol favorit. Nilai boolean menentukan apakah menu sedang disukai atau tidak. Ketika tombol ditekan, setState() memperbarui nilai tersebut sehingga ikon berubah dan SnackBar ditampilkan. Pemisahan ini membuat kode lebih terstruktur serta memudahkan pengelolaan tampilan dan interaksi pengguna.

## Dokumentasi Tampilan

### Mode Terang
![Tampilan Mode Terang](screenshots/screenshot-light.png)

### Mode Gelap
![Tampilan Mode Gelap](screenshots/screenshot-dark.png)

## Pengujian

Pengujian dilakukan menggunakan perintah berikut:

```bash
dart format .
flutter analyze
flutter test
```

Hasil pengujian:
- Dart Format: seluruh file berhasil diformat.
- Flutter Analyze: No issues found.
- Flutter Test: All tests passed.

Pengujian widget memastikan ikon favorit berubah setelah tombol ditekan dan SnackBar ditampilkan.

## Pernyataan Penggunaan AI

Dalam pengerjaan tugas ini, AI (ChatGPT) digunakan sebagai alat bantu untuk memahami materi, menyusun struktur kode, membantu proses debugging, dan menyusun dokumentasi. Kode dan hasil program diperiksa serta dijalankan kembali oleh mahasiswa.

---

## Validasi Project

Project telah diperiksa menggunakan perintah `flutter analyze`.

Hasil pemeriksaan:
- Tidak ditemukan masalah pada kode.
- Struktur project berhasil dianalisis.
- Aplikasi siap untuk dijalankan dan diuji.

## Teknologi

- Flutter
- Dart
- Material Design

