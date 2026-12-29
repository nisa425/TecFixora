# TecFixora

**Platform marketplace servis elektronik panggilan berbasis lokasi yang menghubungkan pemilik perangkat dengan teknisi terdekat.**


Tugas Pertemuan 12 (Implementasi MVP)
Mata Kuliah: Technopreneurship
Universitas Muhammadiyah Magelang
Dosen Pengampu: Agus Setiawan, M.Eng.

## Tautan Proyek

| Keterangan | Alamat |
|---|---|
| Repositori GitHub | https://github.com/nisa425/TecFixora |
| Papan kerja Trello | https://trello.com/b/ofTGTQzA/tecfixora-%F0%9F%94%A7 |
| Link Figma | https://www.figma.com/design/KnHzy2b1OnDvbacftu2x1C/servisin?node-id=0-1&t=GgY26vqYEDiW4gEk-1 |

## 1. Tentang Produk

TecFixora mempertemukan pemilik perangkat elektronik dengan teknisi servis terdekat. Jenis perangkat yang dilayani meliputi AC, mesin cuci, kulkas, TV dan audio, alat dapur, pompa air, serta perangkat listrik. Platform tidak mengerjakan servis secara langsung, tetapi membantu proses pencarian teknisi, pemesanan, pembayaran, dan pemantauan pesanan.

### Masalah yang Diselesaikan

Dari sisi pelanggan, masalah utamanya adalah sulitnya menemukan teknisi yang dekat dan terpercaya, harga servis yang tidak jelas sejak awal, serta tidak adanya cara memantau pekerjaan yang sedang berjalan.

Dari sisi teknisi, pesanan masih bergantung pada kenalan atau rekomendasi, pencatatan pekerjaan belum rapi, dan riwayat pelanggan tidak tersimpan dengan baik.

### Cara Kerja Pembayaran

Teknisi mengirim penawaran resmi melalui chat. Penawaran memuat ongkos kunjungan, biaya jasa servis, dan biaya layanan aplikasi. Pelanggan menyetujui penawaran tersebut, lalu membayar DP sebesar 30% dari biaya jasa ditambah biaya layanan aplikasi. Setelah pekerjaan selesai, pelanggan melunasi sisanya.

Contoh perhitungan dengan ongkos kunjungan Rp10.000, biaya jasa Rp65.000, dan biaya layanan Rp1.500:

- Total biaya: Rp76.500
- DP: (30% x Rp65.000) + Rp1.500 = Rp21.000
- Sisa pelunasan: Rp55.500

Mekanisme pembayaran dan escrow pada MVP masih berupa simulasi dengan data contoh, bukan transaksi sungguhan.

## 2. Tim dan Pembagian Tanggung Jawab

Pengerjaan proyek berlangsung bertahap. Seftian membangun fondasi aplikasi pelanggan, mulai dari desain antarmuka sampai kode Flutter awal. Aji melanjutkan sebagai technical lead, memperkuat fondasi teknis dan menyelesaikan alur transaksi. Nisa menyiapkan repositori dan mengerjakan modul akun serta pasca-pesanan. Pembagian ini mengikuti commit dan Pull Request yang tercatat di repositori.

| Anggota | Peran | Fokus tanggung jawab | Status |
|---|---|---|---|
| **Seftian Dita Fahresa** | Pengembang awal dan desainer antarmuka pelanggan | Desain tampilan pelanggan, kode Flutter awal, dokumentasi, tangkapan layar, workflow deploy | Selesai, fondasi sudah diserahkan |
| **Aji Setyo Pranoto** | Ketua dan technical lead | Fondasi teknis, alur jadwal sampai pelunasan dan ulasan, integrasi state, pengujian, review, dan merge | Selesai, PR #4 dan #5 sudah digabungkan |
| **Nabilah Nisa Hanifah** | Product/UI modul akun dan pasca-pesanan | Penyiapan repositori dan README, modul profil, pesanan, chat, garansi, dokumentasi lanjutan, pengujian tambahan | Berjalan, PR #6 masih terbuka |

