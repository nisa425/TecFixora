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
import 'chat_screen.dart';
import 'payment_screen.dart';
import 'schedule_screen.dart';
import 'tracking_screen.dart';
import 'warranty_screen.dart';

/// Tab Pesanan (layar 07b).
class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  int _tab = 0; // 0 semua, 1 proses, 2 selesai, 3 dibatalkan

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final active = state.phase != OrderPhase.idle;
    final history = MockData.pastOrders;

    return ColoredBox(
      color: AppColors.background,
      child: Column(
        children: [
          _Header(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
              children: [
                const Text(
                  'Daftar Pesanan',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyDark,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'Pantau status reparasi dan riwayat servis hunianmu',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: AppColors.gray,
                  ),
                ),
                const SizedBox(height: 10),
                _Tabs(
                  current: _tab,
                  activeCount: active ? 1 : 0,
                  doneCount: history.length,
                  onSelect: (value) => setState(() => _tab = value),
                ),
                const SizedBox(height: 14),
                if (_tab == 0 || _tab == 1) ...[
                  const _SectionLabel(
                    title: 'SEDANG BERLANGSUNG',
                    trailing: 'Auto-refresh 30d',
                  ),
                  const SizedBox(height: 8),
                  if (active)
                    _ActiveOrderCard(state: state)
                  else
                    const _EmptyActive(),
                  const SizedBox(height: 16),
                ],
                if (_tab == 0 || _tab == 2) ...[
                  _SectionLabel(
                    title: 'Riwayat Selesai',
                    action: 'Unduh Rekap',
                    onAction: () {},
                  ),
                  const SizedBox(height: 8),
                  for (final order in history) ...[
                    _HistoryCard(order: order),
                    const SizedBox(height: 10),
                  ],
                ],
                const SizedBox(height: 4),
                const _HelpCard(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.fromLTRB(16, 10, 12, 10),
      child: Row(
        children: [
          _Logo(),
          const SizedBox(width: 9),
          const Text(
            'Pesanan',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: AppColors.navyDark,
              letterSpacing: -0.3,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none_rounded,
              size: 21,
              color: AppColors.navyDark,
            ),
          ),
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
    );
  }
}

class _Logo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1C48A8), AppColors.navy],
        ),
        borderRadius: BorderRadius.circular(9),
      ),
      child: const Icon(Icons.home_work_rounded, size: 17, color: Colors.white),
    );
  }
}

class _Tabs extends StatelessWidget {
  const _Tabs({
    required this.current,
    required this.activeCount,
    required this.doneCount,
    required this.onSelect,
  });

  final int current;
  final int activeCount;
  final int doneCount;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final labels = [
      'Semua',
      'Dalam Proses${activeCount > 0 ? ' ($activeCount)' : ''}',
      'Selesai ($doneCount)',
      'Dibatalkan',
    ];

    return SizedBox(
      height: 32,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: labels.length,
        separatorBuilder: (_, _) => const SizedBox(width: 6),
        itemBuilder: (context, index) {
          final selected = current == index;
          return GestureDetector(
            onTap: () => onSelect(index),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: selected ? AppColors.navy : AppColors.white,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: selected ? AppColors.navy : AppColors.border,
                ),
              ),
              child: Text(
                labels[index],
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: selected ? Colors.white : AppColors.gray,
                  fontFamily: AppTheme.fontFamily,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({
    required this.title,
    this.trailing,
    this.action,
    this.onAction,
  });

  final String title;
  final String? trailing;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 6,
          height: 6,
          decoration: const BoxDecoration(
            color: AppColors.orange,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 5),
        Text(
          title,
          style: const TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w800,
            color: AppColors.gray,
            letterSpacing: 0.5,
          ),
        ),
        const Spacer(),
        if (trailing != null)
          Text(
            trailing!,
            style: const TextStyle(
              fontSize: 8.5,
              fontWeight: FontWeight.w500,
              color: AppColors.grayLight,
            ),
          ),
        if (action != null)
          GestureDetector(
            onTap: onAction,
            child: Text(
              action!,
              style: const TextStyle(
                fontSize: 9.5,
                fontWeight: FontWeight.w700,
                color: AppColors.navy,
              ),
            ),
          ),
      ],
    );
  }
}

