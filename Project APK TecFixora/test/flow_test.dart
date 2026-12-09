import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:omahservis_customer/main.dart';

void main() {
  testWidgets('Beranda menampilkan header, banner, dan teknisi terdekat', (
    tester,
  ) async {
    await tester.pumpWidget(const OmahServisApp());
    await tester.pump();

    expect(find.text('OmahServis'), findsOneWidget);
    expect(find.text('Butuh Teknisi Hari Ini?'), findsOneWidget);
    expect(find.text('Pilihan Kategori Servis'), findsOneWidget);
    expect(find.text('Pak Budi Santoso'), findsOneWidget);
    expect(find.text('Pilih Teknisi'), findsWidgets);
  });

  testWidgets('Alur pesan servis: beranda sampai ulasan', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const OmahServisApp());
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

    // 06 Pelacakan: timer simulasi 4 detik per tahap.
    expect(find.text('Pelacakan Teknisi'), findsOneWidget);
    await tester.pump(const Duration(seconds: 13));
    await tester.pump();
    await tester.tap(find.text('Konfirmasi & Pelunasan'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    // 07 Pelunasan & ulasan.
    expect(find.text('Pelunasan & Ulasan Servis'), findsOneWidget);
    await tester.tap(find.textContaining('Bayar & Kirim Ulasan'));
    await tester.pumpAndSettle();

    // Kembali ke tab Pesanan dengan status selesai.
    expect(find.text('Daftar Pesanan'), findsOneWidget);
    expect(find.text('Selesai'), findsWidgets);
  });
}
