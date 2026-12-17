import 'package:flutter/material.dart';

import 'app_scope.dart';
import 'screens/login_screen.dart';
import 'screens/main_shell.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final state = AppState();
  await state.restoreSession();
  runApp(TecFixoraApp(state: state));
}

/// Akar aplikasi TecFixora.
class TecFixoraApp extends StatefulWidget {
  const TecFixoraApp({super.key, this.state});

  /// State opsional untuk pengujian; bila null aplikasi membuat sendiri.
  final AppState? state;

  @override
  State<TecFixoraApp> createState() => _TecFixoraAppState();
}

class _TecFixoraAppState extends State<TecFixoraApp> {
  late final AppState _state = widget.state ?? AppState();
  late final bool _ownsState = widget.state == null;

  @override
  void dispose() {
    if (_ownsState) _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: _state,
      child: MaterialApp(
        title: 'TecFixora',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const AuthGate(),
      ),
    );
  }
}

/// Menentukan layar pertama: Login bila belum masuk, MainShell bila sudah.
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    return state.isLoggedIn ? const MainShell() : const LoginScreen();
  }
}