class _EmptyActive extends StatelessWidget {
  const _EmptyActive();

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    return AppCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.blueSoft,
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.handyman_outlined,
              size: 21,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(height: 9),
          const Text(
            'Belum ada pesanan berjalan',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: AppColors.navyDark,
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            'Mulai pesan servis AC, kulkas, atau mesin cuci\ndari layar Beranda.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 9.5,
              height: 1.5,
              fontWeight: FontWeight.w500,
              color: AppColors.gray,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: 180,
            child: BottomCta(
              label: 'Pesan Servis',
              height: 40,
              onPressed: () => state.setTab(0),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActiveOrderCard extends StatelessWidget {
  const _ActiveOrderCard({required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final technician = state.technician ?? MockData.technicians.first;
    final category = state.category ?? MockData.categories.first;

    final (pill, pillColor, pillBg) = switch (state.phase) {
      OrderPhase.awaitingPayment => (
        'Menunggu DP',
        AppColors.orange,
        const Color(0xFFFFF2EC),
      ),
      OrderPhase.done => ('Selesai', AppColors.green, AppColors.greenSoft),
      _ => ('Menuju Lokasi', AppColors.orange, const Color(0xFFFFF2EC)),
    };

    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: AppColors.blueSoft,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(category.icon, size: 19, color: AppColors.navy),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Servis ${category.label} • Split Inverter',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: AppColors.navyDark,
                      ),
                    ),
                    Text(
                      'ID: #SRV-20251225-001',
                      style: const TextStyle(
                        fontSize: 8.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.gray,
                      ),
                    ),
                  ],
                ),
              ),
              StatusPill(
                label: pill,
                color: pillColor,
                background: pillBg,
                icon: Icons.near_me_rounded,
              ),
            ],
          ),
          const SizedBox(height: 9),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_month_rounded,
                      size: 12,
                      color: AppColors.navy,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'Hari ini • ${state.scheduleLabel}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.navyDark,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_rounded,
                      size: 12,
                      color: AppColors.navy,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        state.address,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w500,
                          color: AppColors.gray,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 9),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                TechnicianAvatar(
                  photoAsset: technician.photoAsset,
                  size: 38,
                  showOnline: true,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        technician.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: AppColors.navyDark,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            technician.specialty,
                            style: const TextStyle(
                              fontSize: 8.5,
                              fontWeight: FontWeight.w500,
                              color: AppColors.gray,
                            ),
                          ),
                          const SizedBox(width: 5),
                          const Icon(
                            Icons.star_rounded,
                            size: 10,
                            color: AppColors.star,
                          ),
                          Text(
                            '${technician.rating}',
                            style: const TextStyle(
                              fontSize: 8.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.navyDark,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.blueSoft,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'Tiba ~8 mnt',
                    style: TextStyle(
                      fontSize: 8.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.navy,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 9),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'DP Terbayar (LUNAS)',
                    style: TextStyle(
                      fontSize: 8.5,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray,
                    ),
                  ),
                  Text(
                    rupiah(state.dpAmount),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: AppColors.green,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    'Sisa Pelunasan di Lokasi',
                    style: TextStyle(
                      fontSize: 8.5,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray,
                    ),
                  ),
                  Text(
                    rupiah(state.remainingAmount),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: AppColors.orange,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 9),
          Row(
            children: [
              Expanded(
                child: BottomCta(
                  label: _primaryLabel(state.phase),
                  icon: _primaryIcon(state.phase),
                  height: 40,
                  onPressed: () => _primaryAction(context, state),
                ),
              ),
              const SizedBox(width: 7),
              Expanded(
                child: SoftButton(
                  label: 'Chat Teknisi',
                  icon: Icons.chat_bubble_outline_rounded,
                  height: 40,
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => ChatScreen(technician: technician),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static String _primaryLabel(OrderPhase phase) => switch (phase) {
    OrderPhase.awaitingPayment => 'Bayar DP',
    OrderPhase.done => 'Lihat Ulasan',
    _ => 'Lacak Teknisi',
  };

  static IconData _primaryIcon(OrderPhase phase) => switch (phase) {
    OrderPhase.awaitingPayment => Icons.qr_code_2_rounded,
    OrderPhase.done => Icons.star_rounded,
    _ => Icons.gps_fixed_rounded,
  };

  void _primaryAction(BuildContext context, AppState state) {
    final route = switch (state.phase) {
      OrderPhase.awaitingPayment => const PaymentScreen(),
      OrderPhase.done => const TrackingScreen(),
      _ =>
        state.scheduleSlot == null
            ? const ScheduleScreen()
            : const TrackingScreen(),
    };
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => route));
  }
}

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({required this.order});

  final PastOrder order;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.blueSoft,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(order.icon, size: 17, color: AppColors.navy),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.service,
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.navyDark,
                      ),
                    ),
                    Text(
                      '#${order.id} • ${order.date}',
                      style: const TextStyle(
                        fontSize: 8.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.gray,
                      ),
                    ),
                  ],
                ),
              ),
              const StatusPill(label: 'Selesai', color: AppColors.green),
            ],
          ),
          if (order.warrantyActive) ...[
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: const Color(0xFF6FE39B),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.verified_user_rounded,
                    size: 14,
                    color: Color(0xFF0B5A2C),
                  ),
                  SizedBox(width: 5),
                  Text(
                    'Garansi Aktif s.d 15 Des 2025',
                    style: TextStyle(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0B5A2C),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 8),
          Row(
            children: [
              const Text(
                'Mitra Teknisi',
                style: TextStyle(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w500,
                  color: AppColors.gray,
                ),
              ),
              const Spacer(),
              Text(
                order.technician,
                style: const TextStyle(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.navyDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Row(
            children: [
              const Text(
                'Total Pembayaran',
                style: TextStyle(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w500,
                  color: AppColors.gray,
                ),
              ),
              const Spacer(),
              Text(
                '${rupiah(order.total)} (Lunas)',
                style: const TextStyle(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w800,
                  color: AppColors.navyDark,
                ),
              ),
            ],
          ),
          if (order.reviewed) ...[
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: const Color(0xFFF4F8FF),
                borderRadius: BorderRadius.circular(9),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.star_rounded, size: 12, color: AppColors.star),
                      Icon(Icons.star_rounded, size: 12, color: AppColors.star),
                      Icon(Icons.star_rounded, size: 12, color: AppColors.star),
                      Icon(Icons.star_rounded, size: 12, color: AppColors.star),
                      Icon(Icons.star_rounded, size: 12, color: AppColors.star),
                      SizedBox(width: 4),
                      Text(
                        '5.0',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          color: AppColors.navyDark,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2),
                  Text(
                    '"Dinginnya normal kembali, teknisi ramah & pengerjaan rapi."',
                    style: TextStyle(
                      fontSize: 9,
                      height: 1.4,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray,
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (order.warrantyActive) ...[
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => WarrantyScreen(order: order),
                  ),
                ),
                icon: const Icon(Icons.verified_user_outlined, size: 15),
                label: const Text('Ajukan Klaim Garansi'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.navy,
                  side: const BorderSide(color: AppColors.border),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  minimumSize: const Size.fromHeight(36),
                  textStyle: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(
                Icons.receipt_long_outlined,
                size: 14,
                color: AppColors.navy,
              ),
              const SizedBox(width: 4),
              const Text(
                'Lihat Invoice',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: AppColors.navy,
                ),
              ),
              const Spacer(),
              SizedBox(
                width: 106,
                height: 34,
                child: FilledButton.icon(
                  onPressed: () => AppScope.of(context).setTab(0),
                  icon: const Icon(Icons.refresh_rounded, size: 14),
                  label: const Text('Pesan Lagi'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.navy,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      fontFamily: AppTheme.fontFamily,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HelpCard extends StatelessWidget {
  const _HelpCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.blueSoft,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: const BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.headset_mic_outlined,
              size: 17,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(width: 9),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Punya Kendala Servis?',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyDark,
                  ),
                ),
                Text(
                  'Klaim jaminan garansi 30 hari atau tanyakan kendala teknisi.',
                  style: TextStyle(
                    fontSize: 9,
                    height: 1.4,
                    fontWeight: FontWeight.w500,
                    color: AppColors.navy,
                  ),
                ),
              ],
            ),
          ),
          const Text(
            'Bantuan',
            style: TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w800,
              color: AppColors.navy,
            ),
          ),
        ],
      ),
    );
  }
}
