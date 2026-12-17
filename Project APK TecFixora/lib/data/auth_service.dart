import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

import '../models/models.dart';
import 'local_store.dart';

/// Hasil operasi autentikasi lokal.
class AuthResult {
  const AuthResult._(this.user, this.error);

  const AuthResult.success(AppUser user) : this._(user, null);
  const AuthResult.failure(String error) : this._(null, error);

  final AppUser? user;
  final String? error;

  bool get isSuccess => user != null;
}

/// Autentikasi lokal tanpa database.
///
/// Akun disimpan di [LocalStore] (SharedPreferences) dalam bentuk JSON.
/// Password tidak pernah disimpan sebagai teks biasa: yang disimpan hanya
/// hash SHA-256 berulang dengan salt acak per akun.
abstract final class AuthService {
  static const String _usersKey = 'auth.users';
  static const String _sessionKey = 'auth.sessionUserId';
  static const int _hashIterations = 512;

  static final Random _random = Random.secure();

  static final RegExp _emailPattern = RegExp(
    r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
  );
  static final RegExp _usernamePattern = RegExp(r'^[a-zA-Z0-9._]{4,20}$');
  static final RegExp _namePattern = RegExp(r'^[a-zA-ZÀ-ÿ.\s]{3,60}$');

  // ---------------------------------------------------------------------
  // Validasi
  // ---------------------------------------------------------------------

  static String? validateName(String value) {
    final name = value.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (name.isEmpty) return 'Nama lengkap tidak boleh kosong.';
    if (name.length < 3) return 'Nama lengkap minimal 3 karakter.';
    if (!_namePattern.hasMatch(name)) {
      return 'Nama hanya boleh berisi huruf, spasi, dan titik.';
    }
    return null;
  }

  static String? validateUsername(String value) {
    final username = value.trim();
    if (username.isEmpty) return 'Username tidak boleh kosong.';
    if (username.length < 4) return 'Username minimal 4 karakter.';
    if (username.length > 20) return 'Username maksimal 20 karakter.';
    if (!_usernamePattern.hasMatch(username)) {
      return 'Username hanya boleh huruf, angka, titik, dan garis bawah '
          '(tanpa spasi).';
    }
    return null;
  }

  static String? validateEmail(String value) {
    final email = value.trim();
    if (email.isEmpty) return 'Email tidak boleh kosong.';
    if (!_emailPattern.hasMatch(email)) return 'Format email tidak valid.';
    return null;
  }

  /// Mengubah nomor WhatsApp menjadi format standar `08...`.
  ///
  /// Mengembalikan `null` bila nomor tidak valid.
  static String? normalizePhone(String value) {
    var digits = value.replaceAll(RegExp(r'[^0-9+]'), '');
    if (digits.startsWith('+')) {
      digits = digits.substring(1);
      if (!digits.startsWith('62')) return null;
      digits = '0${digits.substring(2)}';
    } else if (digits.startsWith('62')) {
      digits = '0${digits.substring(2)}';
    }
    if (!RegExp(r'^08[0-9]{8,12}$').hasMatch(digits)) return null;
    return digits;
  }

  static String? validatePhone(String value) {
    final raw = value.trim();
    if (raw.isEmpty) return 'Nomor WhatsApp tidak boleh kosong.';
    if (normalizePhone(raw) == null) {
      return 'Nomor WhatsApp tidak valid. Contoh: 081234567890.';
    }
    return null;
  }

  static String? validatePassword(String value) {
    if (value.isEmpty) return 'Password tidak boleh kosong.';
    if (value.length < 6) return 'Password minimal 6 karakter.';
    return null;
  }

  // ---------------------------------------------------------------------
  // Hashing
  // ---------------------------------------------------------------------

  static String _generateSalt() {
    final bytes = List<int>.generate(16, (_) => _random.nextInt(256));
    return base64UrlEncode(bytes);
  }

  static String _generateId() {
    final suffix = _random.nextInt(0x7fffffff).toRadixString(16);
    return 'u-${DateTime.now().microsecondsSinceEpoch}-$suffix';
  }

  static String _hashPassword(String password, String salt) {
    var digest = sha256.convert(utf8.encode('$salt:$password'));
    final saltBytes = utf8.encode(salt);
    for (var i = 1; i < _hashIterations; i++) {
      digest = sha256.convert([...digest.bytes, ...saltBytes]);
    }
    return digest.toString();
  }

  // ---------------------------------------------------------------------
  // Penyimpanan
  // ---------------------------------------------------------------------

  static Future<List<AppUser>> _loadUsers() async {
    final rows = await LocalStore.instance.readList(_usersKey);
    return rows.map(AppUser.fromJson).where((user) => user.id.isNotEmpty).toList();
  }

  static Future<void> _saveUsers(List<AppUser> users) async {
    await LocalStore.instance.writeList(
      _usersKey,
      users.map((user) => user.toJson()).toList(),
    );
  }

  static Future<void> _saveSession(String userId) =>
      LocalStore.instance.writeString(_sessionKey, userId);

  // ---------------------------------------------------------------------
  // Operasi akun
  // ---------------------------------------------------------------------

