import 'package:flutter/foundation.dart';

import '../data/auth_service.dart';
import '../data/mock_data.dart';
import '../models/models.dart';

/// Tahap pesanan pada prototipe.
enum OrderPhase {
  /// Belum ada pesanan.
  idle,

  /// Sudah konfirmasi jadwal, menunggu pembayaran DP.
  awaitingPayment,

  /// DP sudah dibayar, teknisi dalam perjalanan / servis.
  inProgress,

  /// Servis selesai & ulasan dikirim.
  done,
}

/// State global prototipe.
///
/// Semua langkah pemesanan dan sesi pengguna disimpan di satu tempat supaya
/// layar-layar bisa saling terhubung tanpa backend.
class AppState extends ChangeNotifier {
  int tabIndex = 0;

  /// Akun yang sedang login (null = belum login).
  AppUser? currentUser;

  bool get isLoggedIn => currentUser != null;

  String address = 'Jl. Pahlawan No. 42, Magelang Tengah';

  ServiceCategory? category;
  Technician? technician;
  DateTime? scheduleDate;
  String? scheduleSlot;
  String note = '';

  /// Jumlah unit yang diservis (mis. 1 unit AC split).
  int unitCount = 1;

  /// Gejala tambahan yang dipilih pelanggan.
  final Set<String> issues = {};

  /// Jenis jadwal: "now" (secepatnya) atau "later" (pilih waktu).
  String scheduleMode = 'now';

  OrderPhase phase = OrderPhase.idle;
  int trackingStep = 0;
  int? rating;
  String? review;

  /// Metode pembayaran DP terakhir yang dipakai ("qris", "va", "ewallet").
  String paymentMethod = 'qris';

  /// Tag apresiasi & status anonim pada ulasan terakhir.
  List<String> reviewTags = const [];
  bool reviewAnonymous = false;

  // ---------------------------------------------------------------------
  // Autentikasi lokal
  // ---------------------------------------------------------------------

  /// Memulihkan sesi login yang tersimpan di perangkat.
  Future<void> restoreSession() async {
    currentUser = await AuthService.restoreSession();
    notifyListeners();
  }

  /// Mendaftarkan akun baru lalu langsung masuk. Mengembalikan pesan error
  /// atau `null` bila berhasil.
  Future<String?> register({
    required String name,
    required String username,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,
  }) async {
    final result = await AuthService.register(
      name: name,
      username: username,
      email: email,
      phone: phone,
      password: password,
      confirmPassword: confirmPassword,
    );
    if (!result.isSuccess) return result.error;
    currentUser = result.user;
    notifyListeners();
    return null;
  }

  /// Masuk dengan email atau username + password.
  Future<String?> login({
    required String identifier,
    required String password,
  }) async {
    final result = await AuthService.login(
      identifier: identifier,
      password: password,
    );
    if (!result.isSuccess) return result.error;
    currentUser = result.user;
    notifyListeners();
    return null;
  }

  /// Mengakhiri sesi login (akun tetap tersimpan di perangkat).
  Future<void> logout() async {
    await AuthService.logout();
    currentUser = null;
    _resetBookingData();
    notifyListeners();
  }

  /// Memperbarui data profil akun yang sedang login.
  Future<String?> updateProfile({
    required String name,
    required String username,
    required String email,
    required String phone,
  }) async {
    final user = currentUser;
    if (user == null) {
      return 'Sesi login sudah berakhir. Silakan masuk ulang.';
    }
    final result = await AuthService.updateProfile(
      currentUser: user,
      name: name,
      username: username,
      email: email,
      phone: phone,
    );
    if (!result.isSuccess) return result.error;
    currentUser = result.user;
    notifyListeners();
    return null;
  }

  // ---------------------------------------------------------------------
  // Pesanan
  // ---------------------------------------------------------------------

  bool get hasBooking =>
      category != null &&
      technician != null &&
      scheduleDate != null &&
      scheduleSlot != null;

  /// Biaya jasa (harga kategori x jumlah unit).
  int get serviceFee => (category?.basePrice ?? 0) * unitCount;

  /// Biaya cek & transport teknisi.
  int get transportFee => 10000;

  /// Biaya layanan aplikasi.
  int get platformFee => 1500;

  /// Estimasi total yang dibayar pelanggan.
  int get estimateTotal => serviceFee + transportFee + platformFee;

  /// Batas bawah estimasi (untuk tampilan rentang harga).
  int get estimateLow => serviceFee + transportFee;

  /// Batas atas estimasi (jasa bisa bertambah bila ada kerusakan).
  int get estimateHigh => serviceFee * 2 + transportFee * 2;

  /// DP 30% dari biaya jasa + biaya platform, sesuai design Stitch.
  int get dpAmount => (serviceFee * 0.3).round() + platformFee;

  int get remainingAmount => estimateTotal - dpAmount;

