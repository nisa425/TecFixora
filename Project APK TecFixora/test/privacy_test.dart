import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:omahservis_customer/screens/privacy_screen.dart';
import 'package:omahservis_customer/theme/app_theme.dart';

void main() {
  setUp(() {
    ConsentStore.granted = false;
    ConsentStore.grantedAt = null;
  });

  testWidgets('Tombol setuju baru aktif setelah kotak centang dipilih', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => Navigator.of(context).push<bool>(
                  MaterialPageRoute<bool>(
                    builder: (_) => const PrivacyScreen(requireConsent: true),
                  ),
                ),
                child: const Text('buka'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('buka'));
    await tester.pumpAndSettle();

    expect(find.text('Kebijakan Privasi'), findsOneWidget);
    expect(find.text('Data yang dikumpulkan'), findsOneWidget);
    expect(find.byType(Checkbox), findsOneWidget);

    final setuju = find.ancestor(
      of: find.text('Setuju & lanjutkan'),
      matching: find.byType(FilledButton),
    );
    expect(tester.widget<FilledButton>(setuju).onPressed, isNull);

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(tester.widget<FilledButton>(setuju).onPressed, isNotNull);

    await tester.tap(setuju);
    await tester.pumpAndSettle();

    expect(ConsentStore.granted, isTrue);
    expect(ConsentStore.grantedAt, isNotNull);
    expect(find.text('buka'), findsOneWidget);
  });

  testWidgets('ensureConsent melewati layar bila sudah disetujui', (
    tester,
  ) async {
    ConsentStore.granted = true;
    ConsentStore.grantedAt = DateTime(2026, 12, 15);

    late bool hasil;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () async {
                  hasil = await ensureConsent(context);
                },
                child: const Text('cek'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('cek'));
    await tester.pumpAndSettle();

    expect(hasil, isTrue);
    expect(find.text('Kebijakan Privasi'), findsNothing);
  });
}
