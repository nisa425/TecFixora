# BERKAS PENGUMPULAN — Praktik Mandiri P12: Implementasi MVP

**Produk:** OmahServis — aplikasi pesan jasa servis elektronik
**Mata kuliah:** Technopreneurship · Pertemuan 12
**Repositori:** `https://github.com/GANTI-USERNAME/omahservis-customer`
**Papan kerja:** `https://trello.com/b/GANTI-BOARD/omahservis-sprint-backlog`

> Berkas ini adalah **lembar kerja pengumpulan**. Isi semua teks `GANTI ...`, lalu salin bagian
> yang diminta ke LMS. Berkas ini juga boleh di-commit ke repositori sebagai bukti dokumentasi.

---

## A. Yang diunggah ke LMS (SATU per tim)

Panduan bagian 10 menyebut tiga hal. Salin blok di bawah, ganti tautannya, tempel ke LMS.

```text
Judul: Praktik Mandiri P12 — Implementasi MVP — OmahServis

1. Tautan repositori GitHub tim:
   https://github.com/GANTI-USERNAME/omahservis-customer

2. Tautan papan kerja (Trello):
   https://trello.com/b/GANTI-BOARD/omahservis-sprint-backlog

3. Tautan MVP terbit (GitHub Pages):
   https://GANTI-USERNAME.github.io/omahservis-customer/

   Bila GitHub Pages belum aktif, lampirkan rekaman layar / tangkapan layar alur utama
   dari folder docs/screenshots/ (12 berkas PNG).

Catatan: akun GitHub "sugacode" sudah diundang sebagai collaborator (Settings >
Collaborators and teams > Add people).
```

### Penempatan tautan (isi persis seperti ini)

| Kolom di LMS | Isi |
| --- | --- |
| Tautan repositori | `https://github.com/GANTI-USERNAME/omahservis-customer` |
| Tautan papan kerja | `https://trello.com/b/GANTI-BOARD/omahservis-sprint-backlog` |
| Tautan MVP / rekaman | `https://GANTI-USERNAME.github.io/omahservis-customer/` **atau** lampirkan `docs/screenshots/` |

Tautan yang sama juga **wajib** muncul di `README.md` (bagian "Tautan penting"), karena panduan
bagian 2 aturan 1 menyatakan tautan repositori ditulis di README.

---

## B. Yang diunggah masing-masing anggota (sesuai pengumuman LMS)

Satu paragraf per anggota: **kartu yang dikerjakan + tautan Pull Request + satu hal yang dipelajari**.

```text
Nama  : GANTI Nama Anggota
Kartu : GANTI nama kartu (sama dengan kartu di Trello)
PR    : https://github.com/GANTI-USERNAME/omahservis-customer/pull/GANTI-NOMOR

Paragraf:
Pada Pertemuan 12 saya mengerjakan kartu "GANTI NAMA KARTU". Pekerjaan saya mulai dari
cabang GANTI-NAMA-CABANG, terdiri atas GANTI-JUMLAH commit kecil, lalu digabung ke main
melalui Pull Request GANTI-TAUTAN-PR setelah direview oleh GANTI-NAMA-REVIEWER. Hal yang
saya pelajari adalah GANTI-SATU-PELAJARAN (contoh: memecah pekerjaan menjadi commit kecil
membuat review jauh lebih cepat, dan menulis Definition of Done lebih dulu mencegah kartu
"selesai" sebelum benar-benar bisa dicoba).
```

Tabel bantu (isi setelah PR dibuat):

| Anggota | Kartu | Tautan PR | Review oleh | Pelajaran |
| --- | --- | --- | --- | --- |
| `GANTI` | `GANTI` | `GANTI` | `GANTI` | `GANTI` |
| `GANTI` | `GANTI` | `GANTI` | `GANTI` | `GANTI` |
| `GANTI` | `GANTI` | `GANTI` | `GANTI` | `GANTI` |
| `GANTI` | `GANTI` | `GANTI` | `GANTI` | `GANTI` |
| `GANTI` | `GANTI` | `GANTI` | `GANTI` | `GANTI` |
| `GANTI` | `GANTI` | `GANTI` | `GANTI` | `GANTI` |

