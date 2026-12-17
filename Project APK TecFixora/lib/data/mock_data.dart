import 'package:flutter/material.dart';

import '../models/models.dart';

/// Data contoh (mock) untuk prototipe.
/// Nanti tinggal diganti dengan response API.
abstract final class MockData {
  static const customerName = 'Pelanggan TecFixora';
  static const customerPhone = '0812-3456-7890';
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
      description: 'Pompa air, pompa listrik, MCB, dan instalasi rumah.',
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

  static ServiceCategory categoryById(String id) => categories.firstWhere(
    (category) => category.id == id,
    orElse: () => categories.last,
  );

  /// Kategori utama yang mewakili keahlian seorang teknisi.
  static ServiceCategory primaryCategoryFor(Technician technician) {
    if (technician.categoryIds.isEmpty) return categories.last;
    return categoryById(technician.categoryIds.first);
  }

  /// Kata kunci pencarian tambahan untuk tiap kategori.
  static const categoryKeywords = <String, List<String>>{
    'ac': [
      'service ac',
      'servis ac',
      'cuci ac',
      'isi freon',
      'ac split',
      'ac inverter',
      'pendingin',
    ],
    'cuci': [
      'service mesin cuci',
      'servis mesin cuci',
      'cuci drum',
      'pengering',
      'laundry',
    ],
    'kulkas': [
      'service kulkas',
      'servis kulkas',
      'lemari es',
      'freezer',
      'kompresor',
      'tidak dingin',
    ],
    'tv': [
      'service tv',
      'servis tv',
      'televisi',
      'led',
      'smart tv',
      'audio',
      'speaker',
    ],
    'dapur': [
      'service alat dapur',
      'servis alat dapur',
      'microwave',
      'oven',
      'kompor listrik',
      'rice cooker',
      'blender',
    ],
    'pompa': [
      'service pompa',
      'servis pompa',
      'pompa air',
      'pompa listrik',
      'instalasi listrik',
      'mcb',
      'kabel',
      'panel listrik',
    ],
    'pemanas': [
      'service pemanas air',
      'servis pemanas air',
      'water heater',
      'pemanas gas',
    ],
    'lain': [
      'service elektronik',
      'servis elektronik',
      'servis lainnya',
      'konsultasi',
      'elektronik rumah tangga',
    ],
  };

  static const suggestions = <String>[
    'servis AC',
    'mesin cuci',
    'kulkas',
    'TV',
    'alat dapur',
    'pompa listrik',
  ];