  /// Nomor reservasi contoh, mengikuti tanggal hari ini.
  String get orderCode {
    final now = DateTime.now();
    final month = now.month.toString().padLeft(2, '0');
    final day = now.day.toString().padLeft(2, '0');
    return 'TFX-${now.year}$month$day-001';
  }

  String get paymentMethodLabel => switch (paymentMethod) {
    'va' => 'Virtual Account',
    'ewallet' => 'E-Wallet',
    _ => 'QRIS Instan',
  };

  static const List<String> _longDays = [
    'Senin',
    'Selasa',
    'Rabu',
    'Kamis',
    'Jumat',
    'Sabtu',
    'Minggu',
  ];

  static const List<String> _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];

  String get scheduleLabel {
    if (scheduleMode == 'now') return 'Hari ini - secepatnya (±10-20 menit)';
    final date = scheduleDate;
    final slot = scheduleSlot;
    if (date == null || slot == null) return 'Belum dipilih';
    return '${_longDays[date.weekday - 1]}, ${date.day} '
        '${_months[date.month - 1]} - $slot';
  }

  String get complaintLabel {
    if (note.trim().isNotEmpty) return note.trim();
    final detail = MockData.detailFor(category);
    return detail.extras.isNotEmpty ? detail.extras.first : 'Belum diisi';
  }

  void setTab(int index) {
    if (tabIndex == index) return;
    tabIndex = index;
    notifyListeners();
  }

  void setAddress(String value) {
    address = value;
    notifyListeners();
  }

  /// Memilih kategori layanan.
  ///
  /// [keepTechnician] dipakai saat teknisi sudah dipilih dari pencarian:
  /// teknisi tetap dipertahankan selama kategori barunya masih dikuasai.
  void selectCategory(ServiceCategory value, {bool keepTechnician = false}) {
    final categoryChanged = category?.id != value.id;
    final canKeepTechnician =
        keepTechnician &&
        technician != null &&
        technician!.categoryIds.contains(value.id);

    var changed = false;
    if (categoryChanged) {
      category = value;
      issues.clear();
      changed = true;
    }
    if (technician != null && !canKeepTechnician) {
      technician = null;
      changed = true;
    }
    if (changed) notifyListeners();
  }

  void selectTechnician(Technician value) {
    technician = value;
    notifyListeners();
  }

  /// Menyiapkan pemesanan dengan teknisi yang dipilih dari hasil pencarian.
  ///
  /// Kategori otomatis mengikuti keahlian utama teknisi, tetapi teknisi tetap
  /// terpilih saat pelanggan mengganti layanan ke kategori lain yang dikuasai.
  void startBookingWithTechnician(Technician value) {
    final selectedCategory = MockData.primaryCategoryFor(value);
    final categoryChanged = category?.id != selectedCategory.id;
    technician = value;
    if (categoryChanged) {
      category = selectedCategory;
      issues.clear();
    }
    notifyListeners();
  }

  void setUnitCount(int value) {
    final next = value.clamp(1, 5);
    if (next == unitCount) return;
    unitCount = next;
    notifyListeners();
  }

  void toggleIssue(String value) {
    if (!issues.remove(value)) issues.add(value);
    notifyListeners();
  }

  void setScheduleMode(String value) {
    if (scheduleMode == value) return;
    scheduleMode = value;
    notifyListeners();
  }

  void setSchedule(DateTime date, String slot) {
    scheduleDate = date;
    scheduleSlot = slot;
    notifyListeners();
  }

  void setNote(String value) {
    note = value;
  }

  void acceptOffer() {
    phase = OrderPhase.awaitingPayment;
    notifyListeners();
  }

  void payDp({String? method}) {
    if (method != null) paymentMethod = method;
    if (trackingStep < 1) trackingStep = 1;
    phase = OrderPhase.inProgress;
    notifyListeners();
  }

  void setTrackingStep(int step) {
    if (trackingStep == step) return;
    trackingStep = step;
    notifyListeners();
  }

  void submitReview(
    int stars,
    String text, {
    List<String> tags = const [],
    bool anonymous = false,
  }) {
    rating = stars;
    review = text;
    reviewTags = List.unmodifiable(tags);
    reviewAnonymous = anonymous;
    phase = OrderPhase.done;
    notifyListeners();
  }

  void _resetBookingData() {
    address = 'Jl. Pahlawan No. 42, Magelang Tengah';
    category = null;
    technician = null;
    scheduleDate = null;
    scheduleSlot = null;
    note = '';
    unitCount = 1;
    issues.clear();
    scheduleMode = 'now';
    phase = OrderPhase.idle;
    trackingStep = 0;
    rating = null;
    review = null;
    paymentMethod = 'qris';
    reviewTags = const [];
    reviewAnonymous = false;
    tabIndex = 0;
  }

  /// Dipakai tombol "Mulai ulang demo" di tab Profil.
  /// Tidak menghapus akun atau mengakhiri sesi login.
  void resetDemo() {
    _resetBookingData();
    notifyListeners();
  }
}
