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
  });

  final String name;
  final String specialty;
  final double distanceKm;
  final double rating;
  final int reviewCount;
  final int completedJobs;

  /// Foto teknisi (null = pakai avatar ikon).
  final String? photoAsset;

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
