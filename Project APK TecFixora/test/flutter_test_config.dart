import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Memuat font asli Plus Jakarta Sans supaya layout di widget test
/// memakai metrik teks yang sama dengan aplikasi (bukan font default test).
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();

  final loader = FontLoader('PlusJakartaSans');
  for (final weight in ['400', '500', '600', '700', '800']) {
    loader.addFont(rootBundle.load('assets/fonts/PlusJakartaSans-$weight.ttf'));
  }
  await loader.load();

  // Ikon Material juga perlu dimuat agar tidak tampil sebagai kotak kosong
  // saat widget test dijalankan (mis. untuk dokumentasi tangkapan layar).
  final flutterRoot = Platform.environment['FLUTTER_ROOT'];
  if (flutterRoot != null) {
    final iconFile = File(
      '$flutterRoot/bin/cache/artifacts/material_fonts/'
      'materialicons-regular.otf',
    );
    if (iconFile.existsSync()) {
      final bytes = await iconFile.readAsBytes();
      final iconLoader = FontLoader('MaterialIcons');
      iconLoader.addFont(Future<ByteData>.value(ByteData.view(bytes.buffer)));
      await iconLoader.load();
    }
  }

  await testMain();
}
