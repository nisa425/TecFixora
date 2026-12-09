import 'package:flutter/material.dart';

/// Palet warna OmahServis, diambil langsung dari design spec di Google Stitch
/// (lihat PRD proyek "OmahServis Customer App UI").
abstract final class AppColors {
  /// Navy utama - warna brand & tombol aksi utama.
  static const navy = Color(0xFF163A8A);

  /// Navy gelap - judul & teks tebal.
  static const navyDark = Color(0xFF0F2347);

  /// Oranye aksi (Pesan / Order) sesuai PRD.
  static const orange = Color(0xFFD9541A);

  /// Oranye tua untuk teks di atas latar oranye muda.
  static const secondary = Color(0xFFA93800);

  /// Oranye terang untuk badge / highlight.
  static const secondaryContainer = Color(0xFFFF6F34);

  /// Biru muda untuk pill / banner.
  static const blueSoft = Color(0xFFEAF1FF);

  /// Hijau sukses (badge, escrow, status aman).
  static const green = Color(0xFF2E9E5B);

  /// Hijau muda untuk background badge.
  static const greenSoft = Color(0xFFE6F6EC);

  /// Kuning rating bintang.
  static const star = Color(0xFFF5B301);

  /// Background halaman.
  static const background = Color(0xFFF6F8FD);

  static const white = Color(0xFFFFFFFF);

  /// Abu teks sekunder.
  static const gray = Color(0xFF6B7A90);

  /// Abu lebih terang untuk placeholder / hint.
  static const grayLight = Color(0xFF9AA6B8);

  /// Border kartu & input.
  static const border = Color(0xFFE3E8F1);

  /// Merah untuk notifikasi / peringatan.
  static const red = Color(0xFFD64545);

  /// Warna dasar gradient banner promo.
  static const bannerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFD7E6FF), Color(0xFFE4EFFF), Color(0xFFEEF5FF)],
  );

  /// Gradient lembut untuk kartu escrow.
  static const escrowGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFFE3F7EB), Color(0xFFF1FBF5)],
  );
}