  /// Daftar teknisi mitra. Tiap teknisi punya kategori & keahlian nyata
  /// sehingga hasil pencarian dan daftar per kategori selalu relevan.
  static const technicians = <Technician>[
    Technician(
      id: 'budi',
      name: 'Pak Budi Santoso',
      specialty: 'Spesialis AC & Elektronik',
      distanceKm: 0.9,
      rating: 4.8,
      reviewCount: 1420,
      completedJobs: 864,
      categoryIds: ['ac'],
      skills: ['Servis AC', 'Cuci AC', 'Isi Freon', 'Bongkar Pasang AC'],
      photoAsset: 'assets/images/teknisi_budi.jpg',
      phone: '081210000001',
    ),
    Technician(
      id: 'andi',
      name: 'Andi Prasetyo',
      specialty: 'Teknisi AC Split & Inverter',
      distanceKm: 1.4,
      rating: 4.9,
      reviewCount: 980,
      completedJobs: 512,
      categoryIds: ['ac'],
      skills: ['Servis AC', 'Isi Freon', 'Perbaikan PCB AC', 'Instalasi AC'],
      phone: '081210000002',
    ),
    Technician(
      id: 'rina',
      name: 'Rina Wulandari',
      specialty: 'Teknisi AC & Pemanas Air',
      distanceKm: 2.2,
      rating: 4.8,
      reviewCount: 410,
      completedJobs: 265,
      categoryIds: ['ac', 'pemanas'],
      skills: [
        'Servis AC',
        'Cuci AC',
        'Servis Water Heater',
        'Ganti Elemen Pemanas',
      ],
      phone: '081210000004',
    ),
    Technician(
      id: 'slamet',
      name: 'Slamet Riyadi',
      specialty: 'Spesialis Mesin Cuci 1 & 2 Tabung',
      distanceKm: 1.1,
      rating: 4.8,
      reviewCount: 760,
      completedJobs: 421,
      categoryIds: ['cuci'],
      skills: [
        'Servis Mesin Cuci',
        'Ganti Dinamo',
        'Perbaikan Modul',
        'Bongkar Drum',
      ],
      phone: '081210000005',
    ),
    Technician(
      id: 'dwi',
      name: 'Dwi Lestari',
      specialty: 'Teknisi Mesin Cuci & Pengering',
      distanceKm: 2.6,
      rating: 4.7,
      reviewCount: 285,
      completedJobs: 149,
      categoryIds: ['cuci'],
      skills: [
        'Servis Mesin Cuci',
        'Pengering Lemah',
        'Ganti Seal Bocor',
        'Cuci Drum',
      ],
      phone: '081210000006',
    ),
    Technician(
      id: 'joko',
      name: 'Joko Susilo',
      specialty: 'Spesialis Kulkas & Mesin Cuci',
      distanceKm: 2.3,
      rating: 4.7,
      reviewCount: 640,
      completedJobs: 388,
      categoryIds: ['kulkas', 'cuci'],
      skills: [
        'Servis Kulkas',
        'Servis Mesin Cuci',
        'Isi Freon Kulkas',
        'Ganti Kompresor',
      ],
      phone: '081210000003',
    ),
    Technician(
      id: 'hendra',
      name: 'Hendra Wijaya',
      specialty: 'Spesialis Kulkas 1 & 2 Pintu',
      distanceKm: 1.6,
      rating: 4.9,
      reviewCount: 530,
      completedJobs: 302,
      categoryIds: ['kulkas'],
      skills: [
        'Servis Kulkas',
        'Isi Freon Kulkas',
        'Ganti Kompresor',
        'Perbaikan Defrost',
      ],
      phone: '081210000007',
    ),
    Technician(
      id: 'agus',
      name: 'Agus Setiawan',
      specialty: 'Teknisi Kulkas & Freezer',
      distanceKm: 2.9,
      rating: 4.6,
      reviewCount: 210,
      completedJobs: 118,
      categoryIds: ['kulkas'],
      skills: [
        'Servis Kulkas',
        'Freezer Tidak Dingin',
        'Ganti Termostat',
        'Cek Kebocoran',
      ],
      phone: '081210000008',
    ),
    Technician(
      id: 'bayu',
      name: 'Bayu Pratama',
      specialty: 'Spesialis TV LED & Smart TV',
      distanceKm: 1.8,
      rating: 4.8,
      reviewCount: 460,
      completedJobs: 251,
      categoryIds: ['tv'],
      skills: [
        'Servis TV LED',
        'Ganti Panel TV',
        'Perbaikan Backlight',
        'Update Firmware Smart TV',
      ],
      phone: '081210000009',
    ),
    Technician(
      id: 'fajar',
      name: 'Fajar Nugroho',
      specialty: 'Teknisi TV & Audio Rumah',
      distanceKm: 2.7,
      rating: 4.7,
      reviewCount: 190,
      completedJobs: 104,
      categoryIds: ['tv'],
      skills: [
        'Servis TV LED',
        'Perbaikan Suara TV',
        'Servis Speaker',
        'Instalasi Antena',
      ],
      phone: '081210000010',
    ),
    Technician(
      id: 'siti',
      name: 'Siti Aminah',
      specialty: 'Spesialis Alat Dapur Listrik',
      distanceKm: 1.3,
      rating: 4.9,
      reviewCount: 350,
      completedJobs: 207,
      categoryIds: ['dapur'],
      skills: [
        'Servis Microwave',
        'Servis Oven Listrik',
        'Servis Kompor Listrik',
        'Ganti Tombol Panel',
      ],
      phone: '081210000011',
    ),
    Technician(
      id: 'wahyu',
      name: 'Wahyu Hidayat',
      specialty: 'Teknisi Alat Dapur & Elektronik',
      distanceKm: 2.5,
      rating: 4.7,
      reviewCount: 240,
      completedJobs: 132,
      categoryIds: ['dapur', 'lain'],
      skills: [
        'Servis Microwave',
        'Servis Rice Cooker',
        'Servis Blender',
        'Cek Korsleting',
      ],
      phone: '081210000012',
    ),
    Technician(
      id: 'bambang',
      name: 'Bambang Sutrisno',
      specialty: 'Spesialis Pompa Air & Instalasi Listrik',
      distanceKm: 1.9,
      rating: 4.9,
      reviewCount: 820,
      completedJobs: 474,
      categoryIds: ['pompa'],
      skills: [
        'Servis Pompa Air',
        'Instalasi Listrik Rumah',
        'Perbaikan MCB',
        'Ganti Kabel',
      ],
      phone: '081210000013',
    ),
    Technician(
      id: 'yusuf',
      name: 'Yusuf Maulana',
      specialty: 'Teknisi Pompa Listrik & Panel',
      distanceKm: 2.4,
      rating: 4.8,
      reviewCount: 330,
      completedJobs: 176,
      categoryIds: ['pompa'],
      skills: [
        'Servis Pompa Listrik',
        'Perbaikan Panel Listrik',
        'Cek Arus & Tegangan',
        'Ganti Kapasitor Pompa',
      ],
      phone: '081210000014',
    ),
    Technician(
      id: 'eko',
      name: 'Eko Purnomo',
      specialty: 'Teknisi Listrik & Pemanas Air',
      distanceKm: 3.0,
      rating: 4.7,
      reviewCount: 280,
      completedJobs: 155,
      categoryIds: ['pompa', 'pemanas'],
      skills: [
        'Perbaikan MCB',
        'Instalasi Kabel',
        'Servis Pompa Air',
        'Servis Water Heater',
      ],
      phone: '081210000015',
    ),
    Technician(
      id: 'nur',
      name: 'Nur Aini',
      specialty: 'Spesialis Pemanas Air Listrik & Gas',
      distanceKm: 2.0,
      rating: 4.8,
      reviewCount: 265,
      completedJobs: 141,
      categoryIds: ['pemanas'],
      skills: [
        'Servis Water Heater',
        'Ganti Elemen Pemanas',
        'Perbaikan Thermostat',
        'Cek Kebocoran Tabung',
      ],
      phone: '081210000016',
    ),
    Technician(
      id: 'teguh',
      name: 'Teguh Santoso',
      specialty: 'Teknisi Pemanas Air & Elektronik',
      distanceKm: 3.4,
      rating: 4.6,
      reviewCount: 170,
      completedJobs: 98,
      categoryIds: ['pemanas', 'lain'],
      skills: [
        'Servis Water Heater',
        'Perbaikan Thermostat',
        'Servis Elektronik Umum',
        'Cek Instalasi',
      ],
      phone: '081210000017',
    ),
    Technician(
      id: 'doni',
      name: 'Doni Kurniawan',
      specialty: 'Teknisi Elektronik Rumah Tangga',
      distanceKm: 2.8,
      rating: 4.7,
      reviewCount: 220,
      completedJobs: 120,
      categoryIds: ['lain', 'tv', 'dapur'],
      skills: [
        'Servis Elektronik Umum',
        'Servis TV',
        'Servis Alat Dapur',
        'Konsultasi Kerusakan',
      ],
      phone: '081210000018',
    ),
  ];

