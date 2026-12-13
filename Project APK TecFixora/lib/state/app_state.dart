import 'package:flutter/foundation.dart';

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
/// Semua langkah pemesanan disimpan di satu tempat supaya layar-layar bisa
/// saling terhubung tanpa backend.
class AppState extends ChangeNotifier {
  int tabIndex = 0;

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
    return 'SRV-${now.year}$month$day-001';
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
    if (scheduleMode == 'now') return 'Hari ini • secepatnya (±10–20 menit)';
    final date = scheduleDate;
    final slot = scheduleSlot;
    if (date == null || slot == null) return 'Belum dipilih';
    return '${_longDays[date.weekday - 1]}, ${date.day} '
        '${_months[date.month - 1]} • $slot';
  }

  String get complaintLabel =>
      note.trim().isEmpty ? 'AC kurang dingin & berbunyi' : note.trim();

  void setTab(int index) {
    if (tabIndex == index) return;
    tabIndex = index;
    notifyListeners();
  }

  void setAddress(String value) {
    address = value;
    notifyListeners();
  }

  void selectCategory(ServiceCategory value) {
    if (category?.id == value.id) return;
    category = value;
    technician = null; // teknisi direset karena kategorinya berubah
    notifyListeners();
  }

  void selectTechnician(Technician value) {
    technician = value;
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

  /// Dipakai tombol "Mulai ulang demo" di tab Profil.
  void resetDemo() {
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
    notifyListeners();
  }
}
