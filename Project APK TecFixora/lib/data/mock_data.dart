import 'package:flutter/material.dart';

import '../models/models.dart';

/// Data contoh (mock) untuk prototipe.
/// Nanti tinggal diganti dengan response API.
abstract final class MockData {
  static const customerName = 'Seftian Pratama';
  static const customerPhone = '+62 812 3456 7890';
  static const address = 'Jl. Pahlawan No. 42, Magelang';
  static const memberSince = 'Member sejak 2024';

  static const totalCategories = 8;

  static const categories = <ServiceCategory>[
    ServiceCategory(
      id: 'ac',
      label: 'Servis AC',
      subtitle: 'Split & Inverter',
      description: 'Cuci, isi freon, dan perbaikan AC.',
      icon: Icons.ac_unit_rounded,
      basePrice: 85000,
    ),
    ServiceCategory(
      id: 'cuci',
      label: 'Mesin Cuci',
      subtitle: '1 & 2 Tabung',
      description: 'Tidak berputar, bocor, atau berisik.',
      icon: Icons.local_laundry_service_outlined,
      basePrice: 75000,
    ),
    ServiceCategory(
      id: 'kulkas',
      label: 'Kulkas',
      subtitle: 'Semua Tipe',
      description: 'Tidak dingin, bocor, dan servis kompresor.',
      icon: Icons.kitchen_outlined,
      basePrice: 90000,
    ),
    ServiceCategory(
      id: 'tv',
      label: 'TV & Audio',
      subtitle: 'LED & Smart',
      description: 'Mati total, layar bergaris, dan suara.',
      icon: Icons.tv_rounded,
      basePrice: 80000,
    ),
    ServiceCategory(
      id: 'dapur',
      label: 'Alat Dapur',
      subtitle: 'Mikro & Oven',
      description: 'Microwave, oven, dan kompor listrik.',
      icon: Icons.microwave_outlined,
      basePrice: 65000,
    ),
    ServiceCategory(
      id: 'pompa',
      label: 'Pompa & Listrik',
      subtitle: 'Instalasi',
      description: 'Pompa air, MCB, dan instalasi rumah.',
      icon: Icons.bolt_rounded,
      basePrice: 95000,
    ),
    ServiceCategory(
      id: 'pemanas',
      label: 'Pemanas Air',
      subtitle: 'Water Heater',
      description: 'Air tidak panas dan kebocoran tabung.',
      icon: Icons.water_drop_outlined,
      basePrice: 100000,
    ),
    ServiceCategory(
      id: 'lain',
      label: 'Servis Lainnya',
      subtitle: 'Konsultasi',
      description: 'Ceritakan keluhan alat elektronik Anda.',
      icon: Icons.handyman_outlined,
      basePrice: 60000,
    ),
  ];

  static const technicians = <Technician>[
    Technician(
      name: 'Pak Budi Santoso',
      specialty: 'Spesialis AC & Elektronik',
      distanceKm: 0.9,
      rating: 4.8,
      reviewCount: 1420,
      completedJobs: 864,
      photoAsset: 'assets/images/teknisi_budi.jpg',
    ),
    Technician(
      name: 'Andi Prasetyo',
      specialty: 'Andi Servis Dingin',
      distanceKm: 1.4,
      rating: 4.9,
      reviewCount: 980,
      completedJobs: 512,
      photoAsset: 'assets/images/teknisi_budi.jpg',
    ),
    Technician(
      name: 'Joko Susilo',
      specialty: 'Servis Kulkas & Cuci',
      distanceKm: 2.3,
      rating: 4.7,
      reviewCount: 640,
      completedJobs: 388,
    ),
    Technician(
      name: 'Rina Wulandari',
      specialty: 'Elektronik Rumah Tangga',
      distanceKm: 3.1,
      rating: 4.9,
      reviewCount: 320,
      completedJobs: 210,
    ),
  ];

  static const timeSlots = <String>[
    '08:00',
    '09:00',
    '10:00',
    '11:00',
    '13:00',
    '14:00',
    '15:00',
    '16:00',
  ];

  static const pastOrders = <PastOrder>[
    PastOrder(
      id: 'OS-2401-0192',
      service: 'Servis Mesin Cuci',
      technician: 'Andi Prasetyo',
      date: '18 Nov 2026',
      total: 235000,
      warrantyActive: true,
      reviewed: true,
      icon: Icons.local_laundry_service_outlined,
    ),
    PastOrder(
      id: 'OS-2401-0177',
      service: 'Cuci AC 2 Unit',
      technician: 'Pak Budi Santoso',
      date: '02 Nov 2026',
      total: 320000,
      warrantyActive: true,
      reviewed: false,
      icon: Icons.ac_unit_rounded,
    ),
    PastOrder(
      id: 'OS-2401-0154',
      service: 'Servis Kulkas 2 Pintu',
      technician: 'Joko Susilo',
      date: '21 Okt 2026',
      total: 410000,
      warrantyActive: false,
      reviewed: true,
      icon: Icons.kitchen_outlined,
    ),
  ];
}
