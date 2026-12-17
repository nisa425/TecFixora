import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:omahservis_customer/main.dart';
import 'package:omahservis_customer/models/models.dart';
import 'package:omahservis_customer/state/app_state.dart';
import 'package:omahservis_customer/widgets/brand_logo.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Aplikasi dimulai dari halaman masuk TecFixora', (tester) async {
    await tester.pumpWidget(const TecFixoraApp());
    await tester.pumpAndSettle();

    expect(find.text('Masuk ke Akun'), findsOneWidget);
    expect(find.text('TecFixora'), findsOneWidget);
    expect(find.text('Solusi Servis Terpercaya'), findsOneWidget);
    expect(find.byType(TecFixoraLogo), findsOneWidget);
    expect(find.text('Daftar sekarang'), findsOneWidget);
    expect(find.text('Pilihan Kategori Servis'), findsNothing);
  });

  testWidgets('Header login tidak terpotong di layar kecil & teks besar', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(960, 1440);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    tester.platformDispatcher.textScaleFactorTestValue = 1.4;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester.pumpWidget(const TecFixoraApp());
    await tester.pumpAndSettle();

    // Logo, nama, dan tagline tetap tampil utuh tanpa overflow.
    expect(find.byType(TecFixoraLogo), findsOneWidget);
    expect(find.text('TecFixora'), findsOneWidget);
    expect(find.text('Solusi Servis Terpercaya'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Beranda tampil setelah pengguna sudah masuk', (tester) async {
    final state = AppState()
      ..currentUser = const AppUser(
        id: 'uji-1',
        name: 'Seftian Pratama',
        username: 'seftian',
        email: 'seftian@contoh.id',
        phone: '081234567890',
        passwordHash: 'hash',
        salt: 'salt',
        createdAt: '2026-12-17T00:00:00.000',
      );
    addTearDown(state.dispose);

    await tester.pumpWidget(TecFixoraApp(state: state));
    await tester.pump();

    expect(find.text('Masuk ke Akun'), findsNothing);
    expect(find.text('TecFixora'), findsOneWidget);
    expect(find.text('Butuh Teknisi Hari Ini?'), findsOneWidget);
    expect(find.text('Pilihan Kategori Servis'), findsOneWidget);
    expect(find.text('Pak Budi Santoso'), findsOneWidget);
    expect(find.text('Pilih Teknisi'), findsWidgets);
  });
}
