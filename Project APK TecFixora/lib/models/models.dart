import 'package:flutter/material.dart';

/// Akun pelanggan yang tersimpan secara lokal di perangkat (tanpa database).
class AppUser {
  const AppUser({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.passwordHash,
    required this.salt,
    required this.createdAt,
  });

  final String id;
  final String name;
  final String username;
  final String email;

  /// Nomor WhatsApp/telepon yang sudah dinormalisasi (diawali 08).
  final String phone;

  /// Hash password (SHA-256 + salt). Password asli tidak pernah disimpan.
  final String passwordHash;
  final String salt;
  final String createdAt;

  /// Inisial nama untuk avatar, mis. "Seftian Pratama" -> "SP".
  String get initials {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) {
      final word = parts.first;
      return word.substring(0, word.length >= 2 ? 2 : 1).toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'username': username,
    'email': email,
    'phone': phone,
    'passwordHash': passwordHash,
    'salt': salt,
    'createdAt': createdAt,
  };

  factory AppUser.fromJson(Map<String, dynamic> json) => AppUser(
    id: json['id'] as String? ?? '',
    name: json['name'] as String? ?? '',
    username: json['username'] as String? ?? '',
    email: json['email'] as String? ?? '',
    phone: json['phone'] as String? ?? '',
    passwordHash: json['passwordHash'] as String? ?? '',
    salt: json['salt'] as String? ?? '',
    createdAt: json['createdAt'] as String? ?? '',
  );

  AppUser copyWith({
    String? name,
    String? username,
    String? email,
    String? phone,
  }) => AppUser(
    id: id,
    name: name ?? this.name,
    username: username ?? this.username,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    passwordHash: passwordHash,
    salt: salt,
    createdAt: createdAt,
  );
}

/// Kategori layanan yang bisa dipilih pelanggan.
class ServiceCategory {
  const ServiceCategory({
    required this.id,
    required this.label,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.basePrice,
  });

  final String id;
  final String label;
  final String subtitle;
  final String description;
  final IconData icon;

  /// Harga jasa "mulai dari" dalam Rupiah.
  final int basePrice;
}

/// Detail layanan per kategori.
///
/// Dipakai layar jadwal & pilih teknisi supaya teks tidak lagi selalu
/// menyebut "AC" untuk semua kategori.
class CategoryDetail {
  const CategoryDetail({
    required this.serviceLabel,
    required this.unitLabel,
    required this.unitHint,
    required this.extras,
  });

  /// Nama paket layanan, mis. "Servis & Cuci AC Standar".
  final String serviceLabel;

  /// Satuan unit, mis. "AC" atau "Mesin Cuci".
  final String unitLabel;

  /// Keterangan jenis/tipe unit, mis. "AC Wall Split / Inverter (0,5-2 PK)".
  final String unitHint;

  /// Pekerjaan tambahan yang bisa dipilih pelanggan.
  final List<String> extras;
}

/// Teknisi mitra TecFixora.
class Technician {
  const Technician({
    required this.id,
    required this.name,
    required this.specialty,
    required this.distanceKm,
    required this.rating,
    required this.reviewCount,
    required this.completedJobs,
    required this.categoryIds,
    required this.skills,
    this.photoAsset,
    this.phone,
  });

  final String id;
  final String name;
  final String specialty;
  final double distanceKm;
  final double rating;
  final int reviewCount;
  final int completedJobs;

  /// Kategori layanan yang benar-benar dikuasai teknisi ini.
  final List<String> categoryIds;

  /// Keahlian nyata teknisi (bukan ditempel dari kategori yang dipilih).
  final List<String> skills;

  /// Foto teknisi (null = pakai avatar ikon).
  final String? photoAsset;

  /// Nomor telepon teknisi untuk tombol "Telepon".
  final String? phone;

  String get distanceLabel => '${distanceKm.toStringAsFixed(1)} km';

  /// "1.420" -> format ribuan gaya Indonesia.
  String get reviewLabel {
    final digits = reviewCount.toString();
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buffer.write('.');
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }
}

/// Pesanan lama untuk tab Riwayat & klaim garansi.
class PastOrder {
  const PastOrder({
    required this.id,
    required this.service,
    required this.technician,
    required this.date,
    required this.total,
    this.warrantyActive = false,
    this.reviewed = false,
    this.icon = Icons.ac_unit_rounded,
  });

  final String id;
  final String service;
  final String technician;
  final String date;
  final int total;
  final bool warrantyActive;
  final bool reviewed;
  final IconData icon;
}
