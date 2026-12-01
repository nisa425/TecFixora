# TecFixora

**Platform marketplace servis elektronik panggilan berbasis lokasi: pemilik perangkat mencari teknisi terdekat, chat, menyetujui penawaran, membayar DP, lalu memantau pesanan sampai servis selesai.**

Tugas Pertemuan 12 (Implementasi MVP), mata kuliah Technopreneurship, Universitas Muhammadiyah Magelang. Dosen pengampu: Agus Setiawan, M.Eng.

| Tautan | Alamat |
| --- | --- |
| Repositori GitHub | https://github.com/nisa425/TecFixora |
| Papan kerja (Trello) | https://trello.com/b/ofTGTQzA/tecfixora-%F0%9F%94%A7 |

---

## 1. Tentang Produk

TecFixora mempertemukan pemilik perangkat elektronik (AC, mesin cuci, kulkas, TV dan audio, alat dapur, pompa air dan listrik) dengan teknisi terdekat. TecFixora hanya perantara: platform tidak mengerjakan servis sendiri, dan pendapatan berasal dari komisi dan biaya layanan.

**Masalah yang dijawab**

- Pemilik perangkat sulit menemukan teknisi yang dekat dan terpercaya, harganya sering tidak jelas, dan tidak ada garansi.
- Teknisi hanya mendapat pelanggan dari kenalan atau mulut ke mulut, dan catatan kerjanya tidak tersimpan.

**Cara kerja pembayaran (DP lalu pelunasan)**

1. Teknisi mengirim penawaran resmi di chat: ongkos kunjungan, jasa servis, dan biaya layanan aplikasi.
2. Pelanggan menyetujui penawaran dan membayar **DP 30%** dari nilai jasa, ditambah biaya layanan aplikasi.
3. Dana ditahan lewat rekening bersama (escrow) dan baru diteruskan ke teknisi setelah servis selesai. Sisa pembayaran dilunasi setelah servis selesai.

Contoh dari desain: ongkos kunjungan Rp10.000 + jasa Rp65.000 + biaya layanan Rp1.500 = total Rp76.500. DP Rp24.000 (30% dari Rp75.000 = Rp22.500, ditambah biaya layanan Rp1.500), sisa pelunasan Rp52.500.

## 2. Tim dan Kartu Sprint