---

## C. Daftar periksa mandiri tim (panduan bagian 10)

Centang satu per satu **sebelum** menekan tombol kumpul.

- [ ] Repositori bisa dibuka oleh akun **sugacode** (sudah diundang & undangan diterima).
- [ ] Setiap anggota punya **minimal satu commit** dan **satu Pull Request**.
- [ ] Setiap Pull Request punya **komentar review** dari teman satu tim.
- [ ] Kartu di kolom **Done** memenuhi Definition of Done (lihat README bagian 5).
- [ ] Tidak ada kunci API / kata sandi / data pribadi di repo **maupun riwayat commit**.
- [ ] Alur utama berjalan di **perangkat lain** (ponsel / browser lain).
- [ ] **Minimal tiga pengguna** di luar tim sudah mencoba, hasilnya tercatat di README bagian 6.
- [ ] README lengkap sesuai panduan bagian 9 (lihat pemetaan di bagian F di bawah).
- [ ] Tautan repositori, papan kerja, dan MVP sudah ditempel di LMS.

---

## D. Apa saja yang di-upload ke GitHub

### D.1 Yang masuk repositori (semua ini sudah ada di folder proyek)

```text
README.md                      dokumentasi wajib (panduan bagian 9)
PENGUMPULAN-P12.md             berkas ini (bukti dokumentasi pengumpulan)
pubspec.yaml, pubspec.lock     dependensi
analysis_options.yaml
.gitignore                     sudah standar Flutter
lib/                           seluruh kode aplikasi
assets/fonts/                  Plus Jakarta Sans 400–800
assets/images/                 foto teknisi
test/                          3 tes otomatis (widget + alur penuh)
tool/                          pembuat ulang tangkapan layar (golden)
docs/screenshots/              12 tangkapan layar alur utama
docs/CATATAN-UJI.md            lembar uji mandiri & uji pengguna
docs/PAPAN-KERJA-TRELLO.md     daftar kartu untuk papan kerja
.github/workflows/deploy-web.yml   deploy otomatis ke GitHub Pages
android/ ios/ web/ windows/    folder platform (wajib agar bisa dijalankan)
```

### D.2 Yang TIDAK boleh masuk repositori

| Berkas / hal | Alasan | Status di proyek ini |
| --- | --- | --- |
| `build/`, `.dart_tool/` | Hasil build, besar, bisa dibuat ulang | Sudah di `.gitignore` |
| `.idea/`, `*.iml` | Konfigurasi IDE pribadi | Sudah di `.gitignore` |
| `local.properties`, `key.properties`, `*.jks`, `*.keystore` | Berisi path & kata sandi signing | Tidak ada di proyek |
| File `.env`, kunci API (Google Maps, payment gateway) | Rahasia | Tidak dipakai — peta & QRIS simulasi |
| Data pribadi responden uji | Privasi | Gunakan kode `P1`, `P2`, `P3` |
| File PDF panduan / tugas | Bukan bagian produk | Simpan di komputer saja |

Cek cepat sebelum push:

```bash
git status
git ls-files | findstr /i "key .env secret password"
```

### D.3 Yang di-upload ke papan kerja (Trello)

Bukan file, tetapi **6 kartu** Sprint Backlog (satu per anggota) + kolom:
`Product Backlog` → `Sprint Backlog` → `Sedang dikerjakan` → `Review (Pull Request)` → `Done`.
Teks kartu siap salin ada di [`docs/PAPAN-KERJA-TRELLO.md`](docs/PAPAN-KERJA-TRELLO.md).

---

## E. Perintah Git per anggota (panduan bagian 6–7)

Jalankan di folder proyek. Ganti `GANTI-...` sesuai kartu.

