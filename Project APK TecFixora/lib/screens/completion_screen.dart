import 'package:flutter/material.dart';

import '../app_scope.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';
import '../widgets/app_card.dart';
import '../widgets/bottom_cta.dart';
import '../widgets/flow_ui.dart';
import '../widgets/technician_avatar.dart';
import 'payment_screen.dart';

/// Layar 07 — Pelunasan & Ulasan Servis.
class CompletionScreen extends StatefulWidget {
  const CompletionScreen({super.key});

  @override
  State<CompletionScreen> createState() => _CompletionScreenState();
}

class _CompletionScreenState extends State<CompletionScreen> {
  int _stars = 0;
  String _method = 'QRIS Instant';
  final Set<String> _tags = {'Tepat Waktu', 'Kerja Rapi & Bersih'};
  final TextEditingController _review = TextEditingController();
  bool _anonymous = false;

  static const _tagOptions = <String>[
    'Tepat Waktu',
    'Kerja Rapi & Bersih',
    'Sopan & Ramah',
    'AC Langsung Dingin',
    'Penjelasan Jelas',
  ];

  static const _labels = <String>[
    'Sangat Buruk',
    'Buruk',
    'Cukup',
    'Puas',
    'Sempurna! Sangat Puas',
  ];

  @override
  void dispose() {
    _review.dispose();
    super.dispose();
  }

  void _finish(AppState state) {
    state.submitReview(
      _stars,
      _review.text.trim(),
      tags: _tags.toList(),
      anonymous: _anonymous,
    );
    state.setTab(1);
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  void _showNeedRating() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Pilih rating bintang dulu sebelum mengirim ulasan.'),
        ),
      );
  }

  Future<void> _onSubmit(AppState state) async {
    if (_stars == 0) {
      _showNeedRating();
      return;
    }

    if (_method == 'Tunai ke Teknisi') {
      _finish(state);
      return;
    }

    final methodId = _method == 'Virtual Account' ? 'va' : 'qris';
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => PaymentSheet(
        amount: state.remainingAmount,
        label: 'Pelunasan ${state.category?.label ?? 'servis'} OmahServis',
        method: methodId,
        onPaid: () {
          Navigator.of(sheetContext).pop();
          _finish(state);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final technician = state.technician ?? MockData.technicians.first;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const FlowHeader(title: 'Pelunasan & Ulasan Servis'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 2, 16, 18),
                children: [
                  _DoneCard(state: state),
                  const SizedBox(height: 10),
                  _TechnicianDoneRow(technician: technician),
                  const SizedBox(height: 10),
                  _SettlementCard(state: state),
                  const SizedBox(height: 10),
                  _MethodCard(
                    selected: _method,
                    onSelect: (value) => setState(() => _method = value),
                  ),
                  const SizedBox(height: 10),
                  const _WarrantyCard(),
                  const SizedBox(height: 10),
                  _ReviewCard(
                    stars: _stars,
                    label: _stars == 0 ? null : _labels[_stars - 1],
                    tags: _tags,
                    options: _tagOptions,
                    review: _review,
                    anonymous: _anonymous,
                    onStar: (value) => setState(() => _stars = value),
                    onTag: (tag) => setState(() {
                      if (!_tags.remove(tag)) _tags.add(tag);
                    }),
                    onAnonymous: (value) => setState(() => _anonymous = value),
                  ),
                  const SizedBox(height: 10),
                  const _ProtectedNote(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomActionBar(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Total Pelunasan',
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w500,
                          color: AppColors.gray,
                        ),
                      ),
                      Text(
                        rupiah(state.remainingAmount),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: AppColors.navyDark,
                          letterSpacing: -0.4,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  width: 170,
                  child: Text(
                    'Kwitansi digital & kartu garansi langsung terbit di aplikasi',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 8,
                      height: 1.35,
                      fontWeight: FontWeight.w500,
                      color: AppColors.grayLight,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            BottomCta(
              label: 'Bayar & Kirim Ulasan',
              icon: Icons.arrow_forward_rounded,
              onPressed: () => _onSubmit(state),
            ),
          ],
        ),
      ),
    );
  }
}

