import 'package:flutter/material.dart';

import '../app_scope.dart';
import '../data/mock_data.dart';
import '../theme/app_colors.dart';
import '../state/app_state.dart';
import '../utils/format.dart';
import '../widgets/app_card.dart';
import '../widgets/address_picker.dart';
import '../widgets/bottom_cta.dart';
import '../widgets/flow_ui.dart';
import 'payment_screen.dart';
import 'technician_pick_screen.dart';

/// Layar 03 — Detail Pemesanan Servis & Estimasi Biaya.
class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  late final TextEditingController _note;
  int _day = 0;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    final state = AppScope.of(context);
    _note = TextEditingController(text: state.note);
    if (state.scheduleMode == 'later' && state.scheduleDate != null) {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final day = DateTime(
        state.scheduleDate!.year,
        state.scheduleDate!.month,
        state.scheduleDate!.day,
      );
      _day = day.difference(today).inDays.clamp(0, 2);
    }
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final category = state.category ?? MockData.categories.first;
    final detail = MockData.detailFor(category);
    final technician = state.technician ?? MockData.technicians.first;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const FlowHeader(
              title: 'Detail Pemesanan Servis',
              subtitle: 'TecFixora Magelang',
            ),
            const StepBar(current: 3),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 18),
                children: [
                  AppCard(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Text(
                              'TEKNISI TERPILIH',
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                                color: AppColors.gray,
                                letterSpacing: 0.4,
                              ),
                            ),
                            const Spacer(),
                            GestureDetector(
                              onTap: () => Navigator.of(context)
                                  .pushReplacement(
                                    MaterialPageRoute<void>(
                                      builder: (_) =>
                                          const TechnicianPickScreen(),
                                    ),
                                  ),
                              child: const Row(
                                children: [
                                  Text(
                                    'Ganti Teknisi',
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.navy,
                                    ),
                                  ),
                                  Icon(
                                    Icons.chevron_right_rounded,
                                    size: 15,
                                    color: AppColors.navy,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        TechnicianRow(technician: technician),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.blueSoft,
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Spesialis ${detail.unitLabel} • '
                                  'Area Magelang',
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.navy,
                                  ),
                                ),
                              ),
                              StatusPill(
                                label: state.scheduleMode == 'now'
                                    ? 'Tiba ±10 mnt'
                                    : 'Sesuai jadwal',
                                color: AppColors.green,
                                background: AppColors.white,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  AppCard(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Layanan Dipesan',
                          style: TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.gray,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    detail.serviceLabel,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.navyDark,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    detail.unitHint,
                                    style: const TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.gray,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: AppColors.blueSoft,
                                borderRadius: BorderRadius.circular(11),
                              ),
                              child: Icon(
                                category.icon,
                                size: 19,
                                color: AppColors.navy,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Jumlah ${detail.unitLabel}',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.navyDark,
                                      ),
                                    ),
                                    const Text(
                                      'Maksimal 5 unit per pesanan',
                                      style: TextStyle(
                                        fontSize: 9.5,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.gray,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              _StepperButton(
                                icon: Icons.remove_rounded,
                                enabled: state.unitCount > 1,
                                onTap: () =>
                                    state.setUnitCount(state.unitCount - 1),
                              ),
                              SizedBox(
                                width: 34,
                                child: Text(
                                  '${state.unitCount}',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.navyDark,
                                  ),
                                ),
                              ),
                              _StepperButton(
                                icon: Icons.add_rounded,
                                enabled: state.unitCount < 5,
                                filled: true,
                                onTap: () =>
                                    state.setUnitCount(state.unitCount + 1),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  AppCard(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Pilih Kebutuhan / Gejala Tambahan',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: AppColors.navyDark,
                          ),
                        ),
                        const SizedBox(height: 10),
                        for (final extra in detail.extras) ...[
                          _ExtraTile(
                            title: extra,
                            sub: 'Ditambahkan ke catatan teknisi',
                            price: null,
                            checked: state.issues.contains(extra),
                            onTap: () => state.toggleIssue(extra),
                          ),
                          const SizedBox(height: 7),
                        ],
                        const SizedBox(height: 3),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: TextField(
                            controller: _note,
                            onChanged: state.setNote,
                            maxLines: 3,
                            minLines: 2,
                            maxLength: 150,
                            style: const TextStyle(
                              fontSize: 11.5,
                              height: 1.45,
                              fontWeight: FontWeight.w500,
                              color: AppColors.navyDark,
                            ),
                            decoration: const InputDecoration(
                              counterStyle: TextStyle(
                                fontSize: 9,
                                color: AppColors.grayLight,
                              ),
                              border: InputBorder.none,
                              hintText:
                                  'Tulis keluhan tambahan (misal: bunyi kasar '
                                  'atau tidak mau menyala)...',
                              hintStyle: TextStyle(
                                fontSize: 11,
                                height: 1.4,
                                fontWeight: FontWeight.w500,
                                color: AppColors.grayLight,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  _ScheduleCard(
                    mode: state.scheduleMode,
                    day: _day,
                    onMode: state.setScheduleMode,
                    onDay: (value) {
                      setState(() => _day = value);
                      final slot = state.scheduleSlot;
                      if (slot != null) {
                        final date = DateTime.now().add(Duration(days: value));
                        state.setSchedule(date, slot);
                      }
                    },
                    selectedSlot: state.scheduleSlot,
                    onSlot: (slot) {
                      final date = DateTime.now().add(Duration(days: _day));
                      state.setSchedule(date, slot);
                    },
                    laterSummary:
                        state.scheduleDate != null && state.scheduleSlot != null
                        ? '${longDate(state.scheduleDate!)} • '
                              '${state.scheduleSlot}'
                        : 'Pilih hari dan jam kunjungan di bawah',
                    address: state.address,
                    onEditAddress: () => showAddressPicker(context),
                  ),
                  const SizedBox(height: 12),
                  _EstimateCard(state: state),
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
                        'Estimasi Total Biaya',
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w500,
                          color: AppColors.gray,
                        ),
                      ),
                      Text(
                        '${rupiah(state.estimateLow)} – '
                        '${rupiah(state.estimateHigh)}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: AppColors.navyDark,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      'Bayar DP Sekarang',
                      style: TextStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.gray,
                      ),
                    ),
                    Text(
                      'Mulai ${rupiah(state.dpAmount)}',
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
            const SizedBox(height: 8),
            BottomCta(
              label: 'Konfirmasi & Lanjut Bayar DP',
              icon: Icons.arrow_forward_rounded,
              onPressed: () {
                if (state.category == null) {
                  state.selectCategory(MockData.categories.first);
                }
                if (state.technician == null) {
                  state.selectTechnician(MockData.technicians.first);
                }

                if (state.scheduleMode == 'now') {
                  state.setSchedule(DateTime.now(), 'Secepatnya');
                } else {
                  final slot = state.scheduleSlot;
                  if (slot == null) {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Pilih jam kunjungan dulu sebelum lanjut bayar.',
                          ),
                        ),
                      );
                    return;
                  }
                  final date = DateTime.now().add(Duration(days: _day));
                  state.setSchedule(date, slot);
                }

                if (!state.hasBooking) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Data pesanan belum lengkap. Periksa jadwal, '
                          'teknisi, dan layanan.',
                        ),
                      ),
                    );
                  return;
                }

                state.acceptOffer();
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const PaymentScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _StepperButton extends StatelessWidget {
  const _StepperButton({
    required this.icon,
    required this.onTap,
    this.enabled = true,
    this.filled = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool enabled;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: filled ? AppColors.navy : AppColors.white,
          borderRadius: BorderRadius.circular(9),
          border: Border.all(color: filled ? AppColors.navy : AppColors.border),
        ),
        child: Icon(
          icon,
          size: 16,
          color: filled
              ? AppColors.white
              : enabled
              ? AppColors.navy
              : AppColors.grayLight,
        ),
      ),
    );
  }
}