| Anggota | Peran | Kartu Sprint (Trello) | Cabang | Pull Request |
| --- | --- | --- | --- | --- |
| Aji Setyo Pranoto | Ketua | Alur Pencarian Teknisi: Beranda, Pemilihan kategori dan lokasi, Daftar teknisi terdekat, Profil teknisi | `fitur-pencarian-teknisi` | [Lihat PR](https://github.com/nisa425/TecFixora/pulls?q=is%3Apr+head%3Afitur-pencarian-teknisi) |
| Nabilah Nisa Hanifah | Anggota | Alur Chat, Penawaran, dan Pembayaran DP: Estimasi biaya, Chat dan penawaran, Pemilihan metode pembayaran DP, Konfirmasi pembayaran berhasil | `fitur-chat-penawaran-dp` | [Lihat PR](https://github.com/nisa425/TecFixora/pulls?q=is%3Apr+head%3Afitur-chat-penawaran-dp) |
| Seftian Dita Fahresa | Anggota | Alur Pelacakan, Pelunasan, dan Riwayat Pesanan: Pelacakan teknisi, Pelunasan dan ulasan, Daftar pesanan, Profil akun | `fitur-pelacakan-pelunasan-riwayat` | [Lihat PR](https://github.com/nisa425/TecFixora/pulls?q=is%3Apr+head%3Afitur-pelacakan-pelunasan-riwayat) |

Satu anggota mengerjakan satu kartu supaya tidak bentrok. Tangkapan layar kartu ada di bagian 10.

## 3. Bentuk MVP dan Alasannya

**Asumsi paling berisiko:** pemilik perangkat elektronik mau mencari teknisi, memesan, dan membayar DP lewat aplikasi, bukan menghubungi teknisi langsung di luar aplikasi.

**Bentuk MVP yang dipilih:** prototipe klik yang diuji, dengan alur layar dari mencari teknisi sampai pembayaran DP.

**Alasan:** yang belum diketahui adalah apakah pengguna bisa memahami alur layar sendiri dan mau melanjutkan sampai membayar DP. Hal itu bisa diukur dari persen pengguna yang menyelesaikan tugas, tanpa membangun sistem teknisi, pembayaran, dan data nyata yang mahal. Karena itu tim membuat layar yang bisa dicoba dengan data contoh, lalu mengujinya ke pengguna sungguhan.

**Sprint Goal:** pelanggan dapat mencari teknisi terdekat, memilih layanan dan lokasi, menyetujui penawaran dengan DP, sampai memantau pesanannya.

## 4. Cara Menjalankan atau Membuka MVP

**Lewat komputer sendiri:**

```bash
git clone https://github.com/nisa425/TecFixora.git
cd TecFixora
# [ISI: cara membuka berkas prototipe atau menjalankan kode, sesuai isi repositori]
```

- Alat yang dipakai: Google Stitch (desain layar), GitHub (versi dan kerja bersama), Trello (papan kerja)
- Data pada layar adalah data contoh (nama teknisi, harga, dan alamat fiktif).
- Kunci API dan kata sandi tidak disimpan di repositori. Gunakan berkas lokal yang tidak ikut ke GitHub (contoh: `.env`).

## 5. Alur Kerja Tim di Git

1. Ambil versi terbaru: `git switch main`, lalu `git pull`.
2. Buat cabang untuk kartu sendiri: `git switch -c <nama-cabang>`.
3. Simpan tiap bagian kecil dengan `git add .` dan `git commit -m "..."`. Pesan commit menyebut apa yang berubah dan kartunya.
4. Kirim ke GitHub: `git push -u origin <nama-cabang>`.
5. Buka Pull Request dari cabang ke `main`, lalu minta review teman satu tim.
6. Gabungkan (Merge) setelah Definition of Done terpenuhi, lalu `git switch main` dan `git pull`.

Akun GitHub `sugacode` sudah diundang sebagai collaborator (Settings, Collaborators, Add people).

## 6. Definition of Done

Sebuah kartu boleh dipindah ke Done bila:

- [ ] Semua layar pada checklist kartu sudah selesai.
- [ ] Hasilnya sudah digabung ke `main` lewat Pull Request yang direview teman.
- [ ] Sudah dicoba di peramban dan di ponsel.
- [ ] Tampilan dan alurnya sesuai PRD dan desain.
- [ ] Sudah dilihat Product Owner.
- [ ] Tidak ada kunci API atau kata sandi di repositori.

## 7. Catatan Uji Pengguna

**Pemeriksaan sendiri sebelum diuji pengguna**

| Pemeriksaan | Hasil |
| --- | --- |
| Alur utama: cari teknisi sampai pembayaran DP berhasil, tanpa kesalahan | Belum diperiksa |
| Input salah: kolom kosong atau tidak masuk akal tidak merusak tampilan | Belum diperiksa |
| Perangkat lain: dibuka di ponsel atau peramban lain | Belum diperiksa |

**Uji dengan pengguna.** Status: belum dilakukan pada saat README ini ditulis. Rencananya minimal tiga orang di luar tim. Tugas yang akan diberikan: *"Cari teknisi untuk servis AC, setujui penawarannya, lalu bayar DP."* Penguji tidak dibantu, hanya diperhatikan, dan hasilnya dicatat di tabel berikut.

| Pengguna | Tugas | Berhasil? | Hambatan yang terlihat | Perbaikan yang direncanakan |
| --- | --- | --- | --- | --- |
| P1 | Cari teknisi servis AC, setujui penawaran, bayar DP | Belum diuji | - | - |
| P2 | Cari teknisi servis AC, setujui penawaran, bayar DP | Belum diuji | - | - |
| P3 | Cari teknisi servis AC, setujui penawaran, bayar DP | Belum diuji | - | - |

## 8. Yang Sengaja Belum Dibuat

| Hal | Alasan |
| --- | --- |
| Pelacakan teknisi dan Daftar pesanan (kartu Seftian Dita Fahresa) | Kartu belum selesai (checklist 2 dari 4 layar); dilanjutkan pada Sprint berikutnya |
| Aplikasi teknisi (verifikasi, terima atau tolak order, kirim penawaran, biaya tambahan) | MVP fokus menguji sisi pelanggan lebih dulu, karena asumsi paling berisiko ada di sana |
| Dashboard admin (komisi, sengketa, analitik) | Tidak dibutuhkan untuk menguji alur pelanggan |
| Pembayaran DP sungguhan lewat penyedia pembayaran dan escrow nyata | Perlu akun dan izin penyedia; di MVP alur DP ditampilkan dengan data contoh |
| Pelacakan teknisi real-time lewat GPS | Biaya dan waktu pembuatan besar; MVP memakai tampilan status bertahap |
| Uji dengan pengguna (minimal tiga orang) | Belum dilakukan; menunggu seluruh layar selesai |
| Layanan darurat, langganan servis berkala, diagnosis awal berbasis AI | Fitur pembeda untuk tahap setelah MVP terbukti dipakai |

## 9. Dokumentasi Alur Utama

Tiga layar alur utama pelanggan:

| 1. Beranda dan teknisi standby | 2. Pilih layanan dan lokasi | 3. Chat dan penawaran DP |
| --- | --- | --- |
| ![Beranda](docs/screenshots/01-beranda.png) | ![Pilih layanan dan lokasi](docs/screenshots/02-pilih-layanan-lokasi.png) | ![Chat dan penawaran DP](docs/screenshots/03-chat-penawaran-dp.png) |

## 10. Papan Kerja

Kartu Sprint dikelola di Trello dengan kolom To Do, Doing, dan Done: https://trello.com/b/ofTGTQzA/tecfixora-%F0%9F%94%A7

| Aji Setyo Pranoto | Nabilah Nisa Hanifah | Seftian Dita Fahresa |
| --- | --- | --- |
| ![Kartu Aji](docs/trello/kartu-aji-pencarian-teknisi.png) | ![Kartu Nabilah](docs/trello/kartu-nabilah-chat-penawaran-dp.png) | ![Kartu Seftian](docs/trello/kartu-seftian-pelacakan-pelunasan-riwayat.png) |