class _DoneCard extends StatelessWidget {
  const _DoneCard({required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final detail = MockData.detailFor(state.category);
    final isAc = state.category?.id == 'ac';
    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: const BoxDecoration(
                  color: Color(0xFF1E9E52),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  size: 18,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Pekerjaan Selesai',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyDark,
                  ),
                ),
              ),
              const StatusPill(label: 'Lolos Uji'),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            'ID Order: #${state.orderCode}',
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w500,
              color: AppColors.gray,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            'Teknisi telah menyelesaikan ${detail.serviceLabel.toLowerCase()} '
            'untuk ${detail.unitLabel.toLowerCase()} Anda. Silakan periksa '
            'hasilnya sebelum pelunasan.',
            style: const TextStyle(
              fontSize: 10,
              height: 1.5,
              fontWeight: FontWeight.w500,
              color: AppColors.gray,
            ),
          ),
          const SizedBox(height: 10),
          if (isAc) ...[
            const _CheckRow(
              label: 'Kebocoran Air & Talang',
              value: 'Aman (Normal)',
            ),
            const _CheckRow(
              label: 'Suhu Hembusan Udara',
              value: '18°C (Sejuk Dingin)',
            ),
            const _CheckRow(
              label: 'Tekanan Freon R32',
              value: '140 PSI (Optimal)',
            ),
          ] else ...[
            _CheckRow(label: 'Uji Fungsi ${detail.unitLabel}', value: 'Normal'),
            const _CheckRow(label: 'Kebersihan Area Kerja', value: 'Rapi'),
            const _CheckRow(label: 'Kelengkapan Unit', value: 'Lengkap'),
          ],
        ],
      ),
    );
  }
}

class _CheckRow extends StatelessWidget {
  const _CheckRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
        decoration: BoxDecoration(
          color: const Color(0xFFF4FBF6),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.check_circle_outline_rounded,
              size: 14,
              color: AppColors.green,
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: AppColors.navyDark,
                ),
              ),
            ),
            Text(
              value,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: AppColors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TechnicianDoneRow extends StatelessWidget {
  const _TechnicianDoneRow({required this.technician});

  final Technician technician;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          TechnicianAvatar(
            photoAsset: technician.photoAsset,
            size: 40,
            showOnline: true,
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        technician.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: AppColors.navyDark,
                        ),
                      ),
                    ),
                    const SizedBox(width: 3),
                    const Icon(
                      Icons.verified_rounded,
                      size: 12,
                      color: AppColors.green,
                    ),
                  ],
                ),
                Text(
                  '${technician.specialty} • ${technician.rating} • Senior',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w500,
                    color: AppColors.gray,
                  ),
                ),
              ],
            ),
          ),
          const StatusPill(
            label: 'Selesai',
            color: AppColors.navy,
            background: AppColors.blueSoft,
          ),
        ],
      ),
    );
  }
}

