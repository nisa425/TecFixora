# TecFixora — Aplikasi Pesan Jasa Servis Elektronik

**TecFixora** adalah aplikasi pelanggan untuk memesan teknisi servis AC, mesin cuci, kulkas,
dan alat elektronik rumah tangga: pilih layanan, pilih teknisi terdekat, atur jadwal, terima
penawaran resmi, bayar DP 30 % lewat QRIS, lalu lacak teknisi sampai servis selesai.

> Proyek mata kuliah **Technopreneurship — Pertemuan 12: Implementasi MVP**
> (Praktik Mandiri, dikerjakan bersama tim tanpa tatap muka).

---

## Tautan penting

| Kebutuhan | Tautan |
| --- | --- |
| Repositori GitHub tim | `https://github.com/GANTI-USERNAME/omahservis-customer` |
| Papan kerja (Trello) | `https://trello.com/b/GANTI-BOARD/omahservis-sprint-backlog` |
| MVP versi terbit (GitHub Pages) | `https://GANTI-USERNAME.github.io/omahservis-customer/` |
| Rekaman layar alur utama | `docs/screenshots/` (12 tangkapan layar, lihat bagian 9) |

> **Cara mengisi:** ganti semua teks `GANTI-...` dengan tautan asli tim. Tautan repositori juga
> wajib ditulis ulang di kolom pengumpulan LMS.

---

## 1. Nama produk dan kegunaan

**TecFixora** — aplikasi yang menghubungkan pemilik rumah dengan teknisi servis elektronik
terverifikasi di sekitarnya, dengan harga transparan, DP 30 %, dan dana ditahan (escrow) sampai
pelanggan menyatakan servis selesai.

## 2. Anggota tim dan kartu masing-masing

| No | Anggota | Kartu Sprint Backlog | Cabang (branch) | Pull Request |
| --- | --- | --- | --- | --- |
| 1 | `GANTI Nama 1` | Beranda + kerangka navigasi 4 tab (layar 01) | `fitur-beranda` | `#1` |
| 2 | `GANTI Nama 2` | Alur pilih layanan: kategori → teknisi → jadwal (01b–03) | `fitur-alur-pesan` | `#2` |
| 3 | `GANTI Nama 3` | Chat & penawaran resmi (04) | `fitur-chat-penawaran` | `#3` |
| 4 | `GANTI Nama 4` | Pembayaran DP 30 % + QRIS simulasi + status bayar (05–05b) | `fitur-pembayaran-dp` | `#4` |
| 5 | `GANTI Nama 5` | Live tracking + pelunasan & ulasan (06–07) | `fitur-tracking-ulasan` | `#5` |
| 6 | `GANTI Nama 6` | Tab Pesanan, daftar chat, profil, klaim garansi (07b–10) | `fitur-pesanan-profil` | `#6` |

- Satu anggota mengerjakan satu kartu supaya tidak ada file yang bentrok.
- Jika tim hanya 5 orang, kartu 6 digabung ke kartu 1 (pemilik yang sama) atau dibagi ulang.
- Nama kartu di tabel ini **harus sama** dengan nama kartu di papan kerja Trello.

## 3. Bentuk MVP dan alasannya

**Bentuk MVP: prototipe klik yang diuji (clickable prototype).**

Asumsi paling berisiko: *"Pemilik rumah mau memesan teknisi servis lewat aplikasi dan bersedia
membayar DP 30 % di muka kepada teknisi yang belum mereka kenal."*

Prototipe klik dipilih karena paling murah dan paling cepat: asumsi di atas bisa diuji hanya
dengan alur yang bisa diklik, tanpa backend, tanpa rekening escrow, dan tanpa integrasi QRIS
sungguhan. Semua data pesanan, teknisi, harga, dan pembayaran masih **simulasi**, sehingga tim
bisa fokus menguji pemahaman pengguna terhadap alur, kejelasan harga, dan kesediaan membayar DP
sebelum membangun sistem nyata.

