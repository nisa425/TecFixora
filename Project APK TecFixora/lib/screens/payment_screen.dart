import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_scope.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../utils/format.dart';
import '../widgets/app_card.dart';
import '../widgets/bottom_cta.dart';
import '../widgets/flow_ui.dart';
import '../widgets/qris_code.dart';
import 'payment_status_screen.dart';

/// Layar 05 — Pembayaran DP 30%.
class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _method = 'qris';
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    _method = AppScope.of(context).paymentMethod;
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final category = state.category ?? MockData.categories.first;
    final technician = state.technician ?? MockData.technicians.first;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            FlowHeader(
              title: 'Pembayaran DP (30%)',
              onBack: () => Navigator.of(context).maybePop(),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.headset_mic_outlined,
                    size: 19,
                    color: AppColors.navy,
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      color: AppColors.navy,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.person_rounded,
                      size: 18,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 18),
                children: [
                  const _LockedBanner(),
                  const SizedBox(height: 10),
                  _OfferSummary(
                    technician: technician,
                    serviceLabel: MockData.detailFor(category).serviceLabel,
                    unitHint: MockData.detailFor(category).unitHint,
                    icon: category.icon,
                    orderCode: state.orderCode,
                    schedule: state.scheduleLabel,
                    address: state.address,
                    unitCount: state.unitCount,
                  ),
                  const SizedBox(height: 10),
                  _CostCard(state: state),
                  const SizedBox(height: 10),
                  const _EscrowCard(),
                  const SizedBox(height: 10),
                  _MethodCard(
                    selected: _method,
                    onSelect: (value) => setState(() => _method = value),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomActionBar(
        note:
            'Dengan membayar DP, jadwal teknisi langsung dikonfirmasi & '
            'dilindungi Garansi OmahServis 30 hari.',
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
                        'Total Pembayaran DP',
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w500,
                          color: AppColors.gray,
                        ),
                      ),
                      Text(
                        rupiah(state.dpAmount),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: AppColors.navyDark,
                          letterSpacing: -0.4,
                        ),
                      ),
                      const Text(
                        'DP 30% + Layanan',
                        style: TextStyle(
                          fontSize: 8.5,
                          fontWeight: FontWeight.w500,
                          color: AppColors.grayLight,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      'Sisa Saat Selesai',
                      style: TextStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.gray,
                      ),
                    ),
                    Text(
                      rupiah(state.remainingAmount),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: AppColors.navyDark,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            BottomCta(
              label: 'Bayar DP Sekarang (${rupiah(state.dpAmount)})',
              icon: Icons.arrow_forward_rounded,
              onPressed: () => _openPaymentSheet(context),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openPaymentSheet(BuildContext context) async {
    final state = AppScope.of(context);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => PaymentSheet(
        amount: state.dpAmount,
        label: 'Servis ${state.category?.label ?? 'AC'} OmahServis',
        method: _method,
        onPaid: () {
          state.payDp(method: _method);
          Navigator.of(sheetContext).pop();
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const PaymentStatusScreen(),
            ),
          );
        },
      ),
    );
  }
}

