import 'dart:async';

import '../test/flutter_test_config.dart' as shared;

/// Pakai loader font yang sama dengan widget test agar tangkapan layar
/// dokumentasi memakai Plus Jakarta Sans + ikon Material asli.
Future<void> testExecutable(FutureOr<void> Function() testMain) =>
    shared.testExecutable(testMain);