  /// Teknisi yang melayani kategori tertentu, diurutkan dari yang terdekat.
  static List<Technician> techniciansForCategory(String categoryId) {
    final list = technicians
        .where((technician) => technician.categoryIds.contains(categoryId))
        .toList();
    list.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
    return list;
  }

  /// Teknisi terdekat lintas kategori (untuk bagian "Standby Terdekat").
  static List<Technician> nearestTechnicians({int limit = 6}) {
    final list = [...technicians]
      ..sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
    return list.take(limit).toList();
  }

  // -------------------------------------------------------------------
  // Pencarian teknisi
  // -------------------------------------------------------------------

  static const _fillerTokens = <String>{
    'servis',
    'service',
    'servic',
    'jasa',
    'teknisi',
    'ahli',
    'perbaikan',
    'reparasi',
    'cari',
    'yang',
    'di',
    'nya',
    'dong',
    'kak',
    'min',
    'mau',
    'butuh',
  };

  static List<String> _tokens(String text) {
    return text
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), ' ')
        .split(' ')
        .where((token) => token.isNotEmpty)
        .map((token) {
          if (token == 'service' || token == 'servic') return 'servis';
          return token;
        })
        .toList();
  }

  static List<Technician> searchTechnicians(
    String query, {
    String? categoryId,
  }) {
    final pool = categoryId == null
        ? [...technicians]
        : techniciansForCategory(categoryId);
    final allTokens = _tokens(query);
    final queryTokens = allTokens
        .where((token) => !_fillerTokens.contains(token))
        .toSet()
        .toList();

    if (queryTokens.isEmpty) {
      pool.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
      return pool;
    }

    final scored = <({Technician tech, int score})>[];
    for (final tech in pool) {
      final nameTokens = _tokens(tech.name);
      final specialtyTokens = _tokens(tech.specialty);
      final skillTokens = _tokens(tech.skills.join(' '));
      final categoryLabelTokens = tech.categoryIds
          .map((id) => categoryById(id).label)
          .join(' ');
      final labelTokens = _tokens(categoryLabelTokens);
      final keywordTokens = _tokens(
        [
          ...tech.categoryIds.expand(
            (id) => categoryKeywords[id] ?? const <String>[],
          ),
          ...tech.categoryIds.expand(
            (id) => categoryDetails[id]?.extras ?? const <String>[],
          ),
        ].join(' '),
      );
      // Semua kata kunci harus cocok dengan salah satu bagian data teknisi.
      var totalScore = 0;
      var matchesAll = true;
      for (final token in queryTokens) {
        int score = 0;
        bool matches(List<String> haystack) =>
            haystack.any((word) => word == token || word.startsWith(token));
        if (matches(nameTokens)) {
          score = 6;
        } else if (matches(specialtyTokens)) {
          score = 4;
        } else if (matches(labelTokens)) {
          score = 3;
        } else if (matches(skillTokens)) {
          score = 2;
        } else if (matches(keywordTokens)) {
          score = 1;
        }
        if (score == 0) {
          matchesAll = false;
          break;
        }
        totalScore += score;
      }
      if (matchesAll) {
        scored.add((tech: tech, score: totalScore));
      }
    }

    scored.sort((a, b) {
      final byScore = b.score.compareTo(a.score);
      if (byScore != 0) return byScore;
      return a.tech.distanceKm.compareTo(b.tech.distanceKm);
    });
    return scored.map((item) => item.tech).toList();
  }

  /// Detail tiap kategori. Kunci = [ServiceCategory.id].
  static const categoryDetails = <String, CategoryDetail>{
    'ac': CategoryDetail(
      serviceLabel: 'Servis & Cuci AC Standar',
      unitLabel: 'AC',
      unitHint: 'AC Wall Split / Inverter (0,5-2 PK)',
      extras: ['Cuci AC', 'Tambah Freon', 'Bongkar Pasang', 'Cek Kebocoran'],
    ),
    'cuci': CategoryDetail(
      serviceLabel: 'Servis Mesin Cuci Standar',
      unitLabel: 'Mesin Cuci',
      unitHint: 'Mesin cuci 1 atau 2 tabung',
      extras: ['Tidak Berputar', 'Bocor', 'Berisik', 'Pengering Lemah'],
    ),
    'kulkas': CategoryDetail(
      serviceLabel: 'Servis Kulkas Standar',
      unitLabel: 'Kulkas',
      unitHint: 'Kulkas 1 atau 2 pintu',
      extras: ['Tidak Dingin', 'Bocor', 'Bunga Es', 'Kompresor Berisik'],
    ),
    'tv': CategoryDetail(
      serviceLabel: 'Servis TV & Audio Standar',
      unitLabel: 'TV & Audio',
      unitHint: 'TV LED / Smart TV 32-55 inci',
      extras: [
        'Mati Total',
        'Layar Bergaris',
        'Tidak Ada Suara',
        'Ganti Panel',
      ],
    ),
    'dapur': CategoryDetail(
      serviceLabel: 'Servis Alat Dapur Standar',
      unitLabel: 'Alat Dapur',
      unitHint: 'Microwave, oven, atau kompor listrik',
      extras: ['Tidak Panas', 'Tombol Rusak', 'Korsleting', 'Bersihkan Kerak'],
    ),
    'pompa': CategoryDetail(
      serviceLabel: 'Servis Pompa & Instalasi Listrik',
      unitLabel: 'Pompa & Listrik',
      unitHint: 'Pompa air, pompa listrik, MCB, atau instalasi rumah',
      extras: [
        'Pompa Tidak Menyala',
        'MCB Sering Jeglek',
        'Ganti Kabel',
        'Cek Arus',
      ],
    ),
    'pemanas': CategoryDetail(
      serviceLabel: 'Servis Pemanas Air Standar',
      unitLabel: 'Pemanas Air',
      unitHint: 'Water heater listrik / gas',
      extras: [
        'Air Tidak Panas',
        'Bocor Tabung',
        'Thermostat Rusak',
        'Ganti Elemen',
      ],
    ),
    'lain': CategoryDetail(
      serviceLabel: 'Servis Elektronik Lainnya',
      unitLabel: 'Elektronik',
      unitHint: 'Ceritakan alat & keluhannya',
      extras: ['Tidak Menyala', 'Berisik', 'Panas Berlebih', 'Konsultasi Dulu'],
    ),
  };

  /// Detail kategori terpilih; jatuh ke "Servis Lainnya" bila tidak dikenal.
  static CategoryDetail detailFor(ServiceCategory? category) =>
      categoryDetails[category?.id] ?? categoryDetails['lain']!;

  /// Nomor customer care TecFixora.
  static const customerCarePhone = '082123456789';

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
      id: 'TFX-2401-0192',
      service: 'Servis Mesin Cuci',
      technician: 'Slamet Riyadi',
      date: '18 Nov 2026',
      total: 235000,
      warrantyActive: true,
      reviewed: true,
      icon: Icons.local_laundry_service_outlined,
    ),
    PastOrder(
      id: 'TFX-2401-0177',
      service: 'Cuci AC 2 Unit',
      technician: 'Pak Budi Santoso',
      date: '02 Nov 2026',
      total: 320000,
      warrantyActive: true,
      reviewed: false,
      icon: Icons.ac_unit_rounded,
    ),
    PastOrder(
      id: 'TFX-2401-0154',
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
