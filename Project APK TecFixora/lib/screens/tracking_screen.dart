import 'dart:async';

import 'package:flutter/material.dart';

import '../app_scope.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../theme/app_colors.dart';
import '../utils/format.dart';
import '../widgets/app_card.dart';
import '../widgets/bottom_cta.dart';
import '../widgets/flow_ui.dart';
import '../widgets/map_sketch.dart';
import '../widgets/technician_avatar.dart';
import 'chat_screen.dart';
import 'completion_screen.dart';

/// Layar 06 — Pelacakan Teknisi.
class TrackingScreen extends StatefulWidget {
  const TrackingScreen({super.key});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  static const _stages = <({String title, String sub, String time})>[
    (
      title: 'Pesanan & DP Dikonfirmasi',
      sub: 'DP terbayar via QRIS lunas & jadwal otomatis.',
      time: '09.22 WIB',
    ),
    (
      title: 'Teknisi Menuju Lokasi',
      sub: 'Sedang melaju melalui perempatan Pahlawan Timur.',
      time: '09.25 WIB',
    ),
    (
      title: 'Tiba & Cek Diagnosa Unit AC',
      sub: 'Pengecekan arus listrik, suhu awal & kebocoran air.',
      time: 'Est. 09.38 WIB',
    ),
    (
      title: 'Pengerjaan Cuci Unit & Cek Freon',
      sub: 'Proses cuci evaporator, filter indoor & sirip outdoor.',
      time: '',
    ),
    (
      title: 'Selesai & Pelunasan Sisa',
      sub: 'Pemberian kartu garansi 30 hari via aplikasi.',
      time: 'Rp 52.500',
    ),
  ];

