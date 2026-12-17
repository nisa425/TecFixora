import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:omahservis_customer/app_scope.dart';
import 'package:omahservis_customer/data/mock_data.dart';
import 'package:omahservis_customer/main.dart';
import 'package:omahservis_customer/models/models.dart';
import 'package:omahservis_customer/screens/payment_screen.dart';
import 'package:omahservis_customer/screens/schedule_screen.dart';
import 'package:omahservis_customer/state/app_state.dart';
import 'package:omahservis_customer/theme/app_theme.dart';

/// Membungkus layar alur dengan [AppScope] & tema aplikasi.
Widget _wrap(AppState state, Widget child) {
  return AppScope(
    state: state,
    child: MaterialApp(theme: AppTheme.light, home: child),
  );
}

/// State dengan sesi login aktif untuk menguji alur setelah masuk.
AppState _signedInState() {
  return AppState()
    ..currentUser = const AppUser(
      id: 'uji-alur',
      name: 'Seftian Pratama',
      username: 'seftian',
      email: 'seftian@contoh.id',
      phone: '081234567890',
      passwordHash: 'hash',
      salt: 'salt',
      createdAt: '2026-12-17T00:00:00.000',
    );
}

/// Memasang aplikasi dengan pengguna yang sudah login.
Future<AppState> _pumpSignedInApp(WidgetTester tester) async {
  final state = _signedInState();
  addTearDown(state.dispose);
  await tester.pumpWidget(TecFixoraApp(state: state));
  await tester.pump();
  return state;
}

void main() {
  testWidgets('Beranda menampilkan header, banner, dan teknisi terdekat', (
    tester,
  ) async {
    await _pumpSignedInApp(tester);

    expect(find.text('TecFixora'), findsOneWidget);
    expect(find.text('Butuh Teknisi Hari Ini?'), findsOneWidget);
    expect(find.text('Pilihan Kategori Servis'), findsOneWidget);
    expect(find.text('Pak Budi Santoso'), findsOneWidget);
    expect(find.text('Pilih Teknisi'), findsWidgets);
  });

  testWidgets('Alur pesan servis: beranda sampai ulasan', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await _pumpSignedInApp(tester);
    await tester.pumpAndSettle();

    // 01 Beranda -> 01b Pilih layanan & lokasi.
    await tester.tap(find.text('Servis AC').first);
    await tester.pumpAndSettle();
    expect(find.text('Pilih Layanan & Lokasi'), findsOneWidget);

    // 02b Pilih teknisi.
    await tester.tap(find.textContaining('Lanjut Cari Teknisi Terdekat'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Pilih Teknisi'), findsWidgets);

    final choose = find.text('Pilih & Pesan').first;
    await tester.ensureVisible(choose);
    await tester.pumpAndSettle();
    await tester.tap(choose);
    await tester.pumpAndSettle();

    // 03 Detail pemesanan & estimasi.
    expect(find.text('Detail Pemesanan Servis'), findsOneWidget);
    await tester.tap(find.textContaining('Konfirmasi & Lanjut Bayar DP'));
    await tester.pumpAndSettle();

    // 05 Pembayaran DP + sheet QRIS (punya countdown, pakai pump manual).
    expect(find.textContaining('Pembayaran DP'), findsWidgets);
    await tester.tap(find.textContaining('Bayar DP Sekarang'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.textContaining('Scan QRIS'), findsOneWidget);
    await tester.tap(find.text('Saya Sudah Bayar (simulasi)'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    // 05b Status pembayaran.
    expect(find.text('Pembayaran DP Berhasil!'), findsOneWidget);
    await tester.tap(find.textContaining('Lacak Teknisi'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    // 06 Pelacakan: tiap tahap dimajukan manual (mode demo).
    expect(find.text('Pelacakan Teknisi'), findsOneWidget);
    for (var i = 0; i < 4; i++) {
      final next = find.text('Majukan tahap (mode demo)');
      if (next.evaluate().isEmpty) break;
      await tester.ensureVisible(next);
      await tester.pumpAndSettle();
      await tester.tap(next);
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text('Konfirmasi & Pelunasan'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    // 07 Pelunasan & ulasan.
    expect(find.text('Pelunasan & Ulasan Servis'), findsOneWidget);

    // Ulasan tanpa rating ditolak.
    await tester.tap(find.textContaining('Bayar & Kirim Ulasan'));
    await tester.pump();
    expect(find.textContaining('Pilih rating bintang dulu'), findsOneWidget);

    // Beri rating 5 bintang & pilih pelunasan tunai agar tanpa sheet.
    await tester.scrollUntilVisible(
      find.text('Bagaimana Kinerja Teknisi?'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.star_border_rounded).last);
    await tester.pumpAndSettle();

    final cash = find.text('Tunai ke Teknisi');
    await tester.scrollUntilVisible(
      cash,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(cash);
    await tester.pumpAndSettle();

    await tester.tap(find.textContaining('Bayar & Kirim Ulasan'));
    await tester.pumpAndSettle();

    // Kembali ke tab Pesanan dengan status selesai.
    expect(find.text('Daftar Pesanan'), findsOneWidget);
    expect(find.text('Selesai'), findsWidgets);
  });

  testWidgets('Jadwal kosong ditolak sebelum lanjut bayar DP', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    final state = AppState();
    addTearDown(state.dispose);
    state.selectCategory(MockData.categories.first);
    state.selectTechnician(MockData.technicians.first);
    state.setScheduleMode('later');

    await tester.pumpWidget(_wrap(state, const ScheduleScreen()));
    await tester.pumpAndSettle();

    await tester.tap(find.textContaining('Konfirmasi & Lanjut Bayar DP'));
    await tester.pump();

    expect(find.textContaining('Pilih jam kunjungan dulu'), findsOneWidget);
    expect(state.hasBooking, isFalse);
    expect(state.phase, OrderPhase.idle);

    // Setelah jam dipilih, pesanan dianggap lengkap.
    final slot = find.text(MockData.timeSlots.first);
    await tester.scrollUntilVisible(
      slot,
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(slot);
    await tester.pumpAndSettle();

    expect(state.hasBooking, isTrue);
    expect(state.scheduleSlot, MockData.timeSlots.first);
  });

  testWidgets('Sheet pembayaran kedaluwarsa menonaktifkan tombol bayar', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    var paid = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: PaymentSheet(
            amount: 50000,
            label: 'DP Servis AC',
            expirySeconds: 1,
            onPaid: () => paid = true,
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('00:01'), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    await tester.pump();

    expect(find.text('Kedaluwarsa'), findsOneWidget);
    expect(find.textContaining('Waktu Habis'), findsOneWidget);

    await tester.tap(find.textContaining('Waktu Habis'));
    await tester.pump();

    expect(paid, isFalse);
  });
}
