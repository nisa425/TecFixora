import 'package:flutter/material.dart';

import '../app_scope.dart';
import '../data/auth_service.dart';
import '../models/models.dart';
import '../theme/app_colors.dart';
import '../widgets/auth_ui.dart';
import '../widgets/flow_ui.dart';

/// Layar ubah data profil akun yang sedang login.
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key, required this.user});

  final AppUser user;

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _username;
  late final TextEditingController _email;
  late final TextEditingController _phone;

  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.user.name);
    _username = TextEditingController(text: widget.user.username);
    _email = TextEditingController(text: widget.user.email);
    _phone = TextEditingController(text: widget.user.phone);
  }

  @override
  void dispose() {
    _name.dispose();
    _username.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    setState(() => _error = null);
    if (!_formKey.currentState!.validate()) return;

    final state = AppScope.of(context);
    setState(() => _loading = true);
    final error = await state.updateProfile(
      name: _name.text,
      username: _username.text,
      email: _email.text,
      phone: _phone.text,
    );
    if (!mounted) return;
    if (error != null) {
      setState(() {
        _loading = false;
        _error = error;
      });
      return;
    }
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const FlowHeader(title: 'Ubah Profil', subtitle: 'Akun TecFixora'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: AuthCard(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Text(
                              'Data Akun',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: AppColors.navyDark,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Perubahan disimpan di perangkat ini dan langsung '
                              'ditampilkan di halaman profil.',
                              style: TextStyle(
                                fontSize: 11,
                                height: 1.45,
                                fontWeight: FontWeight.w500,
                                color: AppColors.gray,
                              ),
                            ),
                            const SizedBox(height: 16),
                            if (_error != null)
                              AuthErrorBanner(message: _error!),
                            AuthTextField(
                              label: 'Nama Lengkap',
                              controller: _name,
                              prefixIcon: Icons.badge_outlined,
                              textCapitalization: TextCapitalization.words,
                              textInputAction: TextInputAction.next,
                              validator: (value) =>
                                  AuthService.validateName(value ?? ''),
                            ),
                            const SizedBox(height: 12),
                            AuthTextField(
                              label: 'Username',
                              controller: _username,
                              prefixIcon: Icons.alternate_email_rounded,
                              textInputAction: TextInputAction.next,
                              validator: (value) =>
                                  AuthService.validateUsername(value ?? ''),
                            ),
                            const SizedBox(height: 12),
                            AuthTextField(
                              label: 'Email',
                              controller: _email,
                              prefixIcon: Icons.email_outlined,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              validator: (value) =>
                                  AuthService.validateEmail(value ?? ''),
                            ),
                            const SizedBox(height: 12),
                            AuthTextField(
                              label: 'Nomor WhatsApp',
                              controller: _phone,
                              prefixIcon: Icons.phone_android_rounded,
                              keyboardType: TextInputType.phone,
                              textInputAction: TextInputAction.done,
                              onFieldSubmitted: (_) => _save(),
                              validator: (value) =>
                                  AuthService.validatePhone(value ?? ''),
                            ),
                            const SizedBox(height: 18),
                            AuthPrimaryButton(
                              label: 'Simpan Perubahan',
                              icon: Icons.check_rounded,
                              loading: _loading,
                              onPressed: _save,
                            ),
                            const SizedBox(height: 8),
                            TextButton(
                              onPressed: _loading
                                  ? null
                                  : () => Navigator.of(context).maybePop(),
                              child: const Text(
                                'Batal',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.gray,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
