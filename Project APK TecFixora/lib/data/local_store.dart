import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Penyimpanan lokal sederhana untuk data prototipe (chat, klaim garansi,
/// pesanan aktif).
///
/// Semua kunci otomatis diberi awalan [prefix] supaya data aplikasi lain di
/// perangkat yang sama tidak ikut terhapus saat [clearAll] dipanggil.
///
/// Pemakaian:
/// ```dart
/// await LocalStore.instance.writeMap('chat.budi', {'unread': 0});
/// final data = await LocalStore.instance.readMap('chat.budi');
/// ```
///
/// Catatan: JANGAN menyimpan nomor pembayaran, token, atau data sensitif apa
/// pun di sini. Penyimpanan ini hanya untuk data contoh prototipe.
class LocalStore {
  LocalStore._();

  static final LocalStore instance = LocalStore._();

  /// Awalan semua kunci. Naikkan versinya (v1 -> v2) bila struktur data
  /// berubah dan data lama tidak kompatibel lagi.
  static const String prefix = 'omahservis.v1.';

  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  String _key(String key) => '$prefix$key';

  /// Membaca satu objek JSON. Mengembalikan null bila belum ada atau rusak.
  Future<Map<String, dynamic>?> readMap(String key) async {
    final raw = (await _prefs).getString(_key(key));
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      return decoded is Map<String, dynamic> ? decoded : null;
    } on FormatException {
      return null;
    }
  }

  /// Menyimpan satu objek JSON.
  Future<void> writeMap(String key, Map<String, dynamic> value) async {
    final prefs = await _prefs;
    await prefs.setString(_key(key), jsonEncode(value));
  }

  /// Membaca daftar objek JSON. Mengembalikan list kosong bila belum ada.
  Future<List<Map<String, dynamic>>> readList(String key) async {
    final raw = (await _prefs).getString(_key(key));
    if (raw == null || raw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      return decoded
          .whereType<Map<dynamic, dynamic>>()
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
    } on FormatException {
      return const [];
    }
  }

  /// Menyimpan daftar objek JSON.
  Future<void> writeList(String key, List<Map<String, dynamic>> value) async {
    final prefs = await _prefs;
    await prefs.setString(_key(key), jsonEncode(value));
  }

  /// Membaca teks biasa (mis. id terakhir yang dipilih).
  Future<String?> readString(String key) async {
    return (await _prefs).getString(_key(key));
  }

  Future<void> writeString(String key, String value) async {
    final prefs = await _prefs;
    await prefs.setString(_key(key), value);
  }

  /// Menghapus satu data aplikasi.
  Future<void> remove(String key) async {
    final prefs = await _prefs;
    await prefs.remove(_key(key));
  }

  /// Menghapus semua data OmahServis (dipakai tombol "Mulai ulang demo").
  Future<void> clearAll() async {
    final prefs = await _prefs;
    final keys = prefs.getKeys().where((key) => key.startsWith(prefix));
    for (final key in keys) {
      await prefs.remove(key);
    }
  }
}
