import 'package:flutter/foundation.dart';

import '../data/local_store.dart';
import '../data/mock_data.dart';

class ProfileStore extends ChangeNotifier {
  ProfileStore._();

  static final ProfileStore instance = ProfileStore._();

  static const String _storageKey = 'user.profile';

  String _name = MockData.customerName;
  String _phone = MockData.customerPhone;
  String _email = 'seftian.p@gmail.com';

  bool _loaded = false;
  Future<void>? _loading;

  String get name => _name;
  String get phone => _phone;
  String get email => _email;

  Future<void> load() async {
    if (_loaded) return;

    _loading ??= _loadProfile();
    await _loading;
  }

  Future<void> _loadProfile() async {
    final data = await LocalStore.instance.readMap(_storageKey);

    if (data != null) {
      _name = data['name'] as String? ?? _name;
      _phone = data['phone'] as String? ?? _phone;
      _email = data['email'] as String? ?? _email;
    }

    _loaded = true;
    _loading = null;
    notifyListeners();
  }

  Future<void> save({
    required String name,
    required String phone,
    required String email,
  }) async {
    await load();

    final newName = name.trim();
    final newPhone = phone.trim();
    final newEmail = email.trim();

    await LocalStore.instance.writeMap(_storageKey, {
      'name': newName,
      'phone': newPhone,
      'email': newEmail,
    });

    _name = newName;
    _phone = newPhone;
    _email = newEmail;

    notifyListeners();
  }
}