class _LockedBanner extends StatelessWidget {
  const _LockedBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEDE7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: const BoxDecoration(
              color: AppColors.orange,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.timer_rounded,
              size: 13,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 8),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SLOT TEKNISI DIKUNCI SEMENTARA',
                  style: TextStyle(
                    fontSize: 8.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.orange,
                    letterSpacing: 0.3,
                  ),
                ),
                Text(
                  'Selesaikan pembayaran DP dalam...',
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.navyDark,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(7),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.bolt_rounded, size: 11, color: AppColors.orange),
                SizedBox(width: 3),
                Text(
                  '±5 menit',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: AppColors.orange,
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

class _OfferSummary extends StatelessWidget {
  const _OfferSummary({
    required this.technician,
    required this.serviceLabel,
    required this.unitHint,
    required this.icon,
    required this.orderCode,
    required this.schedule,
    required this.address,
    required this.unitCount,
  });

  final Technician technician;
  final String serviceLabel;
  final String unitHint;
  final IconData icon;
  final String orderCode;
  final String schedule;
  final String address;
  final int unitCount;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const StatusPill(
                label: 'Penawaran Resmi Terverifikasi',
                color: AppColors.navy,
                background: AppColors.blueSoft,
                icon: Icons.verified_rounded,
              ),
              const Spacer(),
              Text(
                '#$orderCode',
                style: TextStyle(
                  fontSize: 8.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.gray.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          TechnicianRow(technician: technician),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: AppColors.blueSoft,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(icon, size: 15, color: AppColors.navy),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      serviceLabel,
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.navyDark,
                      ),
                    ),
                    Text(
                      '$unitCount unit • $unitHint',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.gray,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          _IconLine(
            icon: Icons.schedule_rounded,
            title: 'Jadwal Kedatangan',
            value: schedule,
          ),
          const SizedBox(height: 6),
          _IconLine(
            icon: Icons.location_on_rounded,
            title: 'Alamat Kunjungan',
            value: address,
          ),
        ],
      ),
    );
  }
}

class _IconLine extends StatelessWidget {
  const _IconLine({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(9),
      ),
      child: Row(
        children: [
          Icon(icon, size: 13, color: AppColors.navy),
          const SizedBox(width: 7),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 8.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.gray,
                  ),
                ),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.navyDark,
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

class _CostCard extends StatelessWidget {
  const _CostCard({required this.state});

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
                  'Rincian Biaya & Pembagian DP',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyDark,
                  ),
                ),
              ),
              Icon(
                Icons.receipt_long_outlined,
                size: 16,
                color: AppColors.gray.withValues(alpha: 0.9),
              ),
            ],
          ),
          const SizedBox(height: 7),
          PriceLine(
            label: 'Jasa Servis & Transportasi',
            sub:
                'Ongkos Kunjungan ${rupiah(state.transportFee)} + '
                'Jasa ${rupiah(state.serviceFee)}',
            value: rupiah(state.serviceFee + state.transportFee),
          ),
          PriceLine(
            label: 'Biaya Layanan Aplikasi',
            value: rupiah(state.platformFee),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.blueSoft,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Row(
              children: [
                const Text(
                  'Total Nilai Pesanan',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.navyDark,
                  ),
                ),
                const Spacer(),
                Text(
                  rupiah(state.estimateTotal),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyDark,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF2EC),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFFBD9C8)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'NOMINAL DP (30%) DIBAYAR SEKARANG',
                        style: TextStyle(
                          fontSize: 8.5,
                          fontWeight: FontWeight.w800,
                          color: AppColors.orange,
                          letterSpacing: 0.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'DP Jasa ${rupiah((state.serviceFee * 0.3).round())} + '
                        'Platform ${rupiah(state.platformFee)}',
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w500,
                          color: AppColors.gray,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.orange,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: const Text(
                        'Kunci\nOrder',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 7,
                          height: 1.15,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      rupiah(state.dpAmount),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppColors.orange,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F8FF),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFD9E6FF)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.shield_rounded,
                  size: 15,
                  color: AppColors.navy,
                ),
                const SizedBox(width: 7),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Sisa Pelunasan (70%):',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: AppColors.navyDark,
                              ),
                            ),
                          ),
                          Text(
                            rupiah(state.remainingAmount),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: AppColors.navy,
                            ),
                          ),
                        ],
                      ),
                      const Text(
                        'Dibayarkan ke teknisi SETELAH servis selesai '
                        'dicek dan dipastikan dingin bekerja optimal.',
                        style: TextStyle(
                          fontSize: 8.8,
                          height: 1.4,
                          fontWeight: FontWeight.w500,
                          color: AppColors.gray,
                        ),
                      ),
                    ],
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

