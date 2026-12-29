# TecFixora — Aplikasi Pesan Jasa Servis Elektronik

**TecFixora** merupakan platform marketplace servis elektronik panggilan berbasis lokasi yang menghubungkan pemilik perangkat elektronik dengan teknisi terdekat. Aplikasi membantu pelanggan mencari teknisi, memilih layanan, mengatur jadwal, menerima penawaran harga, melakukan simulasi pembayaran DP, dan memantau proses pesanan.

Proyek ini dikembangkan untuk memenuhi tugas mata kuliah **Technopreneurship — Pertemuan 12: Implementasi MVP** di Universitas Muhammadiyah Magelang.

## Tautan Proyek

| Keterangan | Tautan |
|---|---|
| Repositori GitHub | https://github.com/nisa425/TecFixora |
| Papan kerja Trello | https://trello.com/b/ofTGTQzA/tecfixora-%F0%9F%94%A7 |
| Dokumentasi tangkapan layar | `Project APK TecFixora/docs/screenshots/` |

## 1. Nama Produk dan Kegunaan

**TecFixora** adalah platform yang mempertemukan pemilik perangkat elektronik dengan teknisi servis terdekat. Jenis perangkat yang dilayani meliputi AC, mesin cuci, kulkas, TV dan audio, alat dapur, pompa air, serta perangkat listrik.

Platform ini tidak melakukan pekerjaan servis secara langsung, tetapi menyediakan fasilitas untuk membantu pelanggan dalam mencari teknisi, melakukan pemesanan, menyepakati penawaran harga, melakukan pembayaran, dan memantau pesanan.

### Masalah yang Diselesaikan

Dari sisi pelanggan, TecFixora membantu mengatasi kesulitan menemukan teknisi terdekat dan terpercaya, ketidakjelasan biaya servis, serta keterbatasan informasi mengenai perkembangan pekerjaan.

Dari sisi teknisi, platform membantu memperluas jangkauan pelanggan, memperoleh pesanan, dan mengelola komunikasi serta riwayat pekerjaan dengan lebih teratur.

### Mekanisme Pembayaran

Teknisi memberikan penawaran resmi melalui fitur chat. Penawaran mencakup ongkos kunjungan, biaya jasa servis, dan biaya layanan aplikasi.

Setelah menyetujui penawaran, pelanggan melakukan pembayaran DP sebesar 30% dari biaya jasa ditambah biaya layanan aplikasi. Sisa pembayaran dilunasi setelah pekerjaan servis selesai.

Contoh perhitungan:

- Ongkos kunjungan: Rp10.000
- Biaya jasa: Rp65.000
- Biaya layanan aplikasi: Rp1.500
- Total biaya: Rp76.500
- DP: (30% × Rp65.000) + Rp1.500 = Rp21.000
- Sisa pelunasan: Rp55.500

**Catatan:** Mekanisme pembayaran dan escrow pada MVP masih berupa simulasi menggunakan data contoh, bukan transaksi sungguhan.

## 2. Anggota Tim dan Pembagian Tanggung Jawab

Pengembangan TecFixora dilakukan secara bertahap oleh tiga anggota kelompok dengan pembagian tanggung jawab berdasarkan kontribusi dan riwayat pengerjaan di repositori GitHub.

| Anggota | Peran | Fokus Tanggung Jawab | Status |
|---|---|---|---|
| Seftian Dita Fahresa | Pengembang awal dan desainer antarmuka pelanggan | Desain UI, kode Flutter awal, dokumentasi, tangkapan layar, dan workflow deploy | Selesai |
| Aji Setyo Pranoto | Ketua dan technical lead | Fondasi teknis, alur transaksi, integrasi state, pengujian, review, dan merge | Selesai |
| Nabilah Nisa Hanifah | Product/UI modul akun dan pasca-pesanan | Penyiapan repositori dan README, modul profil, pesanan, chat, garansi, dokumentasi, dan pengujian tambahan | Berjalan |