class _ExtraTile extends StatelessWidget {
  const _ExtraTile({
    required this.title,
    required this.sub,
    required this.price,
    required this.checked,
    required this.onTap,
  });

  final String title;
  final String sub;
  final String? price;
  final bool checked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
        decoration: BoxDecoration(
          color: checked ? const Color(0xFFF3F7FF) : AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: checked ? const Color(0xFFCFE0FF) : AppColors.border,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: checked ? AppColors.navy : AppColors.white,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(
                  color: checked ? AppColors.navy : const Color(0xFFC4C6D3),
                  width: 1.4,
                ),
              ),
              child: checked
                  ? const Icon(
                      Icons.check_rounded,
                      size: 13,
                      color: AppColors.white,
                    )
                  : null,
            ),
            const SizedBox(width: 9),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.navyDark,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    sub,
                    maxLines: 1,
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
            if (price != null) ...[
              const SizedBox(width: 6),
              Text(
                price!,
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  color: price == 'Wajib' || price == 'Cek Gratis'
                      ? AppColors.navy
                      : AppColors.gray,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ScheduleCard extends StatelessWidget {
  const _ScheduleCard({
    required this.mode,
    required this.day,
    required this.onMode,
    required this.onDay,
    required this.selectedSlot,
    required this.onSlot,
    required this.laterSummary,
    required this.address,
    required this.onEditAddress,
  });

  final String mode;
  final int day;
  final ValueChanged<String> onMode;
  final ValueChanged<int> onDay;
  final String? selectedSlot;
  final ValueChanged<String> onSlot;
  final String laterSummary;
  final String address;
  final VoidCallback onEditAddress;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.calendar_month_rounded,
                size: 15,
                color: AppColors.navy,
              ),
              const SizedBox(width: 6),
              const Text(
                'Waktu Kunjungan Teknisi',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: AppColors.navyDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _ModeTile(
            title: 'Sekarang / Secepatnya',
            sub: 'Estimasi teknisi tiba dalam ±10–20 menit',
            selected: mode == 'now',
            badge: 'Paling Cepat',
            icon: Icons.bolt_rounded,
            onTap: () => onMode('now'),
          ),
          const SizedBox(height: 7),
          _ModeTile(
            title: 'Jadwalkan Waktu Lain',
            sub: mode == 'later'
                ? laterSummary
                : 'Pilih hari & jam kunjungan sesuai kebutuhan',
            selected: mode == 'later',
            icon: Icons.event_rounded,
            onTap: () => onMode('later'),
          ),
          if (mode == 'later') ...[
            const SizedBox(height: 10),
            Row(
              children: [
                for (var i = 0; i < 3; i++) ...[
                  Expanded(
                    child: GestureDetector(
                      onTap: () => onDay(i),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: day == i ? AppColors.navy : AppColors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: day == i ? AppColors.navy : AppColors.border,
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(
                              i == 0
                                  ? 'Hari ini'
                                  : i == 1
                                  ? 'Besok'
                                  : 'Lusa',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: day == i
                                    ? AppColors.white
                                    : AppColors.navyDark,
                              ),
                            ),
                            Text(
                              '${DateTime.now().add(Duration(days: i)).day} '
                              '${_month(DateTime.now().add(Duration(days: i)).month)}',
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w500,
                                color: day == i
                                    ? AppColors.white.withValues(alpha: 0.85)
                                    : AppColors.gray,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (i < 2) const SizedBox(width: 6),
                ],
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final slot in MockData.timeSlots)
                  GestureDetector(
                    onTap: () => onSlot(slot),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: selectedSlot == slot
                            ? AppColors.blueSoft
                            : AppColors.white,
                        borderRadius: BorderRadius.circular(9),
                        border: Border.all(
                          color: selectedSlot == slot
                              ? AppColors.navy
                              : AppColors.border,
                        ),
                      ),
                      child: Text(
                        slot,
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: selectedSlot == slot
                              ? AppColors.navy
                              : AppColors.gray,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.location_on_rounded,
                  size: 14,
                  color: AppColors.navy,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    address,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.navyDark,
                    ),
                  ),
                ),
                InkWell(
                  onTap: onEditAddress,
                  borderRadius: BorderRadius.circular(6),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 2,
                    ),
                    child: Text(
                      'Ubah',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: AppColors.navy.withValues(alpha: 0.9),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String _month(int month) => const [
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
  ][month - 1];
}

class _ModeTile extends StatelessWidget {
  const _ModeTile({
    required this.title,
    required this.sub,
    required this.selected,
    required this.icon,
    required this.onTap,
    this.badge,
  });

  final String title;
  final String sub;
  final bool selected;
  final IconData icon;
  final VoidCallback onTap;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFF3F7FF) : AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? AppColors.navy : AppColors.border,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: selected ? AppColors.navy : AppColors.white,
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected ? AppColors.navy : const Color(0xFFC4C6D3),
                  width: 1.4,
                ),
              ),
              child: selected
                  ? const Icon(Icons.circle, size: 6, color: AppColors.white)
                  : null,
            ),
            const SizedBox(width: 9),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                      color: AppColors.navyDark,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    sub,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 9.5,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray,
                    ),
                  ),
                ],
              ),
            ),
            if (badge != null) ...[
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.orange,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  badge!,
                  style: const TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.w800,
                    color: AppColors.white,
                  ),
                ),
              ),
            ],
            const SizedBox(width: 6),
            Icon(icon, size: 16, color: AppColors.grayLight),
          ],
        ),
      ),
    );
  }
}

