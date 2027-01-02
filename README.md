# 🐾 PawCare – Aplikasi Perawatan Hewan Peliharaan

PawCare merupakan aplikasi berbasis Flutter yang dirancang untuk membantu pemilik hewan peliharaan dalam memenuhi dan mengelola berbagai kebutuhan hewan kesayangannya dalam satu aplikasi.

Aplikasi ini menyediakan berbagai layanan, mulai dari toko perlengkapan hewan, pemesanan grooming, pengelolaan kesehatan hewan, hingga konsultasi dengan dokter hewan.

## 📌 Tentang PawCare

PawCare bertujuan untuk memberikan kemudahan kepada pemilik hewan peliharaan dalam mengakses layanan perawatan hewan secara praktis dan terorganisir.

Aplikasi ini menggunakan tampilan sederhana dengan kombinasi warna cokelat dan krem agar memberikan kesan hangat, nyaman, dan ramah bagi pengguna.

## ✨ Fitur Aplikasi

1. **Login dan Registrasi**
   - Membuat akun menggunakan nama, email, dan password.
   - Masuk ke aplikasi menggunakan akun yang telah terdaftar.

2. **Dashboard**
   - Menampilkan halaman utama aplikasi.
   - Menampilkan berbagai layanan dan produk unggulan.

3. **Pet Shop**
   - Melihat berbagai produk kebutuhan hewan peliharaan.
   - Melihat detail produk.
   - Menambahkan produk ke keranjang belanja.

4. **Keranjang Belanja**
   - Melihat produk yang telah ditambahkan.
   - Menambah dan mengurangi jumlah produk.
   - Menghapus produk dari keranjang.
   - Melakukan simulasi checkout.

5. **Layanan Grooming**
   - Memilih berbagai jenis layanan grooming.
   - Melakukan pemesanan jadwal grooming.

6. **Riwayat Booking**
   - Melihat daftar pemesanan grooming.
   - Menghapus riwayat pemesanan.

7. **Pet Health**
   - Menambahkan data hewan peliharaan.
   - Mengubah dan menghapus data hewan.
   - Menambahkan catatan kesehatan hewan.
   - Mengelola riwayat kesehatan hewan.

8. **Konsultasi Dokter Hewan**
   - Melihat daftar dokter hewan yang tersedia pada aplikasi.
   - Memilih dokter untuk konsultasi.
   - Mengirim permintaan konsultasi.
   - Melihat riwayat konsultasi.

9. **Profil Pengguna**
   - Melihat informasi akun.
   - Mengubah nama pengguna.
   - Mengubah password.
   - Keluar dari aplikasi.

10. **Notifikasi**
    - Mendapatkan notifikasi setelah melakukan booking grooming.
    - Mendapatkan notifikasi setelah mengirim permintaan konsultasi.
    - Menandai notifikasi sebagai sudah dibaca.
    - Menghapus notifikasi.

## 🛠️ Teknologi yang Digunakan

- **Flutter** – Framework untuk pengembangan aplikasi.
- **Dart** – Bahasa pemrograman.
- **SharedPreferences** – Penyimpanan data secara lokal.
- **Material UI** – Komponen antarmuka aplikasi.
- **Visual Studio Code** – Editor untuk pengembangan aplikasi.

## 📱 Platform

Aplikasi PawCare dikembangkan untuk dua platform:

- Android
- Web

## 📂 Struktur Folder Project

```text
lib/
├── core/
│   ├── constants/
│   └── theme/
├── models/
├── services/
└── screens/
```

## 🚀 Cara Menjalankan Aplikasi

### 1. Persiapan

Pastikan perangkat telah memiliki:
- Flutter SDK
- Dart SDK
- Visual Studio Code
- Google Chrome (untuk menjalankan versi web)

### 2. Clone Repository

```bash
git clone https://github.com/ela-chils/pawcare.git
```

### 3. Masuk ke Folder Project

```bash
cd pawcare
```

### 4. Install Dependencies

```bash
flutter pub get
```

### 5. Menjalankan Aplikasi Web

```bash
flutter run -d chrome --web-port=5001
```

Kemudian buka browser dan akses:

```text
http://localhost:5001
```

### 6. Menjalankan Aplikasi Android

Hubungkan perangkat Android atau jalankan emulator, kemudian gunakan perintah:

```bash
flutter run
```

## 💾 Penyimpanan Data

Saat ini, PawCare menggunakan **SharedPreferences** sebagai media penyimpanan data secara lokal.

Data yang disimpan meliputi:
- Informasi akun pengguna.
- Data pemesanan grooming.
- Data hewan peliharaan.
- Catatan kesehatan hewan.
- Riwayat konsultasi.
- Data notifikasi.

Pengembangan aplikasi menggunakan pendekatan *local-first*, dengan rencana integrasi Supabase pada tahap pengembangan selanjutnya.

## 🎨 Desain Aplikasi

PawCare menggunakan konsep desain minimalis dengan perpaduan warna cokelat dan krem.

Pemilihan warna tersebut bertujuan untuk menciptakan tampilan yang hangat, nyaman, dan sesuai dengan tema perawatan hewan peliharaan.

## 👩‍💻 Pengembang

**Nama Proyek:** PawCare  
**Jenis Proyek:** Aplikasi Perawatan Hewan Peliharaan  
**Framework:** Flutter  
**Repository GitHub:** https://github.com/ela-chils/pawcare

Link Demo: https://youtu.be/wXg89M-BISA
Link Laporan: https://drive.google.com/file/d/1-0rQ8MF7vIJ1Hsw4yjwYGblPJAydAxpb/view?usp=sharing

---

*Dibuat dengan 🤎 dan 🐾 untuk perawatan hewan peliharaan yang lebih mudah.*
