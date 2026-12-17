import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:omahservis_customer/data/mock_data.dart';
import 'package:omahservis_customer/main.dart';
import 'package:omahservis_customer/models/models.dart';
import 'package:omahservis_customer/state/app_state.dart';

AppState _signedInState() {
  return AppState()
    ..currentUser = const AppUser(
      id: 'uji-cari',
      name: 'Seftian Pratama',
      username: 'seftian',
      email: 'seftian@contoh.id',
      phone: '081234567890',
      passwordHash: 'hash',
      salt: 'salt',
      createdAt: '2026-12-17T00:00:00.000',
    );
}

void main() {
  group('Data teknisi & pencarian', () {
    test('setiap kategori punya teknisi yang relevan', () {
      expect(MockData.categories, hasLength(MockData.totalCategories));
      for (final category in MockData.categories) {
        final technicians = MockData.techniciansForCategory(category.id);
        expect(
          technicians,
          isNotEmpty,
          reason: 'Kategori ${category.label} harus punya teknisi.',
        );
        for (final technician in technicians) {
          expect(technician.categoryIds, contains(category.id));
          expect(technician.skills, isNotEmpty);
        }
      }
    });

    test('pencarian bebas menemukan teknisi sesuai kata kunci', () {
      const cases = <String, List<String>>{
        'servic pompa listrik': [
          'Bambang Sutrisno',
          'Yusuf Maulana',
          'Eko Purnomo',
        ],
        'service kulkas': ['Joko Susilo', 'Hendra Wijaya', 'Agus Setiawan'],
        'mesin cuci': ['Slamet Riyadi', 'Dwi Lestari', 'Joko Susilo'],
        'servis tv': ['Bayu Pratama', 'Fajar Nugroho', 'Doni Kurniawan'],
        'alat dapur': ['Siti Aminah', 'Wahyu Hidayat', 'Doni Kurniawan'],
        'servis ac': ['Pak Budi Santoso', 'Andi Prasetyo', 'Rina Wulandari'],
      };

      cases.forEach((query, expectedNames) {
        final results = MockData.searchTechnicians(query);
        final names = results.map((technician) => technician.name).toList();
        for (final name in expectedNames) {
          expect(
            names,
            contains(name),
            reason: 'Pencarian "$query" harus memuat $name.',
          );
        }
        if (query != 'servis ac') {
          expect(
            names,
            isNot(contains('Pak Budi Santoso')),
            reason:
                'Pencarian "$query" tidak boleh selalu menampilkan teknisi AC.',
          );
        }
      });
    });

    test('teknisi terpilih dipertahankan hanya untuk kategori yang dikuasai', () {
      final state = AppState();
      addTearDown(state.dispose);

      final rina = MockData.technicians.firstWhere((tech) => tech.id == 'rina');
      state.startBookingWithTechnician(rina);
      expect(state.technician?.id, 'rina');
      expect(state.category?.id, 'ac');

      final pemanas = MockData.categoryById('pemanas');
      state.selectCategory(pemanas, keepTechnician: true);
      expect(state.category?.id, 'pemanas');
      expect(state.technician?.id, 'rina');

      final kulkas = MockData.categoryById('kulkas');
      state.selectCategory(kulkas, keepTechnician: true);
      expect(state.category?.id, 'kulkas');
      expect(state.technician, isNull);
    });
  });

  testWidgets('Cari teknisi: ketik keluhan, lihat profil & chat, lalu pesan', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    final state = _signedInState();
    addTearDown(state.dispose);
    await tester.pumpWidget(TecFixoraApp(state: state));
    await tester.pumpAndSettle();

    // Buka pencarian dari kolom cari beranda.
    await tester.tap(find.text('Cari teknisi, servis AC, mesin cuci...'));
    await tester.pumpAndSettle();
    expect(find.text('Cari Teknisi'), findsOneWidget);

    // Ketik bebas, bukan sekadar memilih kategori.
    await tester.enterText(find.byType(TextField), 'servic pompa listrik');
    await tester.pumpAndSettle();
    expect(
      find.text('Hasil pencarian "servic pompa listrik"'),
      findsOneWidget,
    );
    expect(find.text('Bambang Sutrisno'), findsOneWidget);
    expect(find.text('Budi Santoso'), findsNothing);
    expect(find.text('Pak Budi Santoso'), findsNothing);

    // Lihat profil singkat sebelum memilih.
    await tester.tap(find.byTooltip('Lihat profil teknisi').first);
    await tester.pumpAndSettle();
    expect(find.text('Keahlian'), findsOneWidget);
    expect(find.text('Bambang Sutrisno'), findsWidgets);
    Navigator.of(tester.element(find.text('Keahlian'))).pop();
    await tester.pumpAndSettle();

    // Chat dengan teknisi menampilkan penawaran sesuai kategorinya.
    await tester.tap(find.text('Chat').first);
    await tester.pumpAndSettle();
    final offerTitle = find.text('Penawaran Resmi Teknisi');
    await tester.scrollUntilVisible(
      offerTitle,
      180,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(offerTitle, findsOneWidget);
    expect(
      find.textContaining('Servis Pompa & Instalasi Listrik'),
      findsOneWidget,
    );
    await tester.tap(find.byIcon(Icons.arrow_back_rounded).first);
    await tester.pumpAndSettle();

    // Pilih & pesan -> Pilih Layanan & Lokasi dengan teknisi terkunci.
    await tester.tap(find.text('Pilih & Pesan').first);
    await tester.pumpAndSettle();
    expect(find.text('Pilih Layanan & Lokasi'), findsOneWidget);
    expect(find.text('Teknisi Terpilih'), findsOneWidget);
    expect(find.text('Bambang Sutrisno'), findsOneWidget);
    expect(find.text('Lanjut Atur Jadwal'), findsOneWidget);
    expect(state.category?.id, 'pompa');
    expect(state.technician?.id, 'bambang');

    // Lanjut ke jadwal dengan teknisi & kategori yang sama.
    await tester.tap(find.text('Lanjut Atur Jadwal'));
    await tester.pumpAndSettle();
    expect(find.text('Detail Pemesanan Servis'), findsOneWidget);
    expect(find.text('Bambang Sutrisno'), findsWidgets);
    expect(state.category?.id, 'pompa');
    expect(state.technician?.id, 'bambang');
  });
}
