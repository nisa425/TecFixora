# Tampilan Admin — OmahServis

Prototipe antarmuka **panel admin OmahServis** untuk TecFixora (Tugas Pertemuan 12, Mata Kuliah Technopreneurship, Universitas Muhammadiyah Magelang).

Dibuat oleh **Aji Setyo Pranoto** (Ketua / Pengembangan Tampilan Admin).

## Halaman

| Folder | Halaman | Isi |
| --- | --- | --- |
| `login/` | Login Admin | Form masuk, brand panel, akun demo |
| `dashboard/` | Dashboard | Ringkasan pesanan, pendapatan, grafik, pesanan terbaru, teknisi teratas |
| `pesanan/` | Pesanan | Daftar & filter pesanan, drawer detail + timeline |
| `data-pelanggan/` | Data Pelanggan | Tabel pelanggan, pencarian, modal tambah |
| `data-teknisi/` | Data Teknisi | Daftar mitra, modal verifikasi teknisi |
| `transaksi/` | Transaksi | DP, pelunasan, refund, escrow, modal detail transaksi |
| `laporan-pengelolaan/` | Laporan & Pengelolaan | Rekap bulanan, komposisi layanan, kategori, pengaturan aplikasi |

## Cara Membuka

Tidak perlu install apa pun. Cukup buka `index.html` atau `login/code.html` di browser.

- Akun demo: `admin@omahservis.id` / `admin123`
- Tombol **Masuk** mengarah ke `dashboard/code.html`
- Menu sidebar mengarah ke halaman lain
- Tombol logout mengarah kembali ke halaman login

> Catatan: halaman memakai Tailwind CDN, Google Fonts, dan Material Symbols. Sambungkan internet agar tampilan tampil sempurna.

## Teknis

- HTML statis satu file per halaman (`code.html`), tanpa build tool.
- Tailwind CSS via CDN + konfigurasi warna di tiap file.
- Font **Plus Jakarta Sans**, ikon **Material Symbols**.
- **Responsive**: desktop (sidebar tetap, tabel penuh), tablet (grid lebih rapat), mobile (sidebar drawer, tabel berubah menjadi kartu).
- Data di dalamnya adalah **data contoh** untuk keperluan prototipe MVP.

## Design Token

| Peran | Warna |
| --- | --- |
| Primary / navigasi | `#163A8A` |
| Navy / teks utama | `#0F2347` |
| Action / CTA | `#D9541A` |
| Canvas | `#F6F8FD` |
| Border | `#E3E8F1` |
| Success | `#2E9E5B` |
| Warning | `#F5B301` |
| Danger | `#D64545` |

## Catatan untuk Repo

Agar konsisten dengan `Tampilan-User`, folder ini dapat ditempatkan di root repositori sebagai `Tampilan-Admin/` lalu di-commit melalui branch `fitur-pencarian-teknisi`.