  Timer? _timer;
  int _step = 1;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    final state = AppScope.of(context);
    _step = state.trackingStep.clamp(1, 4);
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (!mounted) return;
      if (_step >= 4) {
        timer.cancel();
        return;
      }
      setState(() => _step++);
      state.setTrackingStep(_step);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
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
            const FlowHeader(title: 'Pelacakan Teknisi'),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _MapArea(progress: 0.18 + _step * 0.16, step: _step),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _StatusHeadline(step: _step),
                        const SizedBox(height: 12),
                        _TechnicianCard(
                          technician: technician,
                          onChat: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  ChatScreen(technician: technician),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        _Timeline(step: _step, stages: _stages),
                        const SizedBox(height: 12),
                        _OrderCard(state: state),
                        const SizedBox(height: 10),
                        AppCard(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 13,
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.receipt_long_outlined,
                                size: 16,
                                color: AppColors.navy,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'Lihat Detail Pesanan & Kwitansi DP',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.navy,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Center(
                          child: Text(
                            'Butuh ubah jadwal? Hubungi customer care 24/7 kami.',
                            style: TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w500,
                              color: AppColors.grayLight,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomActionBar(
        child: BottomCta(
          label: _step >= 4
              ? 'Konfirmasi & Pelunasan'
              : 'Chat Teknisi (Teknisi Menuju Lokasi)',
          icon: _step >= 4
              ? Icons.check_circle_rounded
              : Icons.chat_bubble_outline_rounded,
          onPressed: () {
            if (_step >= 4) {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const CompletionScreen(),
                ),
              );
            } else {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => ChatScreen(technician: technician),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}

class _MapArea extends StatelessWidget {
  const _MapArea({required this.progress, required this.step});

  final double progress;
  final int step;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 292,
      child: Stack(
        children: [
          Positioned.fill(
            child: MapSketch(height: 292, progress: progress, radius: 0),
          ),
          Positioned(
            left: 12,
            top: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(999),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x140F2347),
                    blurRadius: 10,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: AppColors.green,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 5),
                  const Text(
                    'GPS Aktif • Update tiap 10s',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      color: AppColors.navyDark,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            right: 12,
            top: 12,
            child: Column(
              children: [
                _MapButton(icon: Icons.my_location_rounded),
                const SizedBox(height: 8),
                _MapButton(icon: Icons.layers_outlined),
              ],
            ),
          ),
          Positioned(
            left: 12,
            right: 12,
            bottom: 10,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x1A0F2347),
                    blurRadius: 14,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.orange.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: const Icon(
                      Icons.navigation_rounded,
                      size: 18,
                      color: AppColors.orange,
                    ),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          step >= 3
                              ? 'Teknisi Sedang Bekerja'
                              : 'Sedang dalam perjalanan',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            color: AppColors.navyDark,
                          ),
                        ),
                        const Text(
                          'Jarak 1.2 km via Jl. Pahlawan • lalu lintas lancar',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w500,
                            color: AppColors.gray,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFEDE7),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      step >= 3 ? 'Tiba' : '8 mnt',
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: AppColors.orange,
                      ),
                    ),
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

class _MapButton extends StatelessWidget {
  const _MapButton({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: AppColors.white,
        shape: BoxShape.circle,
        boxShadow: const [
          BoxShadow(
            color: Color(0x140F2347),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Icon(icon, size: 17, color: AppColors.navyDark),
    );
  }
}

class _StatusHeadline extends StatelessWidget {
  const _StatusHeadline({required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    final (pill, headline, body) = switch (step) {
      <= 1 => (
        'Menuju Lokasi',
        'Pak Budi Bersiap Berangkat',
        'Teknisi menyiapkan peralatan servis dan menuju alamat Anda.',
      ),
      2 => (
        'Menuju Lokasi',
        'Pak Budi Sudah Dekat',
        'Teknisi membawa unit steam washer bertekanan tinggi dan manifold '
            'gauge freon R32.',
      ),
      3 => (
        'Sedang Dikerjakan',
        'Unit AC Sedang Dicuci',
        'Pembersihan evaporator, filter indoor dan pengecekan tekanan freon.',
      ),
      _ => (
        'Menunggu Konfirmasi',
        'Pekerjaan Hampir Selesai',
        'Silakan periksa hasil servis, lalu konfirmasi untuk pelunasan.',
      ),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF0E9),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                children: [
                  const Icon(Icons.circle, size: 6, color: AppColors.orange),
                  const SizedBox(width: 4),
                  Text(
                    pill,
                    style: const TextStyle(
                      fontSize: 8.5,
                      fontWeight: FontWeight.w800,
                      color: AppColors.orange,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            const Text(
              'Estimasi Tiba: 09.38 WIB',
              style: TextStyle(
                fontSize: 9.5,
                fontWeight: FontWeight.w600,
                color: AppColors.navy,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          headline,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: AppColors.navyDark,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          body,
          style: const TextStyle(
            fontSize: 10.5,
            height: 1.5,
            fontWeight: FontWeight.w500,
            color: AppColors.gray,
          ),
        ),
      ],
    );
  }
}

class _TechnicianCard extends StatelessWidget {
  const _TechnicianCard({required this.technician, required this.onChat});

  final Technician technician;
  final VoidCallback onChat;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            children: [
              TechnicianAvatar(
                photoAsset: technician.photoAsset,
                size: 48,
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
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: AppColors.navyDark,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        const StatusPill(
                          label: 'Senior',
                          color: AppColors.navy,
                          background: AppColors.blueSoft,
                        ),
                      ],
                    ),
                    Text(
                      technician.specialty,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: AppColors.gray,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          size: 13,
                          color: AppColors.star,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          '${technician.rating} • ${technician.reviewLabel} '
                          'servis',
                          style: const TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.gray,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              _CircleAction(icon: Icons.call_outlined, onTap: () {}),
              const SizedBox(width: 6),
              _CircleAction(
                icon: Icons.chat_bubble_rounded,
                filled: true,
                onTap: onChat,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.two_wheeler_rounded,
                  size: 15,
                  color: AppColors.navy,
                ),
                SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Honda Vario 160 Hitam',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: AppColors.navyDark,
                    ),
                  ),
                ),
                Text(
                  'AB 4821 ZA',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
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

class _CircleAction extends StatelessWidget {
  const _CircleAction({
    required this.icon,
    required this.onTap,
    this.filled = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: filled ? AppColors.navy : AppColors.blueSoft,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 17,
          color: filled ? Colors.white : AppColors.navy,
        ),
      ),
    );
  }
}

class _Timeline extends StatelessWidget {
  const _Timeline({required this.step, required this.stages});

  final int step;
  final List<({String title, String sub, String time})> stages;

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
                  'Tahapan Pengerjaan',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyDark,
                  ),
                ),
              ),
              Text(
                'Langkah ${step + 1} dari ${stages.length}',
                style: const TextStyle(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w500,
                  color: AppColors.gray,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (var i = 0; i < stages.length; i++)
            _TimelineRow(
              index: i,
              stage: stages[i],
              done: i < step,
              active: i == step,
              last: i == stages.length - 1,
            ),
        ],
      ),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({
    required this.index,
    required this.stage,
    required this.done,
    required this.active,
    required this.last,
  });

  final int index;
  final ({String title, String sub, String time}) stage;
  final bool done;
  final bool active;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final Color color = done
        ? AppColors.green
        : active
        ? AppColors.orange
        : AppColors.grayLight;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: done
                      ? const Color(0xFF6FE39B)
                      : active
                      ? AppColors.orange
                      : AppColors.background,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: done || active ? color : AppColors.border,
                  ),
                ),
                child: Icon(
                  done
                      ? Icons.check_rounded
                      : active
                      ? Icons.navigation_rounded
                      : Icons.circle,
                  size: done || active ? 12 : 5,
                  color: done || active ? Colors.white : AppColors.grayLight,
                ),
              ),
              if (!last)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 2),
                    color: done ? const Color(0xFFBFEBD0) : AppColors.border,
                  ),
                ),
            ],
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: last ? 0 : 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          stage.title,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: active
                                ? FontWeight.w800
                                : FontWeight.w700,
                            color: active || done
                                ? AppColors.navyDark
                                : AppColors.gray,
                          ),
                        ),
                      ),
                      if (stage.time.isNotEmpty)
                        Text(
                          stage.time,
                          style: TextStyle(
                            fontSize: 8.5,
                            fontWeight: FontWeight.w600,
                            color: active ? AppColors.orange : AppColors.gray,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 1),
                  Text(
                    stage.sub,
                    style: const TextStyle(
                      fontSize: 9,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray,
                    ),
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

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.state});

  final dynamic state;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: const Color(0xFFF7F9FF),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'NOMOR RESERVASI',
                style: TextStyle(
                  fontSize: 8.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.gray,
                  letterSpacing: 0.3,
                ),
              ),
              const Spacer(),
              const Text(
                '#SRV-20251225-001',
                style: TextStyle(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w800,
                  color: AppColors.navy,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.blueSoft,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  state.category?.icon ?? Icons.ac_unit_rounded,
                  size: 17,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Paket Servis ${state.category?.label ?? 'AC'} Standard + '
                      'Cek Freon',
                      style: const TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.navyDark,
                      ),
                    ),
                    Text(
                      '${state.unitCount} Unit Indoor & Outdoor • '
                      'Jl. Pahlawan No. 42, Magelang Tengah',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 8.8,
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
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.shield_outlined,
                        size: 13,
                        color: AppColors.navy,
                      ),
                      SizedBox(width: 5),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Garansi 30 Hari',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              color: AppColors.navyDark,
                            ),
                          ),
                          Text(
                            'Klaim bebas ribet',
                            style: TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.w500,
                              color: AppColors.gray,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.verified_rounded,
                            size: 13,
                            color: AppColors.navy,
                          ),
                          SizedBox(width: 5),
                          Text(
                            'DP Terverifikasi',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              color: AppColors.navyDark,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        rupiah(state.dpAmount),
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          color: AppColors.navy,
                        ),
                      ),
                    ],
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