## 4. Cara menjalankan atau membuka MVP

**Versi terbit (paling mudah, tanpa instalasi):**
`https://GANTI-USERNAME.github.io/omahservis-customer/`

**Menjalankan di komputer (Flutter 3.47+ / Dart 3.13+):**

```bash
git clone https://github.com/GANTI-USERNAME/omahservis-customer.git
cd omahservis-customer
flutter pub get
flutter run -d chrome        # atau: flutter run -d windows
```

Di VS Code: buka folder proyek → `Ctrl + \`` (terminal) → jalankan `flutter run -d chrome`.

Perintah bantu:

```bash
flutter analyze   # harus "No issues found!"
flutter test      # 3 tes, termasuk alur klik penuh Beranda → Ulasan
```

**Cara mencoba alur utama (2 menit):**
Beranda → tap **Servis AC** → **Lanjut Cari Teknisi Terdekat** → pilih teknisi → **Pilih & Pesan**
→ periksa **Detail Pemesanan Servis** → **Konfirmasi & Lanjut Bayar DP** → **Bayar DP Sekarang**
→ **Saya Sudah Bayar (simulasi)** → **Lacak Teknisi Sekarang** (status bergerak otomatis) →
**Konfirmasi & Pelunasan** → isi bintang → **Bayar & Kirim Ulasan**.

Chat dengan teknisi bersifat opsional: dari kartu teknisi tekan **Chat** untuk melihat penawaran
resmi, lalu **Terima & Bayar DP** langsung menuju layar pembayaran.

## 5. Definition of Done tim

Sebuah kartu boleh pindah ke kolom **Done** hanya jika seluruh poin ini terpenuhi:

1. Pekerjaan ada di cabang sendiri dan sudah digabung ke `main` melalui Pull Request.
2. Pull Request sudah dibaca dan diberi **komentar review** oleh minimal satu teman satu tim.
3. `flutter analyze` bersih — berakhir dengan `No issues found!`.
4. `flutter test` lulus semua.
5. Alur utama bisa diklik dari Beranda sampai halaman ulasan tanpa error.
6. Tampilan rapi di layar ponsel 390 × 844 (tidak ada overflow / teks terpotong).
7. README bagian terkait diperbarui dan tangkapan layar alur utama ditambahkan.
8. Tidak ada kunci API, kata sandi, atau data pribadi di dalam commit.

## 6. Catatan uji

### 6.1 Uji sendiri (sebelum dilihat pengguna)

| Pemeriksaan | Cara uji | Hasil |
| --- | --- | --- |
| Alur utama | Klik Beranda → ulasan; juga dijalankan otomatis di `test/flow_test.dart` | **Lulus** — 3 tes hijau, alur penuh tanpa error |
| Input salah | Tombol lanjut ditekan sebelum memilih kategori/jadwal; pilih ulang alamat | **Lulus** — tombol nonaktif sampai data wajib terisi, aplikasi tidak rusak |
| Perangkat lain | Chrome web 390 × 844 (ponsel) | **Lulus** — tidak ada overflow |
| Perangkat lain | Edge / Windows desktop | `GANTI: isi setelah dicoba` |

### 6.2 Uji dengan pengguna (minimal 3 orang di luar tim)

Tugas yang diberikan: **"Pesan satu servis AC, lalu lihat status pesananmu."**
Aturan: jangan membantu, cukup perhatikan dan catat.

| Pengguna | Tugas | Berhasil? | Hambatan yang terlihat | Perbaikan yang direncanakan |
| --- | --- | --- | --- | --- |
| P1 | Pesan satu servis AC lalu lihat status pesanan | `GANTI` | `GANTI` | `GANTI` |
| P2 | Pesan satu servis AC lalu lihat status pesanan | `GANTI` | `GANTI` | `GANTI` |
| P3 | Pesan satu servis AC lalu lihat status pesanan | `GANTI` | `GANTI` | `GANTI` |

