import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:omahservis_customer/data/auth_service.dart';
import 'package:omahservis_customer/data/local_store.dart';
import 'package:omahservis_customer/main.dart';

/// Mengisi satu field form daftar/ubah profil berdasarkan urutannya.
Future<void> _enterField(
  WidgetTester tester,
  int index,
  String text,
) async {
  final finder = find.byType(TextFormField).at(index);
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.enterText(finder, text);
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('AuthService lokal', () {
    test('registrasi menyimpan hash password dan sesi, lalu bisa masuk', () async {
      final result = await AuthService.register(
        name: '  Seftian   Pratama ',
        username: 'seftian',
        email: 'Seftian@Contoh.ID',
        phone: '+62 812-3456-7890',
        password: 'rahasia123',
        confirmPassword: 'rahasia123',
      );

      expect(result.isSuccess, isTrue);
      final user = result.user!;
      expect(user.name, 'Seftian Pratama');
      expect(user.username, 'seftian');
      expect(user.email, 'seftian@contoh.id');
      expect(user.phone, '081234567890');
      expect(user.initials, 'SP');
      expect(user.passwordHash, hasLength(64));
      expect(user.passwordHash, isNot(contains('rahasia123')));
      expect(user.salt, isNotEmpty);

      // Data mentah di penyimpanan lokal tidak memuat password asli.
      final rows = await LocalStore.instance.readList('auth.users');
      expect(rows, hasLength(1));
      expect(rows.single['passwordHash'], user.passwordHash);
      expect(rows.single.toString(), isNot(contains('rahasia123')));

      // Sesi otomatis aktif setelah daftar.
      final restored = await AuthService.restoreSession();
      expect(restored?.id, user.id);

      // Keluar hanya mengakhiri sesi; akun tetap tersimpan.
      await AuthService.logout();
      expect(await AuthService.restoreSession(), isNull);

      final byEmail = await AuthService.login(
        identifier: 'SEFTIAN@CONTOH.ID',
        password: 'rahasia123',
      );
      expect(byEmail.isSuccess, isTrue);
      expect(byEmail.user!.id, user.id);

      await AuthService.logout();
      final byUsername = await AuthService.login(
        identifier: 'Seftian',
        password: 'rahasia123',
      );
      expect(byUsername.isSuccess, isTrue);
      expect(byUsername.user!.id, user.id);

      final wrongPassword = await AuthService.login(
        identifier: 'seftian',
        password: 'salahbanget',
      );
      expect(wrongPassword.isSuccess, isFalse);
      expect(wrongPassword.error, contains('Password salah'));
    });

    test('registrasi menolak data ganda dan input tidak valid', () async {
      final first = await AuthService.register(
        name: 'Seftian Pratama',
        username: 'seftian',
        email: 'seftian@contoh.id',
        phone: '081234567890',
        password: 'rahasia123',
        confirmPassword: 'rahasia123',
      );
      expect(first.isSuccess, isTrue);
      await AuthService.logout();

      final duplicateEmail = await AuthService.register(
        name: 'Nama Lain',
        username: 'namalain',
        email: 'SEFTIAN@contoh.id',
        phone: '081298765432',
        password: 'rahasia123',
        confirmPassword: 'rahasia123',
      );
      expect(duplicateEmail.isSuccess, isFalse);
      expect(duplicateEmail.error, contains('Email sudah terdaftar'));

      final duplicateUsername = await AuthService.register(
        name: 'Nama Lain',
        username: 'SEFTIAN',
        email: 'lain@contoh.id',
        phone: '081298765432',
        password: 'rahasia123',
        confirmPassword: 'rahasia123',
      );
      expect(duplicateUsername.isSuccess, isFalse);
      expect(duplicateUsername.error, contains('Username sudah dipakai'));

      final mismatch = await AuthService.register(
        name: 'Nama Lain',
        username: 'namalain',
        email: 'lain@contoh.id',
        phone: '081298765432',
        password: 'rahasia123',
        confirmPassword: 'berbeda123',
      );
      expect(mismatch.isSuccess, isFalse);
      expect(mismatch.error, contains('Konfirmasi password'));

      expect(AuthService.normalizePhone('+62 812-3456-7890'), '081234567890');
      expect(AuthService.normalizePhone('6281234567890'), '081234567890');
      expect(AuthService.normalizePhone('0812 3456 7890'), '081234567890');
      expect(AuthService.normalizePhone('12345'), isNull);
      expect(AuthService.validatePhone('12345'), isNotNull);
      expect(AuthService.validateEmail('bukan-email'), isNotNull);
      expect(AuthService.validateUsername('a b'), isNotNull);
      expect(AuthService.validateName('Al'), isNotNull);
      expect(AuthService.validatePassword('123'), isNotNull);
    });

    test('ubah profil menyimpan perubahan tanpa mengubah password', () async {
      final registered = await AuthService.register(
        name: 'Seftian Pratama',
        username: 'seftian',
        email: 'seftian@contoh.id',
        phone: '081234567890',
        password: 'rahasia123',
        confirmPassword: 'rahasia123',
      );
      final original = registered.user!;

      final updated = await AuthService.updateProfile(
        currentUser: original,
        name: 'Seftian Pratama Putra',
        username: 'seftianputra',
        email: 'putra@contoh.id',
        phone: '081299998888',
      );
      expect(updated.isSuccess, isTrue);
      expect(updated.user!.name, 'Seftian Pratama Putra');
      expect(updated.user!.username, 'seftianputra');
      expect(updated.user!.email, 'putra@contoh.id');
      expect(updated.user!.phone, '081299998888');
      expect(updated.user!.passwordHash, original.passwordHash);

      await AuthService.logout();
      final oldLogin = await AuthService.login(
        identifier: 'seftian',
        password: 'rahasia123',
      );
      expect(oldLogin.isSuccess, isFalse);

      final newLogin = await AuthService.login(
        identifier: 'putra@contoh.id',
        password: 'rahasia123',
      );
      expect(newLogin.isSuccess, isTrue);
      expect(newLogin.user!.name, 'Seftian Pratama Putra');
    });
  });

  testWidgets('Daftar akun baru, ubah profil, keluar, lalu masuk lagi', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const TecFixoraApp());
    await tester.pumpAndSettle();

    // Login -> halaman daftar.
    await tester.tap(find.text('Daftar sekarang'));
    await tester.pumpAndSettle();
    expect(find.text('Daftar Akun Baru'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(6));

    await _enterField(tester, 0, 'Seftian Pratama');
    await _enterField(tester, 1, 'seftian');
    await _enterField(tester, 2, 'seftian@contoh.id');
    await _enterField(tester, 3, '081234567890');
    await _enterField(tester, 4, 'rahasia123');
    await _enterField(tester, 5, 'rahasia123');

    final registerButton = find.text('Daftar & Masuk');
    await tester.ensureVisible(registerButton);
    await tester.pumpAndSettle();
    await tester.tap(registerButton);
    await tester.pumpAndSettle();

    // Langsung masuk ke beranda setelah daftar berhasil.
    expect(find.text('Pilihan Kategori Servis'), findsOneWidget);
    expect(find.text('Masuk ke Akun'), findsNothing);

    // Tab Profil menampilkan data akun yang baru dibuat.
    await tester.tap(find.text('Profil').last);
    await tester.pumpAndSettle();
    expect(find.text('Seftian Pratama'), findsOneWidget);
    expect(find.text('@seftian'), findsOneWidget);
    expect(find.text('seftian@contoh.id'), findsOneWidget);
    expect(find.text('081234567890'), findsOneWidget);
    expect(find.text('TecFixora'), findsOneWidget);

    // Ubah profil.
    await tester.tap(find.text('Ubah Profil'));
    await tester.pumpAndSettle();
    expect(find.text('Ubah Profil'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(4));

    await _enterField(tester, 0, 'Seftian Pratama Putra');
    await _enterField(tester, 1, 'seftianputra');
    await _enterField(tester, 2, 'putra@contoh.id');
    await _enterField(tester, 3, '081299998888');

    final saveButton = find.text('Simpan Perubahan');
    await tester.ensureVisible(saveButton);
    await tester.pumpAndSettle();
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    expect(find.text('Seftian Pratama Putra'), findsOneWidget);
    expect(find.text('@seftianputra'), findsOneWidget);
    expect(find.text('putra@contoh.id'), findsOneWidget);
    expect(find.text('081299998888'), findsOneWidget);

    // Keluar dari akun -> kembali ke Login, bukan ke beranda.
    final logout = find.text('Keluar dari Akun');
    await tester.scrollUntilVisible(
      logout,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(logout);
    await tester.pumpAndSettle();
    expect(find.text('Keluar dari akun?'), findsOneWidget);
    await tester.tap(find.text('Ya, keluar'));
    await tester.pumpAndSettle();
    expect(find.text('Masuk ke Akun'), findsOneWidget);

    // Akun tetap tersimpan: bisa masuk lagi dengan email baru.
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'putra@contoh.id',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'rahasia123');
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();
    expect(find.text('Pilihan Kategori Servis'), findsOneWidget);
  });

  testWidgets('Login memakai username dan menolak password salah', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.runAsync(() async {
      final registered = await AuthService.register(
        name: 'Seftian Pratama',
        username: 'seftian',
        email: 'seftian@contoh.id',
        phone: '081234567890',
        password: 'rahasia123',
        confirmPassword: 'rahasia123',
      );
      expect(registered.isSuccess, isTrue);
      await AuthService.logout();
    });

    await tester.pumpWidget(const TecFixoraApp());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'seftian');
    await tester.enterText(find.byType(TextFormField).at(1), 'salahbanget');
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();
    expect(find.text('Password salah. Coba lagi.'), findsOneWidget);
    expect(find.text('Masuk ke Akun'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(1), 'rahasia123');
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();
    expect(find.text('Pilihan Kategori Servis'), findsOneWidget);
  });
}
