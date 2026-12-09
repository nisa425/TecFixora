# TecFixora

**Platform marketplace servis elektronik panggilan berbasis lokasi yang menghubungkan pemilik perangkat dengan teknisi terdekat. Pelanggan dapat mencari teknisi, melakukan pemesanan, menyetujui penawaran harga, membayar DP, dan memantau proses servis.**

Tugas Pertemuan 12 (Implementasi MVP)  
Mata Kuliah: Technopreneurship  
Universitas Muhammadiyah Magelang  
Dosen Pengampu: Agus Setiawan, M.Eng.

## Tautan Proyek

| Tautan | Alamat |
|---|---|
| Repositori GitHub | https://github.com/nisa425/TecFixora |
| Papan Kerja Trello | https://trello.com/b/ofTGTQzA/tecfixora-%F0%9F%94%A7 |

---

## 1. Tentang Produk

TecFixora merupakan platform marketplace yang mempertemukan pemilik perangkat elektronik dengan teknisi servis terdekat. Jenis perangkat yang dapat dilayani meliputi AC, mesin cuci, kulkas, TV dan audio, alat dapur, pompa air, serta perangkat listrik.

TecFixora berperan sebagai perantara antara pelanggan dan teknisi. Platform tidak mengerjakan servis secara langsung, tetapi membantu proses pencarian teknisi, pemesanan, pembayaran, dan pemantauan pesanan.

### Masalah yang Ingin Diselesaikan

**Dari sisi pelanggan:**
- Sulit menemukan teknisi yang dekat dan terpercaya.
- Harga servis sering kali tidak jelas sejak awal.
- Kesulitan memantau proses pengerjaan servis.
- Tidak memiliki informasi yang jelas mengenai layanan dan teknisi.

**Dari sisi teknisi:**
- Mendapatkan pelanggan masih bergantung pada kenalan atau rekomendasi.
- Kesulitan mengelola pesanan servis.
- Catatan pekerjaan dan riwayat pelanggan belum tersimpan dengan baik.

### Cara Kerja Pembayaran

TecFixora menggunakan konsep pembayaran DP dan pelunasan.

1. Teknisi mengirimkan penawaran resmi melalui chat.
2. Penawaran berisi ongkos kunjungan, biaya jasa servis, dan biaya layanan aplikasi.
3. Pelanggan menyetujui penawaran dan membayar DP sebesar 30% dari nilai jasa, ditambah biaya layanan aplikasi.
4. Setelah servis selesai, pelanggan melakukan pelunasan.
5. Dana diteruskan kepada teknisi sesuai mekanisme pembayaran platform.

**Contoh perhitungan:**

- Ongkos kunjungan: Rp10.000
- Biaya jasa servis: Rp65.000
- Biaya layanan aplikasi: Rp1.500
- Total biaya: Rp76.500
- DP: Rp24.000
- Sisa pelunasan: Rp52.500

*Catatan: Mekanisme pembayaran dan escrow pada MVP masih berupa simulasi menggunakan data contoh, bukan transaksi sungguhan.*

## 2. Tim dan Pembagian Tugas Sprint

Setiap anggota memiliki tanggung jawab pada bagian tampilan yang berbeda agar pengerjaan tidak saling bertabrakan.

| Anggota | Peran | Tanggung Jawab |
|---|---|---|
| Aji Setyo Pranoto | Ketua | Pengembangan Tampilan Admin |
| Nabilah Nisa Hanifah | Anggota | Pengembangan Tampilan Tukang Servis |
| Seftian Dita Fahresa | Anggota | Pengembangan Tampilan User (Pelanggan) |

### A. Aji Setyo Pranoto – Tampilan Admin

Tugas pengembangan:
- Membuat halaman dashboard admin.
- Membuat halaman pengelolaan data pelanggan.
- Membuat halaman pengelolaan teknisi.
- Membuat halaman pengelolaan pesanan.
- Membuat halaman pemantauan transaksi.
- Membuat halaman laporan dan pengelolaan aplikasi.

Cabang Git: `fitur-pencarian-teknisi`

