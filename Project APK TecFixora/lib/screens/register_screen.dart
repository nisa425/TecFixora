import 'package:flutter/material.dart';

import '../app_scope.dart';
import '../data/auth_service.dart';
import '../theme/app_colors.dart';
import '../widgets/auth_ui.dart';

/// Layar daftar akun baru (lokal, tanpa database).
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _username = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  bool _obscurePass = true;
  bool _obscureConfirm = true;
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _username.dispose();
    _email.dispose();
    _phone.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_loading) return;
    FocusScope.of(context).unfocus();
    setState(() => _error = null);
    if (!_formKey.currentState!.validate()) return;

    final state = AppScope.of(context);
    setState(() => _loading = true);
    final error = await state.register(
      name: _name.text,
      username: _username.text,
      email: _email.text,
      phone: _phone.text,
      password: _password.text,
      confirmPassword: _confirm.text,
    );
    if (!mounted) return;
    if (error != null) {
      setState(() {
        _loading = false;
        _error = error;
      });
      return;
    }
    // Registrasi berhasil + otomatis login: kembali ke route utama yang kini
    // sudah berupa MainShell (beranda).
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      header: const AuthBrandHeader(
        tagline: 'Buat akun untuk memesan teknisi tepercaya',
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AuthCard(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Daftar Akun Baru',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: AppColors.navyDark,
                      letterSpacing: -0.4,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Lengkapi data di bawah. Setelah daftar, kamu langsung '
                    'masuk ke beranda.',
                    style: TextStyle(
                      fontSize: 11.5,
                      height: 1.45,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray,
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (_error != null) AuthErrorBanner(message: _error!),
                  AuthTextField(
                    label: 'Nama Lengkap',
                    controller: _name,
                    hint: 'Contoh: Seftian Pratama',
                    prefixIcon: Icons.badge_outlined,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.name],
                    validator: (value) => AuthService.validateName(value ?? ''),
                  ),
                  const SizedBox(height: 12),
                  AuthTextField(
                    label: 'Username',
                    controller: _username,
                    hint: '4-20 karakter, tanpa spasi',
                    prefixIcon: Icons.alternate_email_rounded,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.newUsername],
                    validator: (value) =>
                        AuthService.validateUsername(value ?? ''),
                  ),
                  const SizedBox(height: 12),
                  AuthTextField(
                    label: 'Email',
                    controller: _email,
                    hint: 'nama@email.com',
                    prefixIcon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.email],
                    validator: (value) =>
                        AuthService.validateEmail(value ?? ''),
                  ),
                  const SizedBox(height: 12),
                  AuthTextField(
                    label: 'Nomor WhatsApp',
                    controller: _phone,
                    hint: '08xxxxxxxxxx atau +62xxxxxxxxxx',
                    prefixIcon: Icons.phone_android_rounded,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.telephoneNumber],
                    validator: (value) =>
                        AuthService.validatePhone(value ?? ''),
                  ),
                  const SizedBox(height: 12),
                  AuthTextField(
                    label: 'Password',
                    controller: _password,
                    hint: 'Minimal 6 karakter',
                    prefixIcon: Icons.lock_outline_rounded,
                    obscureText: _obscurePass,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.newPassword],
                    suffixIcon: IconButton(
                      tooltip: _obscurePass
                          ? 'Tampilkan password'
                          : 'Sembunyikan password',
                      onPressed: () =>
                          setState(() => _obscurePass = !_obscurePass),
                      icon: Icon(
                        _obscurePass
                            ? Icons.visibility_off_rounded
                            : Icons.visibility_rounded,
                        size: 19,
                        color: AppColors.gray,
                      ),
                    ),
                    validator: (value) =>
                        AuthService.validatePassword(value ?? ''),
                  ),
                  const SizedBox(height: 12),
                  AuthTextField(
                    label: 'Konfirmasi Password',
                    controller: _confirm,
                    hint: 'Ulangi password yang sama',
                    prefixIcon: Icons.lock_reset_rounded,
                    obscureText: _obscureConfirm,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _submit(),
                    suffixIcon: IconButton(
                      tooltip: _obscureConfirm
                          ? 'Tampilkan password'
                          : 'Sembunyikan password',
                      onPressed: () =>
                          setState(() => _obscureConfirm = !_obscureConfirm),
                      icon: Icon(
                        _obscureConfirm
                            ? Icons.visibility_off_rounded
                            : Icons.visibility_rounded,
                        size: 19,
                        color: AppColors.gray,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Konfirmasi password tidak boleh kosong.';
                      }
                      if (value != _password.text) {
                        return 'Konfirmasi password tidak sama.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 18),
                  AuthPrimaryButton(
                    label: 'Daftar & Masuk',
                    icon: Icons.person_add_alt_1_rounded,
                    loading: _loading,
                    onPressed: _submit,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      const Text(
                        'Sudah punya akun?',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                          color: AppColors.gray,
                        ),
                      ),
                      TextButton(
                        onPressed: _loading
                            ? null
                            : () => Navigator.of(context).maybePop(),
                        style: TextButton.styleFrom(
                          minimumSize: const Size(0, 34),
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text(
                          'Masuk',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            color: AppColors.navy,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          const AuthNote(
            icon: Icons.verified_user_outlined,
            text:
                'Nomor WhatsApp dipakai teknisi untuk konfirmasi jadwal. '
                'Data akun hanya tersimpan di perangkat ini.',
          ),
        ],
      ),
    );
  }
}