class _SettlementCard extends StatelessWidget {
  const _SettlementCard({required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Rincian Pelunasan Biaya',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyDark,
                  ),
                ),
              ),
              const StatusPill(
                label: 'Sisa 70%',
                color: AppColors.navy,
                background: AppColors.blueSoft,
              ),
            ],
          ),
          const SizedBox(height: 8),
          PriceLine(
            label: MockData.detailFor(state.category).serviceLabel,
            sub:
                '${state.unitCount} ${MockData.detailFor(state.category).unitLabel} • '
                'termasuk biaya layanan',
            value: rupiah(state.estimateTotal),
          ),
          PriceLine(
            label: 'Uang Muka (DP 30%)',
            value: '– ${rupiah(state.dpAmount)}',
            icon: Icons.info_outline_rounded,
          ),
          const PriceLine(
            label: 'Biaya Tambahan Sparepart',
            value: 'Rp 0 (Nihil)',
          ),
          const PriceLine(
            label: 'Biaya Layanan Aplikasi',
            value: 'Gratis',
            valueColor: AppColors.green,
          ),
          const Divider(height: 14, color: AppColors.border),
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sisa Pelunasan Wajib',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.navyDark,
                      ),
                    ),
                    Text(
                      'Escrow Aman OmahServis',
                      style: TextStyle(
                        fontSize: 8.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.gray,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                rupiah(state.remainingAmount),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.orange,
                  letterSpacing: -0.4,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MethodCard extends StatelessWidget {
  const _MethodCard({required this.selected, required this.onSelect});

  final String selected;
  final ValueChanged<String> onSelect;

  static const _methods = <({String title, String sub, IconData icon})>[
    (
      title: 'QRIS Instant',
      sub: 'BCA, GoPay, OVO, ShopeePay, DANA',
      icon: Icons.qr_code_2_rounded,
    ),
    (
      title: 'Virtual Account',
      sub: 'BCA, Mandiri, BRI, BNI',
      icon: Icons.account_balance_outlined,
    ),
    (
      title: 'Tunai ke Teknisi',
      sub: 'Kwitansi digital otomatis dikonfirmasi',
      icon: Icons.payments_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Metode Pelunasan',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyDark,
                  ),
                ),
              ),
              const Icon(
                Icons.lock_outline_rounded,
                size: 13,
                color: AppColors.green,
              ),
              const SizedBox(width: 3),
              const Text(
                'Aman',
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                  color: AppColors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final method in _methods)
            GestureDetector(
              onTap: () => onSelect(method.title),
              child: Container(
                margin: const EdgeInsets.only(bottom: 6),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: selected == method.title
                      ? const Color(0xFFF4F8FF)
                      : AppColors.white,
                  borderRadius: BorderRadius.circular(11),
                  border: Border.all(
                    color: selected == method.title
                        ? const Color(0xFFCFE0FF)
                        : AppColors.border,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: selected == method.title
                            ? AppColors.navy
                            : AppColors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: selected == method.title
                              ? AppColors.navy
                              : AppColors.border,
                          width: 1.4,
                        ),
                      ),
                      child: selected == method.title
                          ? const Icon(
                              Icons.circle,
                              size: 5,
                              color: Colors.white,
                            )
                          : null,
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: AppColors.blueSoft,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(method.icon, size: 15, color: AppColors.navy),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            method.title,
                            style: const TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              color: AppColors.navyDark,
                            ),
                          ),
                          Text(
                            method.sub,
                            style: const TextStyle(
                              fontSize: 8.5,
                              fontWeight: FontWeight.w500,
                              color: AppColors.gray,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (method.title == 'QRIS Instant')
                      const StatusPill(
                        label: 'Bebas Biaya',
                        color: AppColors.green,
                      ),
                    const SizedBox(width: 3),
                    const Icon(
                      Icons.chevron_right_rounded,
                      size: 16,
                      color: AppColors.grayLight,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _WarrantyCard extends StatelessWidget {
  const _WarrantyCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.blueSoft,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Icon(
              Icons.verified_user_rounded,
              size: 16,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Garansi OmahServis 30 Hari Otomatis Aktif',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Garansi berlaku s.d. ${_warrantyDeadline()}. Jika kendala '
                  'kembali, klaim ulang 1-klik dari aplikasi tanpa biaya.',
                  style: const TextStyle(
                    fontSize: 9,
                    height: 1.45,
                    fontWeight: FontWeight.w500,
                    color: AppColors.navy,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Batas akhir garansi: 30 hari sejak pekerjaan selesai (hari ini).
String _warrantyDeadline() {
  final deadline = DateTime.now().add(const Duration(days: 30));
  return longDate(deadline);
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({
    required this.stars,
    required this.label,
    required this.tags,
    required this.options,
    required this.review,
    required this.anonymous,
    required this.onStar,
    required this.onTag,
    required this.onAnonymous,
  });

  final int stars;
  final String? label;
  final Set<String> tags;
  final List<String> options;
  final TextEditingController review;
  final bool anonymous;
  final ValueChanged<int> onStar;
  final ValueChanged<String> onTag;
  final ValueChanged<bool> onAnonymous;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          const Text(
            'Bagaimana Kinerja Teknisi?',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w800,
              color: AppColors.navyDark,
            ),
          ),
          const Text(
            'Penilaian membantu menjaga standar teknisi kami',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w500,
              color: AppColors.gray,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 1; i <= 5; i++)
                GestureDetector(
                  onTap: () => onStar(i),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Icon(
                      i <= stars
                          ? Icons.star_rounded
                          : Icons.star_border_rounded,
                      size: 30,
                      color: AppColors.star,
                    ),
                  ),
                ),
            ],
          ),
          if (label != null) ...[
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.blueSoft,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                label!,
                style: const TextStyle(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.navy,
                ),
              ),
            ),
          ],
          const SizedBox(height: 10),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'APRESIASI KHUSUS:',
              style: TextStyle(
                fontSize: 8.5,
                fontWeight: FontWeight.w700,
                color: AppColors.gray,
                letterSpacing: 0.3,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Align(
            alignment: Alignment.centerLeft,
            child: Wrap(
              spacing: 5,
              runSpacing: 5,
              children: [
                for (final tag in options)
                  GestureDetector(
                    onTap: () => onTag(tag),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: tags.contains(tag)
                            ? AppColors.blueSoft
                            : AppColors.white,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: tags.contains(tag)
                              ? const Color(0xFFCFE0FF)
                              : AppColors.border,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (tags.contains(tag)) ...[
                            const Icon(
                              Icons.check_rounded,
                              size: 10,
                              color: AppColors.navy,
                            ),
                            const SizedBox(width: 3),
                          ],
                          Text(
                            tag,
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                              color: tags.contains(tag)
                                  ? AppColors.navy
                                  : AppColors.gray,
                              fontFamily: AppTheme.fontFamily,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(11),
              border: Border.all(color: AppColors.border),
            ),
            child: TextField(
              controller: review,
              maxLines: 4,
              style: const TextStyle(
                fontSize: 10.5,
                height: 1.5,
                fontWeight: FontWeight.w500,
                color: AppColors.navyDark,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText:
                    'Pak Budi kerjanya cepat, rapi, dan tanpa drama. Unit AC '
                    'sudah dingin lagi. Terima kasih!',
                hintStyle: TextStyle(
                  fontSize: 10,
                  height: 1.5,
                  fontWeight: FontWeight.w500,
                  color: AppColors.grayLight,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              GestureDetector(
                onTap: () => onAnonymous(!anonymous),
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: anonymous ? AppColors.navy : AppColors.white,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: anonymous ? AppColors.navy : AppColors.border,
                      width: 1.4,
                    ),
                  ),
                  child: anonymous
                      ? const Icon(
                          Icons.check_rounded,
                          size: 11,
                          color: Colors.white,
                        )
                      : null,
                ),
              ),
              const SizedBox(width: 6),
              const Text(
                'Tampilkan nama ulasan secara anonim ke publik',
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w500,
                  color: AppColors.gray,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProtectedNote extends StatelessWidget {
  const _ProtectedNote();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF1FAF4),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        children: [
          Icon(Icons.verified_user_rounded, size: 15, color: AppColors.green),
          SizedBox(width: 7),
          Expanded(
            child: Text(
              'Pembayaran terenkripsi dan garansi 30 hari otomatis aktif '
              'seketika transaksi berhasil.',
              style: TextStyle(
                fontSize: 9,
                height: 1.45,
                fontWeight: FontWeight.w600,
                color: AppColors.navyDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
