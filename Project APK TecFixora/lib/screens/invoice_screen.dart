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

/// Layar kwitansi/invoice pesanan.
///
/// Dipakai dua tempat:
/// - Tanpa [order]: menampilkan pesanan yang sedang berjalan dari [AppState]
///   (tombol "Lihat Detail Pesanan & Kwitansi DP" di layar pelacakan).
/// - Dengan [order]: menampilkan riwayat pesanan yang sudah selesai
///   (tombol "Lihat Invoice" di tab Pesanan).
class InvoiceScreen extends StatelessWidget {
  const InvoiceScreen({super.key, this.order});

  /// Riwayat pesanan yang ingin dilihat. Null = pakai pesanan aktif.
  final PastOrder? order;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final isHistory = order != null;

    final serviceName =
        order?.service ??
        state.category?.label ??
        MockData.categories.first.label;
    final technicianName =
        order?.technician ??
        state.technician?.name ??
        MockData.technicians.first.name;
    final invoiceNo = order?.id ?? state.orderCode;
    final dateText =
        order?.date ??
        (state.scheduleDate == null
            ? longDate(DateTime.now())
            : longDate(state.scheduleDate!));

    final total = isHistory ? order!.total : state.estimateTotal;
    final paid = isHistory ? order!.total : state.dpAmount;
    final remaining = isHistory ? 0 : state.remainingAmount;

    final bool isPaid =
        isHistory ||
        state.phase == OrderPhase.inProgress ||
        state.phase == OrderPhase.done;
    final statusLabel = isPaid ? 'Lunas' : 'Menunggu DP';
    final statusColor = isPaid ? AppColors.green : AppColors.orange;
    final statusBg = isPaid ? AppColors.greenSoft : const Color(0xFFFFF0E8);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            FlowHeader(
              title: isHistory ? 'Invoice Pesanan' : 'Kwitansi DP',
              subtitle: invoiceNo,
              onBack: () => Navigator.of(context).maybePop(),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 2, 16, 18),
                children: [
                  _InvoiceHead(
                    invoiceNo: invoiceNo,
                    statusLabel: statusLabel,
                    statusColor: statusColor,
                    statusBg: statusBg,
                    total: total,
                  ),
                  const SizedBox(height: 10),
                  AppCard(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Detail Pesanan',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                            color: AppColors.navyDark,
                          ),
                        ),
                        const SizedBox(height: 10),
                        _DetailRow(label: 'Layanan', value: serviceName),
                        _DetailRow(label: 'Teknisi', value: technicianName),
                        _DetailRow(label: 'Tanggal', value: dateText),
                        _DetailRow(
                          label: 'Alamat',
                          value: isHistory
                              ? 'Jl. Pahlawan No. 42, Magelang Tengah'
                              : state.address,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  AppCard(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Rincian Biaya',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                            color: AppColors.navyDark,
                          ),
                        ),
                        const SizedBox(height: 6),
                        if (isHistory) ...[
                          PriceLine(
                            label: 'Total biaya servis',
                            value: rupiah(total),
                          ),
                        ] else ...[
                          PriceLine(
                            label: 'Biaya jasa (${state.unitCount} unit)',
                            value: rupiah(state.serviceFee),
                          ),
                          PriceLine(
                            label: 'Cek & transport teknisi',
                            value: rupiah(state.transportFee),
                          ),
                          PriceLine(
                            label: 'Biaya layanan aplikasi',
                            value: rupiah(state.platformFee),
                          ),
                        ],
                        const Divider(height: 18, color: AppColors.border),
                        PriceLine(
                          label: isHistory
                              ? 'Total dibayar'
                              : 'DP dibayar (30%)',
                          value: rupiah(paid),
                          bold: true,
                          valueColor: AppColors.green,
                        ),
                        if (remaining > 0)
                          PriceLine(
                            label: 'Sisa dibayar setelah servis',
                            value: rupiah(remaining),
                            valueColor: AppColors.orange,
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.greenSoft,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFCDEBD8)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.verified_user_outlined,
                          size: 16,
                          color: AppColors.green,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            isPaid
                                ? 'Pembayaran tercatat aman di OmahServis. '
                                      'Simpan kwitansi ini sebagai bukti transaksi.'
                                : 'DP dibayar setelah teknisi menyetujui jadwal. '
                                      'Dana diteruskan ke teknisi setelah servis selesai.',
                            style: const TextStyle(
                              fontSize: 10,
                              height: 1.45,
                              fontWeight: FontWeight.w500,
                              color: AppColors.navyDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Center(
                    child: Text(
                      'OmahServis ΓÇó Bantuan 24/7: 0821-2345-6789',
                      style: TextStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.grayLight,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomActionBar(
        note: 'Kwitansi ini dibuat otomatis oleh aplikasi OmahServis.',
        child: BottomCta(
          label: 'Salin Nomor Invoice',
          icon: Icons.copy_rounded,
          onPressed: () async {
            await Clipboard.setData(ClipboardData(text: invoiceNo));
            if (!context.mounted) return;
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Nomor $invoiceNo disalin')));
          },
        ),
      ),
    );
  }
}

class _InvoiceHead extends StatelessWidget {
  const _InvoiceHead({
    required this.invoiceNo,
    required this.statusLabel,
    required this.statusColor,
    required this.statusBg,
    required this.total,
  });

  final String invoiceNo;
  final String statusLabel;
  final Color statusColor;
  final Color statusBg;
  final int total;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.blueSoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.receipt_long_rounded,
                  color: AppColors.navy,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Nomor Invoice',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: AppColors.gray,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      invoiceNo,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.navyDark,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ],
                ),
              ),
              StatusPill(
                label: statusLabel,
                color: statusColor,
                background: statusBg,
                icon: statusLabel == 'Lunas'
                    ? Icons.check_circle_rounded
                    : Icons.schedule_rounded,
              ),
            ],
          ),
          const Divider(height: 22, color: AppColors.border),
          const Text(
            'Total tagihan',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: AppColors.gray,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            rupiah(total),
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.navyDark,
              letterSpacing: -0.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 74,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w500,
                color: AppColors.gray,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: AppColors.navyDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
