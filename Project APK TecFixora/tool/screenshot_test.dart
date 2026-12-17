import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:omahservis_customer/main.dart';
import 'package:omahservis_customer/models/models.dart';
import 'package:omahservis_customer/state/app_state.dart';

/// Menghasilkan tangkapan layar dokumentasi pada 390x844.
/// Jalankan dengan: flutter test --update-goldens test/screenshot_test.dart
void main() {
  Future<void> start(WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final state = AppState()
      ..currentUser = const AppUser(
        id: 'tangkapan-layar',
        name: 'Seftian Pratama',
        username: 'seftian',
        email: 'seftian@contoh.id',
        phone: '081234567890',
        passwordHash: 'hash',
        salt: 'salt',
        createdAt: '2026-12-17T00:00:00.000',
      );
    addTearDown(state.dispose);
    await tester.pumpWidget(RepaintBoundary(child: TecFixoraApp(state: state)));
    await tester.runAsync(() async {
      await precacheImage(
        const AssetImage('assets/images/teknisi_budi.jpg'),
        tester.element(find.byType(MaterialApp)),
      );
    });
    await tester.pumpAndSettle();
  }

  Future<void> shot(WidgetTester tester, String name) async {
    await tester.pump(const Duration(milliseconds: 120));
    await expectLater(
      find.byType(RepaintBoundary).first,
      matchesGoldenFile('../docs/screenshots/$name.png'),
    );
  }

  testWidgets('Tangkapan alur pemesanan', (tester) async {
    await start(tester);
    await shot(tester, '01-beranda');

    await tester.tap(find.text('Servis AC').first);
    await tester.pumpAndSettle();
    await shot(tester, '02-pilih-layanan');

    await tester.tap(find.textContaining('Lanjut Cari Teknisi Terdekat'));
    await tester.pumpAndSettle();
    await shot(tester, '03-pilih-teknisi');

    final chat = find.text('Chat').first;
    await tester.ensureVisible(chat);
    await tester.pumpAndSettle();
    await tester.tap(chat);
    await tester.pumpAndSettle();
    await shot(tester, '04-chat-penawaran');

    await tester.tap(find.byIcon(Icons.arrow_back_rounded).first);
    await tester.pumpAndSettle();

    final choose = find.text('Pilih & Pesan').first;
    await tester.ensureVisible(choose);
    await tester.pumpAndSettle();
    await tester.tap(choose);
    await tester.pumpAndSettle();

    await tester.tap(find.textContaining('Konfirmasi & Lanjut Bayar DP'));
    await tester.pumpAndSettle();
    await shot(tester, '05-pembayaran-dp');

    await tester.tap(find.textContaining('Bayar DP Sekarang'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.text('Saya Sudah Bayar (simulasi)'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    await tester.tap(find.textContaining('Lacak Teknisi'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await shot(tester, '06-lacak-teknisi');

    await tester.pump(const Duration(seconds: 13));
    await tester.pump();
    await tester.tap(find.text('Konfirmasi & Pelunasan'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await shot(tester, '07-pelunasan-ulasan');
  });

  testWidgets('Tangkapan tab pesanan, profil, dan garansi', (tester) async {
    await start(tester);

    await tester.tap(find.text('Pesanan').last);
    await tester.pumpAndSettle();
    await shot(tester, '08-pesanan');

    await tester.tap(find.text('Profil').last);
    await tester.pumpAndSettle();
    await shot(tester, '09-profil');

    await tester.tap(find.text('Pesanan').last);
    await tester.pumpAndSettle();

    final claim = find.text('Ajukan Klaim Garansi').first;
    await tester.ensureVisible(claim);
    await tester.pumpAndSettle();
    await tester.tap(claim);
    await tester.pumpAndSettle();
    await shot(tester, '10-klaim-garansi');

    await tester.tap(find.text('AC Kurang Dingin / Hembusan Hangat'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ajukan Klaim Sekarang'));
    await tester.pumpAndSettle();
    await shot(tester, '11-klaim-berhasil');

    await tester.tap(find.text('Lacak Kunjungan Teknisi'));
    await tester.pumpAndSettle();
    await shot(tester, '12-lacak-garansi');
  });
}