class _EscrowCard extends StatelessWidget {
  const _EscrowCard();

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
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.navy,
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(
              Icons.privacy_tip_rounded,
              size: 18,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 9),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Garansi Perlindungan Escrow',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.navyDark,
                      ),
                    ),
                    SizedBox(width: 4),
                    Text('🛡️', style: TextStyle(fontSize: 10)),
                  ],
                ),
                SizedBox(height: 3),
                Text.rich(
                  TextSpan(
                    text: 'Dana Anda ',
                    children: [
                      TextSpan(
                        text: 'ditampung di rekening bersama',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                      TextSpan(
                        text:
                            ' resmi OmahServis dan TIDAK LANGSUNG ditransfer '
                            'ke teknisi. Uang hanya diteruskan setelah '
                            'pekerjaan tuntas.',
                      ),
                    ],
                  ),
                  style: TextStyle(
                    fontSize: 9.5,
                    height: 1.5,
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

class _MethodCard extends StatelessWidget {
  const _MethodCard({required this.selected, required this.onSelect});

  final String selected;
  final ValueChanged<String> onSelect;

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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Metode Pembayaran',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.navyDark,
                      ),
                    ),
                    Text(
                      'Pilih saluran transaksi cepat & otomatis',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w500,
                        color: AppColors.gray,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.account_balance_wallet_outlined,
                size: 16,
                color: AppColors.gray,
              ),
            ],
          ),
          const SizedBox(height: 9),
          _MethodTile(
            id: 'qris',
            icon: Icons.qr_code_2_rounded,
            title: 'QRIS Instan Serbaguna',
            sub:
                'Otomatis Terverifikasi — BCA Mobile, Livin, Mandiri, '
                'GoPay, OVO, DANA, ShopeePay',
            extra: 'Kode QR langsung muncul setelah klik bayar',
            selected: selected == 'qris',
            onTap: () => onSelect('qris'),
          ),
          const Divider(height: 14, color: AppColors.border),
          _MethodTile(
            id: 'va',
            icon: Icons.account_balance_outlined,
            title: 'Transfer Virtual Account',
            sub: 'BCA, Mandiri, BRI, BNI Virtual Account',
            selected: selected == 'va',
            onTap: () => onSelect('va'),
          ),
          const Divider(height: 14, color: AppColors.border),
          _MethodTile(
            id: 'ewallet',
            icon: Icons.wallet_rounded,
            title: 'Direct E-Wallet',
            sub: 'GoPay & ShopeePay Auto-Connect',
            selected: selected == 'ewallet',
            onTap: () => onSelect('ewallet'),
          ),
        ],
      ),
    );
  }
}

class _MethodTile extends StatelessWidget {
  const _MethodTile({
    required this.id,
    required this.icon,
    required this.title,
    required this.sub,
    required this.selected,
    required this.onTap,
    this.extra,
  });

