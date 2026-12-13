import 'package:flutter/material.dart';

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

  /// Keterangan jenis/tipe unit, mis. "AC Wall Split / Inverter (0,5–2 PK)".
  final String unitHint;

  /// Pekerjaan tambahan yang bisa dipilih pelanggan.
  final List<String> extras;
}

/// Teknisi mitra OmahServis.
class Technician {
  const Technician({
    required this.name,
    required this.specialty,
    required this.distanceKm,
    required this.rating,
    required this.reviewCount,
    required this.completedJobs,
    this.photoAsset,
    this.phone,
  });

  final String name;
  final String specialty;
  final double distanceKm;
  final double rating;
  final int reviewCount;
  final int completedJobs;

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