```bash
# 1. Mulai dari versi terbaru
git switch main
git pull

# 2. Buat cabang sendiri (satu anggota = satu cabang)
git switch -c fitur-GANTI-NAMA-KARTU

# 3. Kerjakan, lalu commit kecil & sering
git add .
git commit -m "Tambah layar GANTI-FITUR (kartu: GANTI Nama Kartu)"
git commit -m "Perbaiki jarak dan validasi GANTI-FITUR (kartu: GANTI Nama Kartu)"

# 4. Unggah cabang
git push -u origin fitur-GANTI-NAMA-KARTU
```

Lalu di GitHub:

1. **Compare & pull request** dari cabang tadi ke `main`.
2. Judul + satu paragraf: apa yang dikerjakan dan **bagaimana mencobanya**.
3. Minta teman membaca, menjalankan, dan menulis **komentar review**.
4. Perbaiki bila ada komentar → commit lagi.
5. Definition of Done terpenuhi → **Merge pull request**.
6. Di komputer: `git switch main` lalu `git pull`.
7. Pindahkan kartu ke **Done** di Trello.

Contoh pesan commit yang baik: `Tambah sheet QRIS simulasi (kartu: Pembayaran DP)`.
Hindari: `update`, `fix`, `asdf`.

---

## F. Pemetaan README ke panduan bagian 9

| Panduan meminta | Lokasi di `README.md` |
| --- | --- |
| 1. Nama produk + satu kalimat kegunaan | Bagian **1. Nama produk dan kegunaan** |
| 2. Nama anggota + kartu masing-masing | Bagian **2. Anggota tim dan kartu masing-masing** |
| 3. Bentuk MVP + alasan | Bagian **3. Bentuk MVP dan alasannya** |
| 4. Cara menjalankan / tautan MVP | Bagian **4. Cara menjalankan atau membuka MVP** |
| 5. Definition of Done | Bagian **5. Definition of Done tim** |
| 6. Tabel catatan uji pengguna | Bagian **6. Catatan uji** |
| 7. Yang sengaja belum dibuat + alasan | Bagian **7. Hal yang sengaja belum dibuat** |
| 8. Tautan papan kerja | Bagian **8. Papan kerja** |
| 9. Rekaman / tiga tangkapan layar | Bagian **9. Tangkapan layar alur utama** (12 gambar) |
| (aturan 1) Tautan repositori di README | Tabel **Tautan penting** di bagian atas |

---

## G. Pemeriksaan akhir sebelum kumpul

```bash
flutter pub get
flutter analyze        # harus: No issues found!
flutter test           # harus: All tests passed!
flutter build web --release --base-href /omahservis-customer/
```

Setelah `flutter build web`, folder `build/web/` bisa langsung diunggah ke hosting statis apa pun
(Netlify Drop, Vercel, GitHub Pages) bila ingin tautan MVP yang bisa dicoba dosen/pengguna.

---

## H. Ringkasan hasil kerja MVP (untuk lampiran LMS, opsional)

- **Bentuk MVP:** prototipe klik yang diuji, tanpa backend.
- **Layar selesai:** Beranda, Pilih Layanan & Lokasi, Pilih Teknisi, Detail Pemesanan & Estimasi,
  Chat & Penawaran, Pembayaran DP + QRIS, Status Pembayaran, Lacak Teknisi, Pelunasan & Ulasan,
  Pesanan & Riwayat, Chat List, Profil, Form Klaim Garansi, Klaim Terkirim, Lacak Kunjungan Garansi.
- **Alur utama:** Beranda → pilih layanan → teknisi → detail pemesanan → DP 30 % → lacak →
  pelunasan → ulasan → kembali ke tab Pesanan.
- **Bukti mutu:** `flutter analyze` bersih, 3 tes otomatis lulus (termasuk tes alur penuh),
  tampilan diverifikasi pada viewport 390 × 844.
- **Simulasi:** QRIS, pembayaran, peta, dan status perjalanan teknisi.