> Lembar kerja lengkap: [`docs/CATATAN-UJI.md`](docs/CATATAN-UJI.md).

## 7. Hal yang sengaja belum dibuat dan alasannya

| Belum dibuat | Alasan |
| --- | --- |
| Backend & database | MVP berbentuk prototipe klik; data masih `MockData` + satu `AppState` di memori, cukup untuk menguji alur dan kesediaan membayar DP |
| Pembayaran QRIS sungguhan | Butuh akun payment gateway dan badan usaha; pada MVP QRIS digambar sendiri dan tombol bayar berlabel *(simulasi)* |
| Login/daftar lokal di perangkat | Sudah tersedia tanpa database (akun, sesi, dan profil tersimpan lokal); OTP, verifikasi email, dan login lintas perangkat menunggu backend |
| Peta asli (Google Maps) & GPS | Butuh API key (tidak boleh masuk repo) dan kuota; diganti peta sketsa vektor dengan rute dan pin |
| Notifikasi push | Baru berguna setelah ada backend |
| Aplikasi sisi teknisi & dashboard admin | Di luar cakupan Sprint Backlog pertemuan ini |
| Riwayat transaksi & unduh invoice PDF | Kwitansi digital masih ditampilkan di layar; ekspor PDF menunggu backend |
| Multi-bahasa & mode gelap | Prioritas setelah alur utama divalidasi pengguna |

## 8. Papan kerja

**Trello:** `https://trello.com/b/GANTI-BOARD/omahservis-sprint-backlog`

Kolom papan: `Product Backlog` → `Sprint Backlog` → `Sedang dikerjakan` → `Review (Pull Request)`
→ `Done`.

Setiap kartu berisi: nama anggota (assignee), daftar periksa Definition of Done, dan tautan Pull
Request. Daftar kartu yang bisa langsung disalin ke Trello ada di
[`docs/PAPAN-KERJA-TRELLO.md`](docs/PAPAN-KERJA-TRELLO.md).

## 9. Tangkapan layar alur utama

Semua tangkapan diambil pada ukuran layar ponsel **390 × 844** dan dibuat ulang otomatis dengan
`flutter test --update-goldens tool/screenshot_test.dart`.

| 1. Beranda | 2. Pilih layanan & lokasi | 3. Pilih teknisi |
| --- | --- | --- |
| <img src="docs/screenshots/01-beranda.png" width="230" alt="Layar Beranda"> | <img src="docs/screenshots/02-pilih-layanan.png" width="230" alt="Layar pilih layanan dan lokasi"> | <img src="docs/screenshots/03-pilih-teknisi.png" width="230" alt="Layar pilih teknisi"> |

| 4. Chat & penawaran | 5. Pembayaran DP (QRIS) | 6. Lacak teknisi |
| --- | --- | --- |
| <img src="docs/screenshots/04-chat-penawaran.png" width="230" alt="Layar chat dan penawaran"> | <img src="docs/screenshots/05-pembayaran-dp.png" width="230" alt="Layar pembayaran DP"> | <img src="docs/screenshots/06-lacak-teknisi.png" width="230" alt="Layar lacak teknisi"> |

| 7. Pelunasan & ulasan | 8. Tab Pesanan | 9. Profil |
| --- | --- | --- |
| <img src="docs/screenshots/07-pelunasan-ulasan.png" width="230" alt="Layar pelunasan dan ulasan"> | <img src="docs/screenshots/08-pesanan.png" width="230" alt="Tab pesanan dan riwayat"> | <img src="docs/screenshots/09-profil.png" width="230" alt="Tab profil"> |

