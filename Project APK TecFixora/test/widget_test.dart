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
}
