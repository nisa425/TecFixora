import 'package:flutter/material.dart';

import 'app_scope.dart';
import 'screens/main_shell.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const OmahServisApp());
}

class OmahServisApp extends StatefulWidget {
  const OmahServisApp({super.key});

  @override
  State<OmahServisApp> createState() => _OmahServisAppState();
}

class _OmahServisAppState extends State<OmahServisApp> {
  final AppState _state = AppState();

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: _state,
      child: MaterialApp(
        title: 'OmahServis',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const MainShell(),
      ),
    );
  }
}