| 10. Form klaim garansi | 11. Klaim terkirim | 12. Lacak kunjungan garansi |
| --- | --- | --- |
| <img src="docs/screenshots/10-klaim-garansi.png" width="230" alt="Form klaim garansi"> | <img src="docs/screenshots/11-klaim-berhasil.png" width="230" alt="Klaim garansi terkirim"> | <img src="docs/screenshots/12-lacak-garansi.png" width="230" alt="Lacak kunjungan teknisi garansi"> |

---

## Struktur repositori

```
lib/
  main.dart                    # AppScope + MaterialApp
  app_scope.dart               # InheritedNotifier<AppState>
  state/app_state.dart         # state pesanan (kategori, teknisi, jadwal, fase, rating)
  data/mock_data.dart          # 8 kategori, 18 teknisi relevan, pencarian, riwayat pesanan
  models/models.dart
  screens/
    main_shell.dart            # bottom nav 4 tab
    home_screen.dart           # 01 Beranda
    category_screen.dart       # 01b Pilih layanan & lokasi
    technician_pick_screen.dart# 02b Pilih teknisi
    schedule_screen.dart       # 03 Detail pemesanan & estimasi
    chat_screen.dart           # 04 Chat & penawaran
    payment_screen.dart        # 05 Pembayaran DP + sheet QRIS
    payment_status_screen.dart # 05b Status pembayaran
    tracking_screen.dart       # 06 Lacak teknisi
    completion_screen.dart     # 07 Pelunasan & ulasan
    orders_screen.dart         # 07b Pesanan & riwayat
    chat_list_screen.dart      # tab Chat
    profile_screen.dart        # 08 Profil
    warranty_screen.dart       # 09–11 Klaim garansi & lacak kunjungan
  theme/                       # warna & tema
  utils/format.dart            # rupiah, tanggal Indonesia
  widgets/                     # komponen bersama (kartu, tombol, peta, QR, dll.)
assets/
  fonts/                       # Plus Jakarta Sans 400–800
  images/teknisi_budi.jpg
docs/
  CATATAN-UJI.md               # lembar uji mandiri & uji pengguna
  PAPAN-KERJA-TRELLO.md        # daftar kartu untuk Trello
  screenshots/                 # 12 tangkapan layar alur utama
test/
  widget_test.dart             # tes layar Beranda
  flow_test.dart               # tes alur penuh Beranda → Ulasan
  flutter_test_config.dart     # memuat font & ikon asli agar tangkapan akurat
tool/
  screenshot_test.dart         # pembuat ulang docs/screenshots (golden)
```

## Aturan bisnis yang tercermin di UI

- DP **30 %** dari biaya jasa ditambah biaya layanan, dibayar di awal; sisa dilunasi setelah
  servis selesai.
- Dana ditahan **escrow** TecFixora sampai pelanggan menekan konfirmasi puas.
- **Garansi servis 30 hari**, diklaim lewat tab Pesanan → Riwayat → Klaim Garansi.
- Estimasi = harga dasar × jumlah unit + biaya kunjungan Rp 10.000 + biaya layanan Rp 1.500.

## Design token

| Token | Nilai |
| --- | --- |
| Navy brand / navy gelap | `#163A8A` / `#0F2347` |
| Oranye aksi | `#D9541A` |
| Biru muda pill | `#EAF1FF` |
| Hijau sukses / muda | `#2E9E5B` / `#E6F6EC` |
| Kuning rating | `#F5B301` |
| Background / kartu | `#F6F8FD` / `#FFFFFF` |
| Abu teks / border | `#6B7A90` / `#E3E8F1` |
| Font | Plus Jakarta Sans 400–800 (bundled) |
| Radius kartu / tombol | 16 px / 14 px, tinggi tombol 52 px |

## Catatan implementasi

- Ilustrasi banner pada desain Stitch berupa artwork raster yang tidak bisa diunduh, diganti
  komposisi ikon vektor dengan bahasa visual yang sama.
- Peta, QRIS, dan pembayaran adalah **simulasi** — tidak ada transaksi nyata.
- Tidak ada kunci API maupun kata sandi di repositori ini.
