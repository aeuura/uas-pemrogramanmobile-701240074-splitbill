# SplitBill

Aplikasi mobile Flutter untuk membagi tagihan bersama teman. Setiap orang
mencatat pesanannya, lalu pajak dan charge opsional langsung dibagi sehingga
tidak perlu menghitung ulang.

## Masalah yang diselesaikan
Saat makan bersama, menghitung bagian tiap orang beserta pajak dan biaya
layanan sering membingungkan dan memakan waktu. SplitBill menghitungnya otomatis.

## Identitas
- Nama: Aura Mughniyyah Syanti
- NIM: 701240074
- Kelas: SI 5C
- Mata kuliah: Pemrograman Mobile

## Fitur
- Buat tagihan: nama tagihan, anggota, dan pesanan tiap orang
- Pajak (persen) dan charge (persen atau nominal) yang bisa diaktifkan opsional
- Hasil pembagian per orang yang sudah termasuk pajak dan charge
- Simpan, ubah, dan hapus tagihan (dengan dialog konfirmasi)
- Tandai lunas, tagihan lunas masuk ke Riwayat
- Pencarian tagihan
- Nama pengguna yang bisa diubah di halaman Profil
- Data tersimpan permanen dengan SQLite
- Penanganan keadaan memuat, kosong, dan galat
- Unit test untuk hitungan pembagian tagihan

## Screenshot
| Beranda | Buat Tagihan | Hasil |
|---|---|---|
| ![](screenshots/beranda.jpeg) | ![](screenshots/buat-tagihan.jpeg) | ![](screenshots/hasil.jpeg) |

| Tagihan | Detail | Riwayat | Profil |
|---|---|---|---|
| ![](screenshots/tagihan.jpeg) | ![](screenshots/detail.jpeg) | ![](screenshots/riwayat.jpeg) | ![](screenshots/profil.jpeg) |

## Teknologi
- Flutter 3.47.9, Dart 3.13.7, Material 3
- provider (state management)
- sqflite dan path (penyimpanan SQLite)
- shared_preferences (penyimpanan nama pengguna)
- flutter_launcher_icons (ikon aplikasi)

## Cara menjalankan
1. Pasang Flutter, lalu `git clone` repositori ini
2. `flutter pub get`
3. Sambungkan HP Android atau emulator (SQLite tidak jalan di Chrome)
4. `flutter run`

## Unduhan dan video
- APK: - APK: [Unduh SplitBill v1.0.0](https://github.com/aeuura/uas-pemrogramanmobile-701240074-splitbill/releases/tag/v1.0.0) 
- Video penjelasan: (https://youtu.be/cAGEriBxD-U?is=G9IDQpqXvre_T5JM)

## Catatan pemakaian AI
Sebagian kode dibantu AI (Claude). Bagian yang dibantu dijelaskan di laporan.