  static Future<AuthResult> register({
    required String name,
    required String username,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,
  }) async {
    final nameError = validateName(name);
    if (nameError != null) return AuthResult.failure(nameError);
    final usernameError = validateUsername(username);
    if (usernameError != null) return AuthResult.failure(usernameError);
    final emailError = validateEmail(email);
    if (emailError != null) return AuthResult.failure(emailError);
    final phoneError = validatePhone(phone);
    if (phoneError != null) return AuthResult.failure(phoneError);
    final passwordError = validatePassword(password);
    if (passwordError != null) return AuthResult.failure(passwordError);
    if (password != confirmPassword) {
      return const AuthResult.failure(
        'Konfirmasi password tidak sama dengan password.',
      );
    }

    final users = await _loadUsers();
    final cleanName = name.trim().replaceAll(RegExp(r'\s+'), ' ');
    final cleanUsername = username.trim();
    final cleanEmail = email.trim().toLowerCase();

    final emailTaken = users.any(
      (user) => user.email.toLowerCase() == cleanEmail,
    );
    if (emailTaken) {
      return const AuthResult.failure('Email sudah terdaftar. Silakan masuk.');
    }
    final usernameTaken = users.any(
      (user) => user.username.toLowerCase() == cleanUsername.toLowerCase(),
    );
    if (usernameTaken) {
      return const AuthResult.failure('Username sudah dipakai. Pilih yang lain.');
    }

    final salt = _generateSalt();
    final user = AppUser(
      id: _generateId(),
      name: cleanName,
      username: cleanUsername,
      email: cleanEmail,
      phone: normalizePhone(phone)!,
      passwordHash: _hashPassword(password, salt),
      salt: salt,
      createdAt: DateTime.now().toIso8601String(),
    );

    users.add(user);
    await _saveUsers(users);
    await _saveSession(user.id);
    return AuthResult.success(user);
  }

  static Future<AuthResult> login({
    required String identifier,
    required String password,
  }) async {
    final id = identifier.trim();
    if (id.isEmpty) {
      return const AuthResult.failure(
        'Email atau username tidak boleh kosong.',
      );
    }
    if (password.isEmpty) {
      return const AuthResult.failure('Password tidak boleh kosong.');
    }

    final users = await _loadUsers();
    final lower = id.toLowerCase();
    AppUser? match;
    for (final user in users) {
      if (user.email.toLowerCase() == lower ||
          user.username.toLowerCase() == lower) {
        match = user;
        break;
      }
    }
    if (match == null) {
      return const AuthResult.failure(
        'Email atau username belum terdaftar. Silakan daftar dulu.',
      );
    }

    final candidate = _hashPassword(password, match.salt);
    if (candidate != match.passwordHash) {
      return const AuthResult.failure('Password salah. Coba lagi.');
    }

    await _saveSession(match.id);
    return AuthResult.success(match);
  }

  /// Mengembalikan akun yang sesinya masih aktif, atau `null`.
  static Future<AppUser?> restoreSession() async {
    final userId = await LocalStore.instance.readString(_sessionKey);
    if (userId == null || userId.isEmpty) return null;
    final users = await _loadUsers();
    for (final user in users) {
      if (user.id == userId) return user;
    }
    // Sesi menunjuk akun yang sudah tidak ada: bersihkan.
    await LocalStore.instance.remove(_sessionKey);
    return null;
  }

  static Future<void> logout() => LocalStore.instance.remove(_sessionKey);

  static Future<AuthResult> updateProfile({
    required AppUser currentUser,
    required String name,
    required String username,
    required String email,
    required String phone,
  }) async {
    final nameError = validateName(name);
    if (nameError != null) return AuthResult.failure(nameError);
    final usernameError = validateUsername(username);
    if (usernameError != null) return AuthResult.failure(usernameError);
    final emailError = validateEmail(email);
    if (emailError != null) return AuthResult.failure(emailError);
    final phoneError = validatePhone(phone);
    if (phoneError != null) return AuthResult.failure(phoneError);

    final cleanName = name.trim().replaceAll(RegExp(r'\s+'), ' ');
    final cleanUsername = username.trim();
    final cleanEmail = email.trim().toLowerCase();
    final cleanPhone = normalizePhone(phone)!;

    final users = await _loadUsers();
    final index = users.indexWhere((user) => user.id == currentUser.id);
    if (index < 0) {
      return const AuthResult.failure(
        'Akun tidak ditemukan di perangkat ini. Silakan masuk ulang.',
      );
    }
    final emailTaken = users.any(
      (user) =>
          user.id != currentUser.id &&
          user.email.toLowerCase() == cleanEmail,
    );
    if (emailTaken) {
      return const AuthResult.failure('Email sudah dipakai akun lain.');
    }
    final usernameTaken = users.any(
      (user) =>
          user.id != currentUser.id &&
          user.username.toLowerCase() == cleanUsername.toLowerCase(),
    );
    if (usernameTaken) {
      return const AuthResult.failure('Username sudah dipakai akun lain.');
    }

    final updated = users[index].copyWith(
      name: cleanName,
      username: cleanUsername,
      email: cleanEmail,
      phone: cleanPhone,
    );
    users[index] = updated;
    await _saveUsers(users);
    return AuthResult.success(updated);
  }
}