class _EstimateCard extends StatelessWidget {
  const _EstimateCard({required this.state});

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
              const Icon(
                Icons.receipt_long_rounded,
                size: 15,
                color: AppColors.navy,
              ),
              const SizedBox(width: 6),
              const Expanded(
                child: Text(
                  'Estimasi Biaya Transparan',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyDark,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.blueSoft,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'Standar\nStandarisasi',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 8,
                    height: 1.2,
                    fontWeight: FontWeight.w700,
                    color: AppColors.navy,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          PriceLine(
            label: 'Biaya Kunjungan & Pengecekan',
            value: rupiah(state.transportFee),
          ),
          PriceLine(
            label:
                'Estimasi Jasa ${(state.category?.label ?? 'Servis')} '
                '(${state.unitCount} Unit)',
            value:
                '${rupiah(state.serviceFee)} – ${rupiah(state.estimateHigh)}',
          ),
          const PriceLine(
            label: 'Biaya Layanan Aplikasi',
            value: 'GRATIS',
            valueColor: AppColors.green,
          ),
          const Divider(height: 16, color: AppColors.border),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DP Wajib (30%)',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: AppColors.navyDark,
                      ),
                    ),
                    const SizedBox(height: 1),
                    const Text(
                      'Kunci jadwal & reservasi teknisi',
                      style: TextStyle(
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
                  Text(
                    rupiah(state.dpAmount),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.orange,
                    ),
                  ),
                  Text(
                    'Sisa ${rupiah(state.remainingAmount)} dibayar\nsetelah servis',
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontSize: 8.5,
                      height: 1.35,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 9),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFF0FAF3),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFCFEBD8)),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.verified_user_rounded,
                  size: 15,
                  color: AppColors.green,
                ),
                SizedBox(width: 7),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      text: 'Garansi Escrow TecFixora\n',
                      children: [
                        TextSpan(
                          text:
                              'Dana DP aman di rekening bersama. Dilindungi '
                              'garansi servis dingin 30 hari.',
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    style: TextStyle(
                      fontSize: 9.5,
                      height: 1.45,
                      fontWeight: FontWeight.w800,
                      color: AppColors.navyDark,
                    ),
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
