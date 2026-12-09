import 'package:flutter/widgets.dart';

import 'state/app_state.dart';

/// Menyediakan [AppState] ke seluruh widget tree (termasuk route yang di-push).
class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child})
    : super(notifier: state);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope tidak ditemukan di widget tree.');
    return scope!.notifier!;
  }
}