### 2.1 Seftian Dita Fahresa

Seftian mengerjakan desain antarmuka pelanggan sebagai acuan pengembangan aplikasi. Selanjutnya, ia membangun kode Flutter awal yang mencakup tampilan pelanggan, tema, widget bersama, data contoh, dan state awal aplikasi.

Ia juga menyiapkan dokumentasi awal, tangkapan layar alur utama, serta workflow deploy.

Kontribusi repositori:
- Branch `Desain-Tampilan-User` (PR #1).
- Branch `Aplikasi-TecFixora` (PR #3).

### 2.2 Aji Setyo Pranoto

Aji bertanggung jawab memperkuat fondasi teknis aplikasi dan menyelesaikan alur transaksi pelanggan. Pengerjaannya meliputi pemilihan jadwal, pembayaran DP dengan beberapa metode, pelacakan pesanan, pelunasan, pemberian ulasan, dan pemilihan teknisi.

Ia juga melakukan integrasi state aplikasi, perbaikan navigasi, penambahan pengujian otomatis, serta review dan penggabungan Pull Request.

Kontribusi repositori:
- Branch `fitur-fondasi` (PR #4).
- Branch `fitur-alur-transaksi` (PR #5).

Kedua Pull Request telah digabungkan ke branch `main`.

### 2.3 Nabilah Nisa Hanifah

Nisa bertanggung jawab dalam penyiapan repositori, README awal, serta pengembangan modul akun dan pasca-pesanan.

Pengerjaan mencakup halaman profil pelanggan dan sub-halaman profil. Selain itu, lingkup tanggung jawabnya meliputi modul pesanan, daftar chat, klaim garansi, dokumentasi lanjutan, dan pengujian tambahan.

Kontribusi repositori:
- Commit `90c7da3` dan `d7d1e60`.
- Branch `update-profil` (PR #6).

Pull Request #6 masih dalam proses pengerjaan dan review.

## 3. Bentuk MVP dan Alasannya

### Asumsi Paling Berisiko

Pemilik perangkat elektronik bersedia menggunakan TecFixora untuk mencari teknisi, melakukan pemesanan, menyetujui penawaran harga, dan membayar DP dibandingkan menghubungi teknisi secara langsung di luar aplikasi.

### Bentuk MVP yang Dipilih

MVP dikembangkan dalam bentuk prototipe interaktif menggunakan Flutter yang memungkinkan pengguna mencoba alur utama aplikasi pelanggan.

Pengguna dapat mencoba proses pencarian teknisi, pemilihan layanan dan lokasi, penerimaan penawaran harga, hingga simulasi pembayaran DP.

### Alasan Pemilihan

Prototipe interaktif dipilih karena dapat digunakan untuk menguji pemahaman pengguna terhadap alur aplikasi dan kemudahan dalam menyelesaikan pemesanan.

Dengan menggunakan data contoh, tim dapat mengevaluasi pengalaman pengguna tanpa harus membangun sistem teknisi, pembayaran, dan pengelolaan data secara nyata.

### Sprint Goal

Pelanggan dapat mencari teknisi terdekat, memilih layanan dan lokasi, menyetujui penawaran harga dengan pembayaran DP, serta memahami proses pemantauan pesanan melalui prototipe TecFixora.

## 4. Cara Menjalankan atau Membuka MVP

### Melalui GitHub

Unduh repositori proyek menggunakan perintah berikut:

```bash
git clone https://github.com/nisa425/TecFixora.git
cd TecFixora
cd "Project APK TecFixora"
```

### Menjalankan Aplikasi

Aplikasi sisi pelanggan dikembangkan menggunakan Flutter.

Persyaratan pengembangan:
- Flutter 3.47.4.
- Dart 3.13.3.

Jalankan perintah berikut melalui terminal:

```bash
flutter pub get
flutter run -d chrome
```

Aplikasi juga dapat dijalankan melalui Windows dengan perintah:

```bash
flutter run -d windows
```

Untuk mencoba tampilan dalam ukuran ponsel melalui browser, buka DevTools menggunakan F12, aktifkan mode perangkat, kemudian pilih ukuran layar 390 × 844.

### Alur Utama yang Dapat Dicoba

Beranda → Servis AC → Lanjut Cari Teknisi Terdekat → Pilih & Pesan → Konfirmasi & Lanjut Bayar DP → Bayar DP Sekarang → Saya Sudah Bayar (simulasi) → Lacak Teknisi Sekarang → Majukan tahap (mode demo) sampai tahap akhir → Konfirmasi & Pelunasan → Isi rating → Bayar & Kirim Ulasan.

### Perintah Pemeriksaan

Untuk memeriksa kode dan menjalankan pengujian otomatis, gunakan:

```bash
flutter analyze
flutter test
flutter build web --release --base-href /TecFixora/
```

Hasil pemeriksaan analisis kode diharapkan menunjukkan `No issues found!`.

Pengujian otomatis mencakup lima tes, termasuk pengujian alur utama aplikasi.

## 5. Definition of Done Tim

Sebuah pekerjaan dapat dipindahkan ke kolom Done apabila memenuhi ketentuan berikut:

1. Halaman atau fitur sesuai dengan checklist tugas telah selesai.
2. Kode telah dikirim ke GitHub melalui branch masing-masing.
3. Pull Request telah dibuat dan mendapatkan review anggota lain.
4. Perubahan telah digabungkan ke branch `main`.
5. Tampilan telah dicoba melalui browser.
6. Tampilan telah diperiksa melalui perangkat ponsel.
7. Hasil pengerjaan sesuai dengan desain dan kebutuhan proyek.
8. Tidak terdapat kunci API atau kata sandi di dalam repositori.
9. Hasil pengerjaan telah diperiksa oleh Product Owner.

## 6. Catatan Pengujian

### 6.1 Pemeriksaan Mandiri

Sebelum pengujian kepada pengguna, tim melakukan pemeriksaan terhadap alur utama MVP.

| Pemeriksaan | Hasil |
|---|---|
| Alur utama dari pencarian teknisi sampai simulasi pembayaran DP | Lulus pada `flutter test` (5 tes otomatis) |
| Input kosong atau tidak sesuai | Jadwal kosong telah ditolak otomatis, sedangkan kasus lainnya belum diperiksa secara manual |
| Tampilan melalui perangkat atau browser lain | Belum diperiksa |

### 6.2 Pengujian kepada Pengguna

Pengujian kepada pengguna direncanakan melibatkan minimal tiga orang di luar anggota kelompok.

Pengguna diminta mencoba prototipe tanpa bantuan anggota tim. Selama proses tersebut, tim mengamati cara pengguna berinteraksi dengan aplikasi dan mencatat kendala yang ditemukan.

Tugas yang diberikan:

> "Cari teknisi untuk servis AC, pilih teknisi, setujui penawaran harga, lalu lakukan simulasi pembayaran DP."

| Pengguna | Tugas | Hasil | Hambatan | Perbaikan |
|---|---|---|---|---|
| P1 | Mencari teknisi, menyetujui penawaran, simulasi DP | Belum diuji | - | - |
| P2 | Mencari teknisi, menyetujui penawaran, simulasi DP | Belum diuji | - | - |
| P3 | Mencari teknisi, menyetujui penawaran, simulasi DP | Belum diuji | - | - |

Pengujian kepada pengguna belum dilakukan sehingga validasi pengalaman pengguna belum dapat dinyatakan selesai.

## 7. Fitur yang Sengaja Belum Dibuat

MVP difokuskan untuk menguji alur utama pelanggan. Oleh karena itu, beberapa fitur belum dikembangkan secara penuh.

| Fitur | Alasan |
|---|---|
| Pembayaran DP sungguhan | Masih menggunakan simulasi dan data contoh. |
| Escrow atau rekening bersama sungguhan | Membutuhkan integrasi penyedia pembayaran dan mekanisme keamanan tambahan. |
| Pelacakan teknisi secara real-time menggunakan GPS | Membutuhkan integrasi layanan lokasi dan pengembangan sistem tambahan. |
| Verifikasi identitas teknisi secara penuh | Belum menjadi fokus pengujian prototipe. |
| Sistem sengketa dan komplain lengkap | Dapat dikembangkan pada tahap berikutnya. |
| Layanan servis darurat | Merupakan fitur pengembangan lanjutan. |
| Langganan servis berkala | Belum menjadi prioritas MVP. |
| Diagnosis awal menggunakan AI | Dapat dikembangkan setelah MVP dievaluasi. |
| Pengujian kepada minimal tiga pengguna | Belum dilakukan dan perlu diselesaikan sebelum validasi dinyatakan selesai. |

## 8. Papan Kerja Tim

Papan kerja tim menggunakan Trello untuk mengatur pembagian tugas dan memantau perkembangan pengerjaan proyek.

**Tautan Trello:**

https://trello.com/b/ofTGTQzA/tecfixora-%F0%9F%94%A7

Papan kerja digunakan untuk mengelompokkan tugas berdasarkan status pengerjaan, mulai dari tugas yang belum dikerjakan, sedang dikerjakan, hingga selesai.

### Kartu Sprint dan Penanggung Jawab

| Kartu Sprint | Penanggung Jawab | Status |
|---|---|---|
| Beranda dan kerangka navigasi 4 tab | Seftian dan Aji | Done |
| Alur pilih layanan: kategori, teknisi, jadwal | Seftian dan Aji | Done |
| Chat dan penawaran resmi | Nisa | Done |
| Pembayaran DP 30% dan status pembayaran | Seftian dan Aji | Done |
| Pelacakan teknisi, pelunasan, dan ulasan | Seftian dan Aji | Done |
| Pesanan, daftar chat, profil, dan klaim garansi | Nisa dan Seftian | Done |

## 9. Dokumentasi Tangkapan Layar

Dokumentasi tangkapan layar digunakan untuk menunjukkan hasil implementasi antarmuka dan alur utama aplikasi TecFixora.

Seluruh gambar tersedia di folder:

`Project APK TecFixora/docs/screenshots/`

Terdapat 12 tangkapan layar yang mencakup:

| No. | Dokumentasi |
|---|---|
| 1 | Beranda |
| 2 | Pilih layanan dan lokasi |
| 3 | Pilih teknisi |
| 4 | Chat dan penawaran |
| 5 | Pembayaran DP |
| 6 | Lacak teknisi |
| 7 | Pelunasan dan ulasan |
| 8 | Daftar pesanan |
| 9 | Profil |
| 10 | Form klaim garansi |
| 11 | Klaim berhasil |
| 12 | Lacak kunjungan garansi |

Tangkapan layar dapat dibuat ulang menggunakan perintah:

```bash
flutter test --update-goldens tool/screenshot_test.dart
```

## 10. Tools yang Digunakan

| Tools | Kegunaan |
|---|---|
| Google Stitch | Membantu pembuatan desain dan tampilan prototipe. |
| Flutter | Mengimplementasikan aplikasi pelanggan pada platform web, Android, dan Windows. |
| GitHub | Menyimpan kode, mengelola branch, Pull Request, dan riwayat kontribusi. |
| Trello | Mengelola pembagian tugas dan memantau progres pengerjaan. |

Data teknisi, nama pelanggan, harga, dan alamat pada prototipe merupakan data contoh. Kunci API dan kata sandi tidak disimpan di dalam repositori.

---

**TecFixora — Memudahkan Pemilik Perangkat Menemukan Teknisi Terdekat.**

Universitas Muhammadiyah Magelang  
Program Studi Teknik Informatika  
Mata Kuliah Technopreneurship
