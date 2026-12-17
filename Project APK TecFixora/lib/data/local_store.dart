import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Penyimpanan lokal untuk data prototipe OmahServis.
///
/// Digunakan untuk menyimpan:
/// - Percakapan chat.
/// - Klaim garansi.
/// - Pesanan aktif.
/// - Data pendukung prototipe lainnya.
///
/// Semua kunci otomatis menggunakan prefix aplikasi agar tidak
/// mengganggu data aplikasi lain pada perangkat yang sama.
///
/// Contoh penggunaan:
/// await LocalStore.instance.writeList('chat.budi', [
///   {'text': 'Halo', 'time': '09.15', 'me': false},
/// ]);
///
/// final messages = await LocalStore.instance.readList('chat.budi');
///
/// Catatan:
/// Jangan menyimpan nomor pembayaran, token, kata sandi,
/// atau data sensitif lainnya.
class LocalStore {
  LocalStore._();

  /// Singleton agar seluruh halaman menggunakan penyimpanan yang sama.
  static final LocalStore instance = LocalStore._();

  /// Prefix khusus penyimpanan OmahServis.
  static const String prefix = 'omahservis.v1.';

  /// Mengambil instance SharedPreferences.
  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  /// Menambahkan prefix pada setiap kunci penyimpanan.
  String _key(String key) => '$prefix$key';

  /// Membaca satu objek JSON.
  ///
  /// Mengembalikan null jika data belum tersedia atau formatnya rusak.
  Future<Map<String, dynamic>?> readMap(String key) async {
    final raw = (await _prefs).getString(_key(key));

    if (raw == null || raw.isEmpty) {
      return null;
    }

    try {
      final decoded = jsonDecode(raw);

      if (decoded is Map) {
        return Map<String, dynamic>.from(decoded);
      }

      return null;
    } on FormatException {
      return null;
    } on TypeError {
      return null;
    }
  }

  /// Menyimpan satu objek JSON.
  Future<void> writeMap(String key, Map<String, dynamic> value) async {
    final prefs = await _prefs;

    await prefs.setString(_key(key), jsonEncode(value));
  }

  /// Membaca daftar objek JSON.
  ///
  /// Mengembalikan list kosong jika data belum tersedia
  /// atau format penyimpanan tidak sesuai.
  Future<List<Map<String, dynamic>>> readList(String key) async {
    final raw = (await _prefs).getString(_key(key));

    if (raw == null || raw.isEmpty) {
      return const [];
    }

    try {
      final decoded = jsonDecode(raw);

      if (decoded is! List) {
        return const [];
      }

      return decoded
          .whereType<Map>()
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
    } on FormatException {
      return const [];
    } on TypeError {
      return const [];
    }
  }

  /// Menyimpan daftar objek JSON.
  ///
  /// Digunakan oleh ChatStore untuk menyimpan pesan percakapan.
  Future<void> writeList(String key, List<Map<String, dynamic>> value) async {
    final prefs = await _prefs;

    await prefs.setString(_key(key), jsonEncode(value));
  }

  /// Membaca teks biasa.
  Future<String?> readString(String key) async {
    return (await _prefs).getString(_key(key));
  }

  /// Menyimpan teks biasa.
  Future<void> writeString(String key, String value) async {
    final prefs = await _prefs;

    await prefs.setString(_key(key), value);
  }

  /// Menghapus satu data berdasarkan kunci.
  Future<void> remove(String key) async {
    final prefs = await _prefs;

    await prefs.remove(_key(key));
  }

  /// Menghapus seluruh data milik OmahServis.
  ///
  /// Tidak menghapus data milik aplikasi lain.
  Future<void> clearAll() async {
    final prefs = await _prefs;

    final keys = prefs
        .getKeys()
        .where((key) => key.startsWith(prefix))
        .toList();

    for (final key in keys) {
      await prefs.remove(key);
    }
  }
}
