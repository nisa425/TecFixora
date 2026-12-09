# Papan Kerja — OmahServis Sprint Backlog

Panduan bagian 3 meminta **papan kerja berisi kartu Sprint Backlog** dengan nama anggota di tiap
kartu. Berkas ini adalah isi papan yang bisa langsung disalin ke Trello (gratis) atau Jira/Notion.

**Tautan papan:** `https://trello.com/b/GANTI-BOARD/omahservis-sprint-backlog`

---

## 1. Struktur kolom

Buat lima list berikut dari kiri ke kanan:

```
1. Product Backlog
2. Sprint Backlog        (kartu yang dikerjakan minggu ini)
3. Sedang dikerjakan     (WIP, maksimal 1 kartu per anggota)
4. Review (Pull Request) (menunggu komentar review teman)
5. Done                  (hanya jika Definition of Done terpenuhi)
```

Label yang dipakai: `UI` (biru), `Logika` (kuning), `Dokumentasi` (hijau), `Uji` (oranye).

---

## 2. Enam kartu Sprint Backlog (satu kartu = satu anggota)

Buat satu kartu per blok di bawah. Salin judulnya, tempel deskripsi ke kolom Description, lalu
pasang checklist.

### Kartu 1 — Beranda & kerangka navigasi (layar 01)

- **Assignee:** `GANTI Nama 1` · **Label:** UI
- **Branch:** `fitur-beranda`
- **Deskripsi:**
  Bangun layar Beranda lengkap: header lokasi, banner promo, grid 8 kategori, carousel teknisi
  standby, kartu escrow, dan bottom navigation 4 tab (Beranda, Pesanan, Chat, Profil).
- **Definition of Done (checklist):**
  - [ ] Header menampilkan alamat aktif dan tombol "Ubah" membuka pemilih alamat
  - [ ] Grid kategori bisa diketuk dan meneruskan ke layar kategori
  - [ ] Bottom navigation berpindah tab tanpa error
  - [ ] `flutter analyze` bersih, `flutter test` lulus
  - [ ] Rapi di 390 × 844, tidak ada overflow
  - [ ] Pull Request sudah direview teman

### Kartu 2 — Alur pilih layanan: kategori → teknisi → jadwal (01b–03)

- **Assignee:** `GANTI Nama 2` · **Label:** UI, Logika
- **Branch:** `fitur-alur-pesan`
- **Deskripsi:**
  Buat tiga layar berurutan: pilih layanan & lokasi, pilih teknisi terdekat (dengan peta sketsa,
  jarak, rating, harga, dan urutan), serta detail pemesanan (pilih hari, catatan keluhan, rincian
  biaya) yang menghitung estimasi = harga dasar × jumlah unit + biaya kunjungan Rp 10.000 +
  biaya layanan Rp 1.500.
- **Checklist:**
  - [ ] Kategori terpilih tersimpan di state bersama
  - [ ] Teknisi bisa diurutkan berdasarkan jarak / rating / jumlah pekerjaan
  - [ ] Jadwal wajib dipilih sebelum bisa lanjut
  - [ ] Estimasi biaya dan DP 30 % tampil benar
  - [ ] Pull Request sudah direview teman

### Kartu 3 — Chat & penawaran resmi (04)

- **Assignee:** `GANTI Nama 3` · **Label:** UI, Logika
- **Branch:** `fitur-chat-penawaran`
- **Deskripsi:**
  Buat ruang chat dengan teknisi: gelembung pesan, kartu penawaran resmi (rincian jasa, biaya
  kunjungan, total), tombol "Terima & Bayar DP (Rp…)" yang mengubah status pesanan menjadi
  menunggu pembayaran, serta tombol "Tawar / Negosiasi" yang memberi umpan balik.
- **Checklist:**
  - [ ] Pesan pembuka teknisi otomatis muncul
  - [ ] Kartu penawaran menampilkan rincian biaya yang konsisten dengan estimasi
  - [ ] "Terima & Bayar DP" membuka halaman pembayaran DP
  - [ ] Kesepakatan harga hanya lewat penawaran resmi (bukan chat bebas)
  - [ ] Pull Request sudah direview teman

### Kartu 4 — Pembayaran DP 30 % + QRIS simulasi + status bayar (05–05b)

