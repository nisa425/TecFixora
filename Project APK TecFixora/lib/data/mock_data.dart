import 'package:flutter/material.dart';

import '../models/models.dart';

/// Model satu pesan dalam percakapan.
class ChatMessage {
  const ChatMessage({required this.text, required this.time, required this.me});

  final String text;
  final String time;
  final bool me;

  /// Mengubah pesan menjadi Map agar bisa disimpan sebagai JSON.
  Map<String, dynamic> toJson() {
    return {'text': text, 'time': time, 'me': me};
  }

  /// Membaca pesan dari data JSON.
  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      text: json['text'] as String? ?? '',
      time: json['time'] as String? ?? '',
      me: json['me'] as bool? ?? false,
    );
  }
}

/// Membuat pesan awal ketika percakapan pertama kali dibuka.
List<ChatMessage> createInitialChatMessages(String technicianName) {
  return [
    ChatMessage(
      me: false,
      text: 'Halo, saya $technicianName. Ada yang bisa saya bantu?',
      time: '09.15',
    ),
  ];
}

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
      phone: '+62 812 1000 0001',
    ),
    Technician(
      name: 'Andi Prasetyo',
      specialty: 'Andi Servis Dingin',
      distanceKm: 1.4,
      rating: 4.9,
      reviewCount: 980,
      completedJobs: 512,
      photoAsset: 'assets/images/teknisi_budi.jpg',
      phone: '+62 812 1000 0002',
    ),
    Technician(
      name: 'Joko Susilo',
      specialty: 'Servis Kulkas & Cuci',
      distanceKm: 2.3,
      rating: 4.7,
      reviewCount: 640,
      completedJobs: 388,
      photoAsset: 'assets/images/teknisi_budi.jpg',
      phone: '+62 812 1000 0003',
    ),
    Technician(
      name: 'Rina Wulandari',
      specialty: 'Elektronik Rumah Tangga',
      distanceKm: 3.1,
      rating: 4.9,
      reviewCount: 320,
      completedJobs: 210,
      photoAsset: 'assets/images/teknisi_budi.jpg',
      phone: '+62 812 1000 0004',
    ),
  ];

  /// Detail tiap kategori. Kunci = ServiceCategory.id.
  static const categoryDetails = <String, CategoryDetail>{
    'ac': CategoryDetail(
      serviceLabel: 'Servis & Cuci AC Standar',
      unitLabel: 'AC',
      unitHint: 'AC Wall Split / Inverter (0,5–2 PK)',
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
      unitLabel: 'TV',
      unitHint: 'TV LED / Smart TV 32–55 inci',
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
      unitLabel: 'Titik',
      unitHint: 'Pompa air, MCB, atau instalasi rumah',
      extras: [
        'Pompa Tidak Menyala',
        'MCB Sering Jeglek',
        'Ganti Kabel',
        'Cek Arus',
      ],
    ),
    'pemanas': CategoryDetail(
      serviceLabel: 'Servis Pemanas Air Standar',
      unitLabel: 'Pemanas',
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
      unitLabel: 'Unit',
      unitHint: 'Ceritakan alat & keluhannya',
      extras: ['Tidak Menyala', 'Berisik', 'Panas Berlebih', 'Konsultasi Dulu'],
    ),
  };

  /// Detail kategori terpilih.
  static CategoryDetail detailFor(ServiceCategory? category) =>
      categoryDetails[category?.id] ?? categoryDetails['lain']!;

  /// Nomor customer care OmahServis.
  static const customerCarePhone = '+62 821 2345 6789';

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