  final String id;
  final IconData icon;
  final String title;
  final String sub;
  final String? extra;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFF4F8FF) : AppColors.white,
          borderRadius: BorderRadius.circular(11),
          border: Border.all(
            color: selected ? const Color(0xFFCFE0FF) : Colors.transparent,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 18,
              height: 18,
              margin: const EdgeInsets.only(top: 2),
              decoration: BoxDecoration(
                color: selected ? AppColors.navy : AppColors.white,
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected ? AppColors.navy : AppColors.border,
                  width: 1.4,
                ),
              ),
              child: selected
                  ? const Icon(Icons.circle, size: 6, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 9),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            color: AppColors.navyDark,
                          ),
                        ),
                      ),
                      Icon(icon, size: 18, color: AppColors.navy),
                    ],
                  ),
                  const SizedBox(height: 1),
                  Text(
                    sub,
                    style: const TextStyle(
                      fontSize: 8.8,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray,
                    ),
                  ),
                  if (extra != null) ...[
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Text(
                        extra!,
                        style: const TextStyle(
                          fontSize: 8,
                          fontWeight: FontWeight.w600,
                          color: AppColors.navy,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Sheet pembayaran DP (QRIS / Virtual Account / E-Wallet) dengan hitung
/// mundur 5 menit. Bila waktu habis, tombol bayar dinonaktifkan.
class PaymentSheet extends StatefulWidget {
  const PaymentSheet({
    super.key,
    required this.amount,
    required this.label,
    required this.onPaid,
    this.method = 'qris',
    this.expirySeconds = 299,
  });

  final int amount;
  final String label;
  final VoidCallback onPaid;

  /// "qris", "va", atau "ewallet".
  final String method;

  /// Lama hitung mundur sebelum pembayaran dianggap kedaluwarsa.
  final int expirySeconds;

  @override
  State<PaymentSheet> createState() => _PaymentSheetState();
}

class _PaymentSheetState extends State<PaymentSheet> {
  Timer? _timer;
  late int _seconds = widget.expirySeconds;

  bool get _expired => _seconds == 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_seconds == 0) {
        timer.cancel();
        return;
      }
      setState(() => _seconds--);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _countdown {
    final minutes = (_seconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  String get _title => switch (widget.method) {
    'va' => 'Transfer Virtual Account',
    'ewallet' => 'Bayar dengan E-Wallet',
    _ => 'Scan QRIS untuk Bayar DP',
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              width: 60,
              height: 5,
              decoration: BoxDecoration(
                color: AppColors.grayLight.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppColors.navyDark,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.label,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: AppColors.gray,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: const BoxDecoration(
                        color: AppColors.blueSoft,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close_rounded,
                        size: 18,
                        color: AppColors.navy,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 470),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 0),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: _expired
                            ? const Color(0xFFFDECEC)
                            : const Color(0xFFFFEDE7),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _expired
                                ? Icons.error_outline_rounded
                                : Icons.timer_outlined,
                            size: 16,
                            color: _expired ? AppColors.red : AppColors.orange,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              _expired
                                  ? 'Waktu pembayaran habis'
                                  : 'Selesaikan pembayaran dalam',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: _expired
                                    ? AppColors.red
                                    : AppColors.orange,
                              ),
                            ),
                          ),
                          Text(
                            _expired ? 'Kedaluwarsa' : _countdown,
                            style: TextStyle(
                              fontSize: _expired ? 11.5 : 15,
                              fontWeight: FontWeight.w800,
                              color: _expired
                                  ? AppColors.red
                                  : AppColors.secondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (widget.method == 'qris') ...[
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEFF5FF),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                const Text(
                                  'QRIS',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    fontStyle: FontStyle.italic,
                                    color: AppColors.navy,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 5,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: const Text(
                                    'NASIONAL',
                                    style: TextStyle(
                                      fontSize: 7,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.gray,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: const Row(
                                    children: [
                                      Icon(
                                        Icons.circle,
                                        size: 7,
                                        color: AppColors.red,
                                      ),
                                      SizedBox(width: 3),
                                      Text(
                                        'GPN',
                                        style: TextStyle(
                                          fontSize: 8,
                                          fontWeight: FontWeight.w800,
                                          color: AppColors.navyDark,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const QrisCode(size: 190),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              rupiah(widget.amount),
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                color: AppColors.navy,
                                letterSpacing: -0.6,
                              ),
                            ),
                            const Text(
                              'DP 30% • OmahServis',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                color: AppColors.gray,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    if (widget.method == 'va') _VaBody(amount: widget.amount),
                    if (widget.method == 'ewallet')
                      _EwalletBody(amount: widget.amount),
                    const SizedBox(height: 10),
                    Text(
                      switch (widget.method) {
                        'va' =>
                          'Buka m-banking, pilih Transfer → Virtual Account, '
                              'lalu masukkan nomor VA di atas. Tekan tombol di '
                              'bawah setelah transfer berhasil.',
                        'ewallet' =>
                          'Buka aplikasi GoPay atau ShopeePay, transfer ke '
                              'nomor tujuan di atas, lalu tekan tombol di bawah '
                              'setelah pembayaran berhasil.',
                        _ =>
                          'Buka aplikasi e-wallet / m-banking, pindai kode QR '
                              'di atas, lalu tekan tombol di bawah setelah '
                              'pembayaran berhasil.',
                      },
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 9.5,
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.gray,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 0),
              child: BottomCta(
                label: _expired
                    ? 'Waktu Habis — Tutup & Buat Ulang'
                    : 'Saya Sudah Bayar (simulasi)',
                icon: _expired
                    ? Icons.refresh_rounded
                    : Icons.check_circle_rounded,
                onPressed: _expired ? null : widget.onPaid,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 0),
              child: SoftButton(
                label: _expired
                    ? 'Tutup & Buat Ulang'
                    : 'Ganti Metode Pembayaran',
                onPressed: () => Navigator.of(context).pop(),
                height: 40,
                background: AppColors.background,
                foreground: AppColors.gray,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Isi sheet untuk metode Virtual Account.
class _VaBody extends StatelessWidget {
  const _VaBody({required this.amount});

  final int amount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF5FF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Text(
                'BCA',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  fontStyle: FontStyle.italic,
                  color: AppColors.navy,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  'VIRTUAL ACCOUNT',
                  style: TextStyle(
                    fontSize: 7.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.gray,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                const Text(
                  'Nomor Virtual Account',
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.gray,
                  ),
                ),
                const SizedBox(height: 4),
                _CopyableNumber(value: '8808 1234 5678 9012'),
                const SizedBox(height: 4),
                Text(
                  'a.n. OmahServis Customer',
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.gray.withValues(alpha: 0.95),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            rupiah(amount),
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: AppColors.navy,
              letterSpacing: -0.6,
            ),
          ),
          const Text(
            'DP 30% • OmahServis',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: AppColors.gray,
            ),
          ),
        ],
      ),
    );
  }
}

/// Isi sheet untuk metode Direct E-Wallet.
class _EwalletBody extends StatelessWidget {
  const _EwalletBody({required this.amount});

  final int amount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF5FF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              _WalletChip(label: 'GoPay', color: const Color(0xFF00AED6)),
              const SizedBox(width: 8),
              _WalletChip(label: 'ShopeePay', color: const Color(0xFFEE4D2D)),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                const Text(
                  'Nomor Tujuan (GoPay / ShopeePay)',
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.gray,
                  ),
                ),
                const SizedBox(height: 4),
                _CopyableNumber(value: '0812 3456 7890'),
                const SizedBox(height: 4),
                Text(
                  'a.n. OmahServis',
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.gray.withValues(alpha: 0.95),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            rupiah(amount),
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: AppColors.navy,
              letterSpacing: -0.6,
            ),
          ),
          const Text(
            'DP 30% • OmahServis',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: AppColors.gray,
            ),
          ),
        ],
      ),
    );
  }
}

class _WalletChip extends StatelessWidget {
  const _WalletChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
      ),
    );
  }
}

/// Nomor pembayaran yang bisa disalin ke clipboard.
class _CopyableNumber extends StatelessWidget {
  const _CopyableNumber({required this.value});

  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.navyDark,
              letterSpacing: 1,
            ),
          ),
        ),
        const SizedBox(width: 6),
        InkWell(
          onTap: () async {
            await Clipboard.setData(ClipboardData(text: value));
            if (!context.mounted) return;
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text('Nomor $value disalin')));
          },
          borderRadius: BorderRadius.circular(6),
          child: const Padding(
            padding: EdgeInsets.all(4),
            child: Icon(Icons.copy_rounded, size: 16, color: AppColors.navy),
          ),
        ),
      ],
    );
  }
}