- **Assignee:** `GANTI Nama 4` · **Label:** UI, Logika
- **Branch:** `fitur-pembayaran-dp`
- **Deskripsi:**
  Buat layar ringkasan pembayaran DP: rincian total, DP 30 %, sisa pelunasan, pilihan metode
  (QRIS, VA BCA, e-wallet), bottom sheet QRIS dengan hitung mundur 4:59 dan kode QR dekoratif,
  tombol "Saya Sudah Bayar (simulasi)", lalu layar status pembayaran berhasil dengan nomor tiket.
- **Checklist:**
  - [ ] Perhitungan DP 30 % dan sisa pelunasan tepat
  - [ ] Sheet QRIS punya hitung mundur dan bisa ditutup
  - [ ] Nomor VA / kode tiket tampil dan bisa disalin
  - [ ] Status pesanan berubah menjadi "dibayar" setelah simulasi
  - [ ] Pull Request sudah direview teman

### Kartu 5 — Live tracking + pelunasan & ulasan (06–07)

- **Assignee:** `GANTI Nama 5` · **Label:** UI, Logika
- **Branch:** `fitur-tracking-ulasan`
- **Deskripsi:**
  Buat layar lacak teknisi dengan peta sketsa, rute, dan status yang bergerak otomatis tiap 3 detik
  (dalam perjalanan → tiba → dikerjakan → selesai), lalu layar pelunasan sisa 70 % dan form ulasan
  bintang + komentar yang mengakhiri pesanan.
- **Checklist:**
  - [ ] Status dan posisi pin berubah otomatis
  - [ ] Tombol "Konfirmasi & Pelunasan" baru aktif saat servis selesai
  - [ ] Pelunasan menampilkan sisa biaya yang benar
  - [ ] Ulasan tersimpan dan tampil di tab Pesanan
  - [ ] Pull Request sudah direview teman

### Kartu 6 — Pesanan, chat list, profil, klaim garansi (07b–11)

- **Assignee:** `GANTI Nama 6` · **Label:** UI
- **Branch:** `fitur-pesanan-profil`
- **Deskripsi:**
  Buat tab Pesanan (pesanan aktif + riwayat + tombol aksi sesuai tahap), tab Chat (daftar
  percakapan), tab Profil (data akun, statistik, alamat, metode bayar, garansi), alur klaim
  garansi 30 hari sampai layar "Klaim Terkirim" dengan nomor tiket, serta layar lacak kunjungan
  teknisi garansi.
- **Checklist:**
  - [ ] Tombol aksi di pesanan aktif mengikuti tahap pesanan
  - [ ] Riwayat menampilkan pesanan lama dan tombol "Klaim Garansi"
  - [ ] Klaim menghasilkan nomor tiket yang bisa disalin
  - [ ] Lacak kunjungan garansi menampilkan tahap perjalanan teknisi
  - [ ] Profil bisa mengganti alamat dan mengulang demo
  - [ ] Pull Request sudah direview teman

---

## 3. Kartu Product Backlog (belum masuk sprint ini)

Taruh di kolom **Product Backlog**, tanpa assignee:

1. Integrasi pembayaran QRIS sungguhan (payment gateway)
2. Login & verifikasi nomor HP (OTP)
3. Peta asli + GPS teknisi (Google Maps / Mapbox)
4. Notifikasi push status pesanan
5. Aplikasi sisi teknisi (terima order, navigasi, unggah bukti servis)
6. Dashboard admin & rekonsiliasi escrow
7. Multi-bahasa (ID/EN) dan mode gelap
8. Riwayat transaksi & unduh invoice PDF

---

## 4. Aturan memindahkan kartu

| Dari | Ke | Syarat |
| --- | --- | --- |
| Sprint Backlog | Sedang dikerjakan | Anggota sudah membuat branch dan commit pertama |
| Sedang dikerjakan | Review (Pull Request) | PR dibuka, judul & deskripsi cara mencoba jelas |
| Review | Done | Minimal 1 komentar review + Definition of Done terpenuhi + PR sudah di-merge |

Kartu **tidak boleh** langsung dari "Sedang dikerjakan" ke "Done".

---

## 5. Bukti untuk penilaian

Saat mengumpulkan, lampirkan **tangkapan layar papan** yang memperlihatkan:

1. Kolom **Done** berisi kartu yang sudah selesai.
2. Setiap kartu punya **assignee** (nama anggota) dan **tautan Pull Request** di deskripsi/komentar.
3. Label dan checklist DoD terlihat.
