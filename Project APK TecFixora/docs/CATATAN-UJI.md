# Catatan Uji — OmahServis MVP

Dokumen ini melengkapi bagian **6. Catatan uji** pada `README.md`.
Isi hasil uji apa adanya: keberhasilan, kebingungan pengguna, dan kutipan kalimat mereka.

---

## 1. Persiapan

| Hal | Keterangan |
| --- | --- |
| Versi yang diuji | commit `GANTI-HASH` di `main` |
| Tanggal uji | `GANTI tanggal` |
| Perangkat uji | Chrome 390 × 844 (mode ponsel), `GANTI perangkat lain` |
| Penguji | `GANTI nama-nama` (minimal 3 orang di luar tim) |
| Cara menjalankan | `flutter run -d chrome`, atau tautan GitHub Pages |

---

## 2. Uji mandiri (dilakukan tim sebelum uji pengguna)

### 2.1 Alur utama

Tugas: pesan satu servis AC sampai melihat status pesanan berjalan.

- [x] Beranda tampil, banner dan kategori bisa diketuk.
- [x] Pilih layanan & lokasi → tombol **Lanjut Cari Teknisi Terdekat** aktif setelah kategori dipilih.
- [x] Pilih teknisi → **Pilih & Pesan** membuka **Detail Pemesanan Servis**.
- [x] Detail pemesanan menampilkan jadwal, rincian biaya, dan DP 30 %.
- [x] **Konfirmasi & Lanjut Bayar DP** membuka halaman pembayaran DP.
- [x] **Bayar DP Sekarang** memunculkan sheet QRIS dengan hitung mundur 4:59.
- [x] **Saya Sudah Bayar (simulasi)** → halaman "Pembayaran DP Berhasil!".
- [x] **Lacak Teknisi Sekarang** → status bergerak otomatis (menuju lokasi → tiba → dikerjakan → selesai).
- [x] **Konfirmasi & Pelunasan** → isi bintang → **Bayar & Kirim Ulasan**.
- [x] Kembali ke tab **Pesanan** dengan status "Selesai".

Hasil otomatis: `flutter test` → **3 tes lulus**, termasuk `test/flow_test.dart` yang menekan
seluruh alur di atas.

### 2.2 Input salah / tidak lengkap

| Skenario | Perilaku yang diharapkan | Hasil |
| --- | --- | --- |
| Menekan lanjut sebelum memilih kategori | Tombol nonaktif / tidak berpindah | `GANTI` |
| Menekan lanjut sebelum memilih jam | Tombol nonaktif | `GANTI` |
| Membuka chat lalu menutup tanpa menerima penawaran | Pesanan tetap di tahap chat, tidak error | `GANTI` |
| Mengganti alamat saat proses berjalan | Alamat di semua layar ikut berubah | `GANTI` |
| Menekan tombol ulangi demo di Profil | Data pesanan kembali kosong | `GANTI` |

### 2.3 Perangkat lain

| Perangkat / browser | Ukuran | Hasil | Catatan |
| --- | --- | --- | --- |
| Chrome (web) | 390 × 844 | Lulus | Tidak ada overflow |
| Edge (web) | `GANTI` | `GANTI` | |
| Windows desktop | `GANTI` | `GANTI` | |
| Android (opsional) | `GANTI` | `GANTI` | `flutter run -d <device>` |

---

## 3. Uji dengan pengguna (di luar tim)

**Tugas yang diberikan (baca persis seperti ini):**

> "Pesan satu servis AC, lalu lihat status pesananmu."

**Aturan penguji:** jangan membantu, jangan mengarahkan. Perhatikan saja. Boleh bertanya setelah
tugas selesai: *"Bagian mana yang paling membingungkan?"*

### Tabel hasil

| Pengguna | Tugas | Berhasil? | Hambatan yang terlihat | Perbaikan yang direncanakan |
| --- | --- | --- | --- | --- |
| P1 | Pesan servis AC lalu lihat status pesanan | `Ya / Tidak` | `GANTI` | `GANTI` |
| P2 | Pesan servis AC lalu lihat status pesanan | `Ya / Tidak` | `GANTI` | `GANTI` |
| P3 | Pesan servis AC lalu lihat status pesanan | `Ya / Tidak` | `GANTI` | `GANTI` |

### Kutipan pengguna (opsional, sangat membantu penilaian)

| Pengguna | Kutipan |
| --- | --- |
| P1 | `"GANTI"` |
| P2 | `"GANTI"` |
| P3 | `"GANTI"` |

### Kesimpulan

`GANTI`: apakah asumsi "pengguna mau memesan lewat aplikasi dan membayar DP 30 % di muka"
terbukti, terbukti sebagian, atau gugur. Sebutkan bukti dari tabel di atas.

---

## 4. Daftar perbaikan hasil uji

| No | Temuan | Perbaikan | Status |
| --- | --- | --- | --- |
| 1 | `GANTI` | `GANTI` | Belum / Sudah |
| 2 | `GANTI` | `GANTI` | Belum / Sudah |
| 3 | `GANTI` | `GANTI` | Belum / Sudah |

> Perbaikan yang sudah dikerjakan harus masuk lewat Pull Request baru dengan pesan commit yang
> menyebut kartu terkait.