### 2.1 Seftian Dita Fahresa - Pengembang Awal dan Desainer Antarmuka Pelanggan

Seftian menyiapkan desain tampilan pelanggan di folder `Tampilan-User/` sebagai acuan prototipe. Dari desain itu ia membangun kode Flutter awal untuk layar pelanggan di `Project APK TecFixora/lib/`, termasuk tema, widget bersama, data contoh, dan state awal aplikasi. Ia juga menyiapkan dokumentasi awal berupa README aplikasi, `PENGUMPULAN-P12.md`, `docs/PAPAN-KERJA-TRELLO.md`, `docs/CATATAN-UJI.md`, 12 tangkapan layar alur utama, dan workflow deploy.

Kontribusi di repositori: branch `Desain-Tampilan-User` (PR #1) dan `Aplikasi-TecFixora` (PR #3), dengan commit `cd18dff` dan `69c6911`.

### 2.2 Aji Setyo Pranoto - Ketua dan Technical Lead

Aji memperkuat fondasi teknis aplikasi dengan menambah dependency, mengatur izin Android dan iOS, membuat `LocalStore`, `InvoiceScreen`, data kategori, model bersama, dan pusat bantuan. Setelah fondasi siap, ia menyelesaikan alur transaksi pelanggan: pemilihan jadwal, pembayaran DP dengan beberapa metode, pelacakan, pelunasan, ulasan, dan pemilihan teknisi. Ia juga menyatukan state aplikasi, memperbaiki navigasi, menambah pengujian otomatis, lalu melakukan review dan merge Pull Request ke `main`.

Kontribusi di repositori: branch `fitur-fondasi` (PR #4) dan `fitur-alur-transaksi` (PR #5), dengan commit `ce05c7d` dan `14312fb`.

### 2.3 Nabilah Nisa Hanifah - Product/UI Modul Akun dan Pasca-Pesanan

Nisa menyiapkan repositori dan README awal proyek. Saat ini ia mengerjakan modul profil pelanggan, yaitu halaman profil utama dan sub-halaman profil. Modul pesanan, daftar chat, klaim garansi, dokumentasi lanjutan, dan pengujian tambahan masuk dalam lingkup tanggung jawabnya dan masih berjalan.

Kontribusi di repositori: commit `90c7da3` dan `d7d1e60`, serta branch `update-profil` (PR #6, masih terbuka) yang mengubah `profile_screen.dart` dan `profile_subpages.dart`.

### 2.4 Pemetaan ke Kartu Sprint

| Kartu sprint | Pengerjaan awal | Penyempurnaan | Status |
|---|---|---|---|
| Beranda dan kerangka navigasi 4 tab | Seftian | Aji: aksi header, notifikasi, escrow, filter kategori | Selesai |
| Alur pilih layanan: kategori, teknisi, jadwal | Seftian | Aji: validasi jadwal, data kategori, alamat | Selesai |
| Chat dan penawaran resmi | - | Nisa | Selesai |
| Pembayaran DP 30% dan status pembayaran | Seftian | Aji: multi-metode, VA dan e-wallet, hitung mundur, kedaluwarsa | Selesai |
| Pelacakan teknisi, pelunasan, dan ulasan | Seftian | Aji: pelacakan manual, invoice, tombol telepon, rating wajib | Selesai |
| Pesanan, daftar chat, profil, klaim garansi | Seftian (fondasi) | Nisa: profil pada PR #6, sisanya menyusul | Selesai |

## 3. Bentuk MVP dan Alasannya

### Asumsi Paling Berisiko

Pemilik perangkat elektronik bersedia memakai TecFixora untuk mencari teknisi, memesan, menyetujui penawaran, dan membayar DP, dibandingkan menghubungi teknisi secara langsung di luar aplikasi.

### Bentuk MVP yang Dipilih

MVP dibuat sebagai prototipe interaktif yang dapat diklik dan diuji oleh pengguna. Prototipe menampilkan alur utama pelanggan, mulai dari mencari teknisi, memilih layanan dan lokasi, melihat penawaran harga, sampai melakukan simulasi pembayaran DP.

### Alasan Pemilihan

Prototipe interaktif dipilih karena dapat digunakan untuk menguji apakah pengguna memahami alur aplikasi dan mampu menyelesaikan pemesanan secara mandiri. Dengan data contoh, tim dapat menguji pengalaman pengguna tanpa harus membangun sistem teknisi, pembayaran, dan pengelolaan data secara nyata.

### Sprint Goal

Pelanggan dapat mencari teknisi terdekat, memilih layanan dan lokasi, menyetujui penawaran harga dengan DP, serta memahami proses pemantauan pesanan melalui prototipe TecFixora.

## 4. Cara Menjalankan atau Membuka MVP

### Struktur Singkat Repositori

```text
TecFixora/
├── Project APK TecFixora/     # aplikasi Flutter sisi pelanggan (TecFixora)
│   ├── lib/                   # kode aplikasi
│   ├── test/                  # pengujian otomatis
│   ├── tool/                  # skrip bantu
│   └── docs/screenshots/      # 12 tangkapan layar alur utama
├── Tampilan-User/             # prototipe desain antarmuka pelanggan
└── README.md
```

### Melalui GitHub

```bash
git clone https://github.com/nisa425/TecFixora.git
cd TecFixora
cd "Project APK TecFixora"
```

### Menjalankan Prototipe

Prototipe sisi pelanggan dibuat sebagai aplikasi Flutter di folder `Project APK TecFixora/`.

1. Pasang Flutter 3.27+ atau Dart 3.13+. Pengujian terakhir memakai Flutter 3.47.4.
2. Jalankan perintah berikut:

   ```bash
   flutter pub get
   flutter run -d chrome        # atau: flutter run -d windows
   ```

3. Untuk mode ponsel di browser, buka DevTools (F12), aktifkan mode perangkat, lalu pilih layar 390 x 844.
4. Alur utama yang dapat dicoba:
   Beranda > Servis AC > Lanjut Cari Teknisi Terdekat > Pilih & Pesan > Konfirmasi & Lanjut Bayar DP > Bayar DP Sekarang > Saya Sudah Bayar (simulasi) > Lacak Teknisi Sekarang > Majukan tahap (mode demo) sampai tahap akhir > Konfirmasi & Pelunasan > isi rating > Bayar & Kirim Ulasan.
5. Perintah pemeriksaan:

   ```bash
   flutter analyze   # harus "No issues found!"
   flutter test      # 5 tes otomatis, termasuk alur penuh
   flutter build web --release --base-href /TecFixora/
   ```

Tangkapan layar alur utama tersedia di `Project APK TecFixora/docs/screenshots/` dan dapat dibuat ulang dengan:

```bash
flutter test --update-goldens tool/screenshot_test.dart
```

### Tools yang Digunakan

- **Google Stitch** untuk membantu pembuatan desain dan tampilan prototipe.
- **Flutter** untuk implementasi aplikasi pelanggan di web, Android, dan Windows.
- **GitHub** untuk menyimpan kode, mengelola branch, Pull Request, dan riwayat kontribusi.
- **Trello** untuk mengelola pembagian tugas dan progres pekerjaan.

Data teknisi, nama pelanggan, harga, dan alamat pada prototipe merupakan data contoh. Kunci API dan kata sandi tidak disimpan di repositori. Jika memakai file `.env`, pastikan file tersebut tidak ikut diunggah.

## 5. Alur Kerja Tim Menggunakan Git

Setiap anggota mengerjakan tugas melalui branch masing-masing agar perubahan tidak saling bertabrakan.

1. Ambil versi terbaru dari branch utama.

   ```bash
   git switch main
   git pull
   ```

2. Buat branch sesuai tugas.

   ```bash
   git switch -c nama-branch
   ```

3. Simpan perubahan.

   ```bash
   git add .
   git commit -m "Menambahkan fitur sesuai tugas"
   ```

4. Kirim branch ke GitHub.

   ```bash
   git push -u origin nama-branch
   ```

5. Buat Pull Request dari branch masing-masing menuju `main`.
6. Minta anggota lain melakukan review.
7. Perbaiki jika ada masukan.
8. Merge setelah Definition of Done terpenuhi.

## 6. Definition of Done

Sebuah tugas dapat dipindahkan ke kolom Done apabila memenuhi ketentuan berikut.

- [ ] Semua halaman atau fitur pada checklist tugas sudah selesai.
- [ ] Kode sudah dikirim ke GitHub.
- [ ] Pull Request sudah dibuat dan direview anggota lain.
- [ ] Perubahan sudah digabungkan ke branch `main`.
- [ ] Tampilan sudah dicoba melalui browser.
- [ ] Tampilan sudah diperiksa melalui perangkat ponsel.
- [ ] Hasil pengerjaan sesuai desain dan kebutuhan proyek.
- [ ] Tidak ada kunci API atau kata sandi di repositori.
- [ ] Hasil pengerjaan sudah diperiksa oleh Product Owner.

## 7. Catatan Pengujian

### A. Pemeriksaan Mandiri

Sebelum pengujian kepada pengguna, tim memeriksa alur utama MVP.

| Pemeriksaan | Hasil |
|---|---|
| Alur utama dari pencarian teknisi sampai simulasi pembayaran DP | Lulus pada `flutter test` (5 tes otomatis) |
| Input kosong atau tidak sesuai | Jadwal kosong sudah ditolak otomatis, kasus lain belum diperiksa manual |
| Tampilan melalui perangkat atau browser lain | Belum diperiksa |

Hasil pemeriksaan akan diperbarui setelah pengujian manual dilakukan.

### B. Pengujian kepada Pengguna

Pengujian direncanakan kepada minimal tiga orang di luar anggota kelompok. Penguji diminta mencoba prototipe tanpa dibantu anggota tim, sementara tim mengamati proses penggunaan dan mencatat kesulitan.

Tugas yang diberikan:

> "Cari teknisi untuk servis AC, pilih teknisi, setujui penawaran harga, lalu lakukan simulasi pembayaran DP."

| Pengguna | Tugas | Berhasil? | Hambatan | Perbaikan yang direncanakan |
|---|---|---|---|---|
| P1 | Mencari teknisi, menyetujui penawaran, simulasi DP | Belum diuji | - | - |
| P2 | Mencari teknisi, menyetujui penawaran, simulasi DP | Belum diuji | - | - |
| P3 | Mencari teknisi, menyetujui penawaran, simulasi DP | Belum diuji | - | - |

## 8. Fitur yang Sengaja Belum Dibuat

MVP difokuskan untuk menguji alur utama pelanggan, sehingga beberapa fitur belum dikembangkan penuh.

| Fitur | Alasan |
|---|---|
| Pembayaran DP sungguhan | Masih berupa simulasi dengan data contoh. |
| Escrow atau rekening bersama sungguhan | Membutuhkan integrasi penyedia pembayaran dan mekanisme keamanan tambahan. |
| Pelacakan teknisi real-time dengan GPS | Membutuhkan integrasi lokasi dan pengembangan sistem tambahan. |
| Verifikasi identitas teknisi secara penuh | Belum menjadi fokus pengujian prototipe. |
| Sistem sengketa dan komplain lengkap | Dapat dikembangkan pada tahap berikutnya. |
| Layanan servis darurat | Merupakan fitur pengembangan lanjutan. |
| Langganan servis berkala | Belum menjadi prioritas MVP. |
| Diagnosis awal menggunakan AI | Fitur tambahan setelah MVP dievaluasi. |
| Pengujian kepada minimal tiga pengguna | Belum dilakukan dan perlu diselesaikan sebelum validasi dinyatakan selesai. |

## 9. Dokumentasi Alur Utama

Semua gambar berada di folder `Project APK TecFixora/docs/screenshots/`.

<p align="center">
  <img src="Project%20APK%20TecFixora/docs/screenshots/01-beranda.png" width="240" alt="Beranda TecFixora">
</p>

| 1. Beranda | 2. Pilih Layanan dan Lokasi | 3. Pilih Teknisi |
|---|---|---|
| <img src="Project%20APK%20TecFixora/docs/screenshots/01-beranda.png" width="220" alt="Beranda"> | <img src="Project%20APK%20TecFixora/docs/screenshots/02-pilih-layanan.png" width="220" alt="Pilih layanan"> | <img src="Project%20APK%20TecFixora/docs/screenshots/03-pilih-teknisi.png" width="220" alt="Pilih teknisi"> |

| 4. Chat dan Penawaran | 5. Pembayaran DP | 6. Lacak Teknisi |
|---|---|---|
| <img src="Project%20APK%20TecFixora/docs/screenshots/04-chat-penawaran.png" width="220" alt="Chat penawaran"> | <img src="Project%20APK%20TecFixora/docs/screenshots/05-pembayaran-dp.png" width="220" alt="Pembayaran DP"> | <img src="Project%20APK%20TecFixora/docs/screenshots/06-lacak-teknisi.png" width="220" alt="Lacak teknisi"> |

| 7. Pelunasan dan Ulasan | 8. Daftar Pesanan | 9. Profil |
|---|---|---|
| <img src="Project%20APK%20TecFixora/docs/screenshots/07-pelunasan-ulasan.png" width="220" alt="Pelunasan dan ulasan"> | <img src="Project%20APK%20TecFixora/docs/screenshots/08-pesanan.png" width="220" alt="Daftar pesanan"> | <img src="Project%20APK%20TecFixora/docs/screenshots/09-profil.png" width="220" alt="Profil"> |

| 10. Klaim Garansi | 11. Klaim Berhasil | 12. Lacak Garansi |
|---|---|---|
| <img src="Project%20APK%20TecFixora/docs/screenshots/10-klaim-garansi.png" width="220" alt="Klaim garansi"> | <img src="Project%20APK%20TecFixora/docs/screenshots/11-klaim-berhasil.png" width="220" alt="Klaim berhasil"> | <img src="Project%20APK%20TecFixora/docs/screenshots/12-lacak-garansi.png" width="220" alt="Lacak garansi"> |

## 10. Papan Kerja Tim

Papan kerja tim memakai Trello untuk mengelola pembagian tugas dan memantau progres.

https://trello.com/b/ofTGTQzA/tecfixora-%F0%9F%94%A7

Papan kerja memiliki tiga kolom utama:

- **To Do:** tugas yang belum dikerjakan.
- **Doing:** tugas yang sedang dikerjakan.
- **Done:** tugas yang sudah selesai dan memenuhi Definition of Done.

### Kartu Sprint dan Penanggung Jawab

| Kartu | Penanggung jawab utama | Status |
|---|---|---|
| Beranda dan kerangka navigasi 4 tab | Seftian (fondasi), Aji (penyempurnaan) | Done |
| Alur pilih layanan: kategori, teknisi, jadwal | Seftian (fondasi), Aji (penyempurnaan) | Done |
| Chat dan penawaran resmi | Nisa | To Do / Done |
| Pembayaran DP 30% dan status pembayaran | Seftian (fondasi), Aji (penyempurnaan) | Done |
| Pelacakan teknisi, pelunasan, dan ulasan | Seftian (fondasi), Aji (penyempurnaan) | Done |
| Pesanan, daftar chat, profil, klaim garansi | Nisa (profil dan lanjutan), Seftian (fondasi) | Done |

---

**TecFixora - Memudahkan Pemilik Perangkat Menemukan Teknisi Terdekat.**

Universitas Muhammadiyah Magelang
Program Studi Teknik Informatika
Mata Kuliah Technopreneurship