Pull Request: [Lihat Pull Request Aji](https://github.com/nisa425/TecFixora/pulls?q=is%3Apr+head%3Afitur-pencarian-teknisi)

### B. Nabilah Nisa Hanifah – Tampilan Tukang Servis

Tugas pengembangan:
- Membuat halaman dashboard tukang servis.
- Membuat halaman profil teknisi.
- Membuat halaman pesanan masuk.
- Membuat fitur menerima atau menolak pesanan.
- Membuat fitur penawaran harga.
- Membuat halaman detail pesanan.
- Membuat fitur pembaruan status servis.

Cabang Git: `fitur-chat-penawaran-dp`

Pull Request: [Lihat Pull Request Nabilah](https://github.com/nisa425/TecFixora/pulls?q=is%3Apr+head%3Afitur-chat-penawaran-dp)

### C. Seftian Dita Fahresa – Tampilan User

Tugas pengembangan:
- Membuat halaman utama pelanggan.
- Membuat halaman pencarian teknisi.
- Membuat halaman detail teknisi.
- Membuat halaman pemesanan servis.
- Membuat tampilan chat dengan teknisi.
- Membuat halaman status pesanan.
- Membuat halaman riwayat pesanan.
- Membuat halaman profil akun.

Cabang Git: `fitur-pelacakan-pelunasan-riwayat`

Pull Request: [Lihat Pull Request Seftian](https://github.com/nisa425/TecFixora/pulls?q=is%3Apr+head%3Afitur-pelacakan-pelunasan-riwayat)

## 3. Bentuk MVP dan Alasannya

### Asumsi Paling Berisiko

Pemilik perangkat elektronik bersedia menggunakan aplikasi TecFixora untuk mencari teknisi, melakukan pemesanan, menyetujui penawaran harga, dan melanjutkan proses pembayaran DP dibandingkan menghubungi teknisi secara langsung di luar aplikasi.

### Bentuk MVP yang Dipilih

MVP dibuat dalam bentuk **prototipe interaktif yang dapat diklik** dan diuji oleh pengguna.

Prototipe menampilkan alur utama pelanggan mulai dari mencari teknisi, memilih layanan dan lokasi, melihat penawaran harga, hingga melakukan simulasi pembayaran DP.

### Alasan Pemilihan MVP

Tim memilih prototipe interaktif karena dapat digunakan untuk menguji apakah pengguna memahami alur aplikasi dan mampu menyelesaikan proses pemesanan secara mandiri.

Dengan menggunakan data contoh, tim dapat menguji pengalaman pengguna tanpa harus membangun seluruh sistem teknisi, pembayaran, dan pengelolaan data secara nyata.

### Sprint Goal

Pelanggan dapat mencari teknisi terdekat, memilih layanan dan lokasi, menyetujui penawaran harga dengan DP, serta memahami proses pemantauan pesanan melalui prototipe TecFixora.

## 4. Cara Menjalankan atau Membuka MVP

### Melalui GitHub

Clone repository dengan perintah berikut:

```bash
git clone https://github.com/nisa425/TecFixora.git
cd TecFixora
```

**Cara membuka atau menjalankan prototipe:**

Prototipe TecFixora sisi pelanggan dibuat sebagai aplikasi **Flutter** pada folder `lib/`.

1. Pasang Flutter 3.47+ (Dart 3.13+) lalu jalankan:

   ```bash
   flutter pub get
   flutter run -d chrome        # atau: flutter run -d windows
   ```

2. Untuk mode ponsel di browser: buka DevTools (F12) → aktifkan mode perangkat → pilih layar
   **390 × 844**.
3. Alur utama: Beranda → **Servis AC** → **Lanjut Cari Teknisi Terdekat** → **Pilih & Pesan** →
   **Konfirmasi & Lanjut Bayar DP** → **Bayar DP Sekarang** → **Saya Sudah Bayar (simulasi)** →
   **Lacak Teknisi Sekarang** → **Konfirmasi & Pelunasan** → **Bayar & Kirim Ulasan**.
4. Perintah pemeriksaan:

   ```bash
   flutter analyze   # harus "No issues found!"
   flutter test      # 3 tes otomatis, termasuk alur penuh
   flutter build web --release --base-href /TecFixora/
   ```

Tangkapan layar alur utama ada di `docs/screenshots/` dan dapat dibuat ulang dengan
`flutter test --update-goldens tool/screenshot_test.dart`.

### Tools yang Digunakan

- Google Stitch: membantu pembuatan desain dan tampilan prototipe.
- GitHub: menyimpan kode dan mengelola versi pengerjaan.
- Trello: mengelola pembagian tugas dan progres pekerjaan.

**Catatan:**
- Data teknisi, nama pelanggan, harga, dan alamat pada prototipe merupakan data contoh.
- Kunci API dan kata sandi tidak boleh disimpan di repository.
- Jika menggunakan file `.env`, pastikan file tersebut tidak ikut diunggah ke GitHub.

## 5. Alur Kerja Tim Menggunakan Git

Setiap anggota mengerjakan tugas melalui branch masing-masing agar perubahan kode tidak saling bertabrakan.

Langkah kerja:

1. Mengambil versi terbaru dari branch utama:

```bash
git switch main
git pull
```

2. Membuat branch sesuai tugas masing-masing:

```bash
git switch -c nama-branch
```

3. Menyimpan perubahan kode:

```bash
git add .
git commit -m "Menambahkan fitur sesuai tugas"
```

4. Mengirim branch ke GitHub:

```bash
git push -u origin nama-branch
```

5. Membuat Pull Request dari branch masing-masing menuju `main`.
6. Meminta anggota lain melakukan review.
7. Melakukan perbaikan jika terdapat masukan.
8. Melakukan merge setelah memenuhi Definition of Done.

Akun GitHub `sugacode` diundang sebagai collaborator pada repository sesuai ketentuan tugas.

## 6. Definition of Done

Sebuah tugas dapat dipindahkan ke kolom Done apabila memenuhi ketentuan berikut:

- [ ] Semua halaman atau fitur pada checklist tugas sudah selesai.
- [ ] Kode sudah dikirim ke GitHub.
- [ ] Pull Request sudah dibuat dan direview anggota lain.
- [ ] Perubahan sudah digabungkan ke branch `main`.
- [ ] Tampilan sudah dicoba melalui browser.
- [ ] Tampilan sudah diperiksa melalui perangkat ponsel.
- [ ] Hasil pengerjaan sesuai dengan desain dan kebutuhan proyek.
- [ ] Tidak terdapat kunci API atau kata sandi di repository.
- [ ] Hasil pengerjaan sudah diperiksa oleh Product Owner.

## 7. Catatan Pengujian

### A. Pemeriksaan Mandiri

Sebelum melakukan pengujian kepada pengguna, tim melakukan pemeriksaan terhadap alur utama MVP.

| Pemeriksaan | Hasil |
|---|---|
| Alur utama dari pencarian teknisi sampai simulasi pembayaran DP | Belum diperiksa |
| Input kosong atau tidak sesuai | Belum diperiksa |
| Tampilan melalui perangkat atau browser lain | Belum diperiksa |

*Perbarui hasil pemeriksaan setelah pengujian benar-benar dilakukan.*

### B. Pengujian kepada Pengguna

Pengujian direncanakan kepada minimal tiga orang di luar anggota kelompok.

Tugas yang diberikan kepada penguji:

**"Cari teknisi untuk servis AC, pilih teknisi, setujui penawaran harga, lalu lakukan simulasi pembayaran DP."**

Penguji diminta mencoba prototipe tanpa dibantu oleh anggota tim. Tim mengamati proses penggunaan, mencatat kesulitan, dan mengumpulkan masukan.

| Pengguna | Tugas | Berhasil? | Hambatan yang Terlihat | Perbaikan yang Direncanakan |
|---|---|---|---|---|
| P1 | Mencari teknisi, menyetujui penawaran, dan simulasi DP | Belum diuji | - | - |
| P2 | Mencari teknisi, menyetujui penawaran, dan simulasi DP | Belum diuji | - | - |
| P3 | Mencari teknisi, menyetujui penawaran, dan simulasi DP | Belum diuji | - | - |

## 8. Fitur yang Sengaja Belum Dibuat

Beberapa fitur belum dikembangkan secara penuh karena MVP difokuskan untuk menguji alur utama pelanggan terlebih dahulu.

| Fitur | Alasan |
|---|---|
| Sistem pembayaran DP sungguhan | MVP masih menggunakan simulasi pembayaran dengan data contoh. |
| Sistem escrow atau rekening bersama sungguhan | Membutuhkan integrasi penyedia layanan pembayaran dan mekanisme keamanan tambahan. |
| Pelacakan teknisi secara real-time menggunakan GPS | Membutuhkan integrasi lokasi dan pengembangan sistem tambahan. |
| Verifikasi identitas teknisi secara penuh | Belum menjadi fokus utama pengujian prototipe. |
| Dashboard admin dengan analitik lengkap | Belum dibutuhkan untuk menguji alur utama pelanggan. |
| Sistem sengketa dan komplain lengkap | Dapat dikembangkan pada tahap berikutnya. |
| Layanan servis darurat | Merupakan fitur pengembangan lanjutan. |
| Langganan servis berkala | Belum menjadi prioritas MVP. |
| Diagnosis awal menggunakan AI | Merupakan fitur tambahan setelah MVP dievaluasi. |
| Pengujian kepada minimal tiga pengguna | Belum dilakukan dan perlu diselesaikan sebelum validasi dinyatakan selesai. |

## 9. Dokumentasi Alur Utama

Dokumentasi berikut digunakan untuk menunjukkan tampilan utama prototipe TecFixora.

Saat dibuka di browser desktop, aplikasi otomatis ditampilkan sebagai **mockup ponsel 390 px**
yang dipusatkan pada kanvas, sehingga proporsi tampilan tetap seperti aplikasi mobile:

<p align="center">
  <img src="docs/screenshots/00-mockup-beranda.png" width="330" alt="Mockup mobile Beranda TecFixora">
</p>

| 1. Beranda dan Teknisi | 2. Pilih Layanan dan Lokasi | 3. Chat dan Penawaran DP |
|---|---|---|
| ![Beranda](docs/screenshots/01-beranda.png) | ![Pilih layanan dan lokasi](docs/screenshots/02-pilih-layanan-lokasi.png) | ![Chat dan penawaran DP](docs/screenshots/03-chat-penawaran-dp.png) |

*Pastikan file gambar sudah tersedia di folder `docs/screenshots/` pada repository GitHub.*

## 10. Papan Kerja Tim

Papan kerja tim menggunakan Trello untuk mengelola pembagian tugas dan memantau perkembangan pengerjaan proyek TecFixora.

Tautan Trello:

https://trello.com/b/ofTGTQzA/tecfixora-%F0%9F%94%A7

Papan kerja menggunakan tiga kolom utama:

- **To Do:** tugas yang belum dikerjakan.
- **Doing:** tugas yang sedang dikerjakan.
- **Done:** tugas yang sudah selesai dan memenuhi Definition of Done.

### Dokumentasi Kartu Sprint

| Aji Setyo Pranoto – Admin | Nabilah Nisa Hanifah – Tukang Servis | Seftian Dita Fahresa – User |
|---|---|---|
| ![Kartu Aji](docs/trello/kartu-aji-pencarian-teknisi.png) | ![Kartu Nabilah](docs/trello/kartu-nabilah-chat-penawaran-dp.png) | ![Kartu Seftian](docs/trello/kartu-seftian-pelacakan-pelunasan-riwayat.png) |

*Pastikan nama file screenshot sesuai dengan file yang benar-benar diunggah ke repository.*

---

**TecFixora – Memudahkan Pemilik Perangkat Menemukan Teknisi Terdekat.**

Universitas Muhammadiyah Magelang  
Program Studi Teknik Informatika  
Mata Kuliah Technopreneurship