import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_scope.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/address_picker.dart';
import '../widgets/app_card.dart';
import '../widgets/bottom_cta.dart';
import '../widgets/flow_ui.dart';
import '../widgets/map_sketch.dart';
import 'chat_screen.dart';

/// Layar 09 — Ajukan Klaim Garansi 30 hari.
class WarrantyScreen extends StatefulWidget {
  const WarrantyScreen({super.key, required this.order});

  final PastOrder order;

  @override
  State<WarrantyScreen> createState() => _WarrantyScreenState();
}

class _WarrantyScreenState extends State<WarrantyScreen> {
  final _note = TextEditingController();
  int? _issue;
  int _slot = 0;
  bool _photoAttached = false;

  static const _issues = <({String title, String sub, IconData icon})>[
    (
      title: 'AC Kurang Dingin / Hembusan Hangat',
      sub: 'Suhu ruangan tidak turun setelah 1 jam',
      icon: Icons.ac_unit_rounded,
    ),
    (
      title: 'Air Menetes / Bocor di Indoor',
      sub: 'Talang air meluap atau rembes ke dinding',
      icon: Icons.water_drop_outlined,
    ),
    (
      title: 'Suara Bising / Bergetar Tidak Wajar',
      sub: 'Bunyi mendengung keras atau blower gesek',
      icon: Icons.volume_up_outlined,
    ),
    (
      title: 'Kendala Teknis Lainnya',
      sub: 'Bau apek, mati mendadak, atau remote error',
      icon: Icons.more_horiz_rounded,
    ),
  ];

  static const _slots = <({String title, String sub, IconData icon})>[
    (
      title: 'Hari Ini (Prioritas Garansi)',
      sub: 'Estimasi tiba pukul 14.30 – 16.00 WIB',
      icon: Icons.bolt_rounded,
    ),
    (
      title: 'Besok Pagi',
      sub: 'Slot waktu 09.00 – 12.00 WIB',
      icon: Icons.wb_sunny_outlined,
    ),
    (
      title: 'Besok Siang',
      sub: 'Slot waktu 13.00 – 16.00 WIB',
      icon: Icons.schedule_rounded,
    ),
  ];

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  void _submit() {
    if (_issue == null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Pilih kendala yang terjadi dulu ya.'),
            behavior: SnackBarBehavior.floating,
            backgroundColor: AppColors.navyDark,
          ),
        );
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => WarrantySuccessScreen(order: widget.order),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final technician = MockData.technicians.first;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const FlowHeader(
              title: 'Klaim Garansi 30 Hari',
              subtitle: 'Garansi resmi OmahServis',
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 2, 16, 18),
                children: [
                  _ClaimCard(order: widget.order),
                  const SizedBox(height: 14),
                  const _SectionTitle(
                    title: 'Pilih Kendala yang Terjadi',
                    note: 'Wajib pilih',
                  ),
                  const SizedBox(height: 3),
                  const Text(
                    'Pilih gejala kerusakan yang timbul setelah servis selesai:',
                    style: TextStyle(
                      fontSize: 9.5,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray,
                    ),
                  ),
                  const SizedBox(height: 8),
                  for (var i = 0; i < _issues.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 7),
                      child: _IssueTile(
                        icon: _issues[i].icon,
                        title: _issues[i].title,
                        subtitle: _issues[i].sub,
                        selected: _issue == i,
                        onTap: () => setState(() => _issue = i),
                      ),
                    ),
                  const SizedBox(height: 12),
                  const _SectionTitle(
                    title: 'Ceritakan Kendala Secara Singkat',
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: TextField(
                      controller: _note,
                      maxLines: 3,
                      style: const TextStyle(
                        fontSize: 11,
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.navyDark,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText:
                            'Contoh: AC sudah tidak dingin sejak kemarin '
                            'siang, remote normal.',
                        hintStyle: TextStyle(
                          fontSize: 10,
                          height: 1.5,
                          fontWeight: FontWeight.w500,
                          color: AppColors.grayLight,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const _SectionTitle(
                    title: 'Foto / Video Kendala',
                    note: 'Maks. 3 lampiran',
                  ),
                  const SizedBox(height: 6),
                  _PhotoBox(
                    attached: _photoAttached,
                    onTap: () =>
                        setState(() => _photoAttached = !_photoAttached),
                  ),
                  const SizedBox(height: 14),
                  const _SectionTitle(
                    title: 'Pilih Waktu Kunjungan Ulang',
                    note: 'Prioritas garansi',
                  ),
                  const SizedBox(height: 3),
                  const Text(
                    'Teknisi akan mengutamakan jadwal Anda tanpa antre '
                    'reguler:',
                    style: TextStyle(
                      fontSize: 9.5,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray,
                    ),
                  ),
                  const SizedBox(height: 8),
                  for (var i = 0; i < _slots.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 7),
                      child: _SlotTile(
                        icon: _slots[i].icon,
                        title: _slots[i].title,
                        subtitle: _slots[i].sub,
                        selected: _slot == i,
                        onTap: () => setState(() => _slot = i),
                      ),
                    ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Expanded(
                        child: _SectionTitle(title: 'Lokasi Kunjungan Servis'),
                      ),
                      GestureDetector(
                        onTap: () => showAddressPicker(context),
                        child: const Text(
                          'Ganti Alamat',
                          style: TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.navy,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  AppCard(
                    padding: const EdgeInsets.all(11),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.location_on_rounded,
                          size: 16,
                          color: AppColors.navy,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                state.address,
                                style: const TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.navyDark,
                                ),
                              ),
                              const SizedBox(height: 1),
                              const Text(
                                'Patokan: Pagar hitam depan Apotek Kimia '
                                'Farma (Rumah Pak Rian)',
                                style: TextStyle(
                                  fontSize: 9,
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
                  const SizedBox(height: 14),
                  const _SectionTitle(title: 'Teknisi yang Akan Menangani'),
                  const SizedBox(height: 6),
                  AppCard(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      children: [
                        TechnicianRow(
                          technician: technician,
                          showDistance: false,
                          avatarSize: 42,
                          trailing: const StatusPill(label: 'Teknisi Utama'),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: const Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.swap_horiz_rounded,
                                size: 14,
                                color: AppColors.gray,
                              ),
                              SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  'Jika Pak Budi berhalangan, OmahServis '
                                  'otomatis menugaskan mitra terverifikasi '
                                  'lain dengan kualifikasi setara tanpa '
                                  'biaya ekstra.',
                                  style: TextStyle(
                                    fontSize: 8.5,
                                    height: 1.45,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.gray,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  const _SectionTitle(title: 'Jaminan Garansi OmahServis'),
                  const SizedBox(height: 6),
                  const AppCard(
                    padding: EdgeInsets.all(11),
                    child: Column(
                      children: [
                        _GuaranteeRow(
                          icon: Icons.timer_outlined,
                          title: 'Respon Kilat 15 Menit',
                          subtitle:
                              'CS & mitra mengonfirmasi jadwal kunjungan '
                              'garansi maksimal 15 menit.',
                        ),
                        SizedBox(height: 9),
                        _GuaranteeRow(
                          icon: Icons.money_off_rounded,
                          title: 'Bebas Biaya Perbaikan Ulang',
                          subtitle:
                              'Tanpa transport, tip, atau ongkos bongkar '
                              'pasang dalam lingkup servis sebelumnya.',
                        ),
                        SizedBox(height: 9),
                        _GuaranteeRow(
                          icon: Icons.published_with_changes_rounded,
                          title: 'Penggantian Komponen Rusak',
                          subtitle:
                              'Part yang diganti sebelumnya bermasalah akan '
                              'diganti baru secara cuma-cuma.',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.shield_rounded,
                        size: 12,
                        color: AppColors.green,
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Dilindungi Rekening Bersama & Garansi Kepuasan 100%',
                        style: TextStyle(
                          fontSize: 8.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.green,
                        ),
                      ),
                    ],
                  ),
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
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Biaya Klaim Garansi',
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w500,
                          color: AppColors.gray,
                        ),
                      ),
                      Text(
                        'Rp 0',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: AppColors.green,
                          letterSpacing: -0.4,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.greenSoft,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.verified_rounded,
                        size: 12,
                        color: AppColors.green,
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Gratis 100%',
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          color: AppColors.green,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            BottomCta(
              label: 'Ajukan Klaim Sekarang',
              icon: Icons.arrow_forward_rounded,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}

class _ClaimCard extends StatelessWidget {
  const _ClaimCard({required this.order});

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
                  color: AppColors.greenSoft,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.verified_user_rounded,
                  size: 18,
                  color: AppColors.green,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Klaim Resmi OmahServis',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: AppColors.navyDark,
                      ),
                    ),
                    Text(
                      '#SRV-20251125-001 • ${order.service}',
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
                label: 'Garansi Aktif',
                icon: Icons.check_circle_rounded,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.timer_outlined,
                      size: 13,
                      color: AppColors.orange,
                    ),
                    const SizedBox(width: 5),
                    const Text(
                      '18 Hari Lagi',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: AppColors.orange,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'Masa garansi s.d. 18 Des 2026',
                      style: const TextStyle(
                        fontSize: 8.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.gray,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(
                      Icons.ac_unit_rounded,
                      size: 13,
                      color: AppColors.navy,
                    ),
                    const SizedBox(width: 5),
                    const Expanded(
                      child: Text(
                        'Servis AC Split Inverter 1 PK',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: AppColors.navyDark,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.blueSoft,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: const Text(
                        'Teknisi Senior',
                        style: TextStyle(
                          fontSize: 7.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.navy,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    const Icon(
                      Icons.badge_outlined,
                      size: 13,
                      color: AppColors.gray,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'Teknisi: ${order.technician} • ${order.date}',
                      style: const TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w500,
                        color: AppColors.gray,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 9),
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: AppColors.greenSoft,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.payments_outlined,
                  size: 15,
                  color: AppColors.green,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Text(
                            '100% Bebas Biaya Klaim Ulang',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0B5A2C),
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            'Rp 0',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: AppColors.green,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 1),
                      Text(
                        'Teknisi datang kembali langsung ke alamat Anda tanpa '
                        'biaya pengecekan, kunjungan ulang, atau perbaikan '
                        'tambahan.',
                        style: TextStyle(
                          fontSize: 8.5,
                          height: 1.45,
                          fontWeight: FontWeight.w500,
                          color: AppColors.green.withValues(alpha: 0.95),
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

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, this.note});

  final String title;
  final String? note;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: AppColors.navyDark,
            ),
          ),
        ),
        if (note != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.blueSoft,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              note!,
              style: const TextStyle(
                fontSize: 7.5,
                fontWeight: FontWeight.w700,
                color: AppColors.navy,
              ),
            ),
          ),
      ],
    );
  }
}

class _IssueTile extends StatelessWidget {
  const _IssueTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFF4F8FF) : AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? AppColors.navy : AppColors.border,
            width: selected ? 1.4 : 1.1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: selected ? AppColors.blueSoft : AppColors.background,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Icon(icon, size: 16, color: AppColors.navy),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.navyDark,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 8.5,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            _Radio(selected: selected),
          ],
        ),
      ),
    );
  }
}

class _SlotTile extends StatelessWidget {
  const _SlotTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFF4F8FF) : AppColors.white,
          borderRadius: BorderRadius.circular(11),
          border: Border.all(
            color: selected ? AppColors.navy : AppColors.border,
            width: selected ? 1.4 : 1.1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 16,
              color: selected ? AppColors.navy : AppColors.gray,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.navyDark,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 8.5,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray,
                    ),
                  ),
                ],
              ),
            ),
            _Radio(selected: selected),
          ],
        ),
      ),
    );
  }
}

class _Radio extends StatelessWidget {
  const _Radio({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        color: selected ? AppColors.navy : AppColors.white,
        shape: BoxShape.circle,
        border: Border.all(
          color: selected ? AppColors.navy : AppColors.border,
          width: 1.4,
        ),
      ),
      child: selected
          ? const Center(
              child: Icon(Icons.circle, size: 5, color: Colors.white),
            )
          : null,
    );
  }
}

class _PhotoBox extends StatelessWidget {
  const _PhotoBox({required this.attached, required this.onTap});

  final bool attached;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: attached ? AppColors.greenSoft : AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: attached ? AppColors.green : AppColors.border,
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: attached ? AppColors.white : AppColors.background,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                attached ? Icons.image_rounded : Icons.add_a_photo_outlined,
                size: 18,
                color: attached ? AppColors.green : AppColors.gray,
              ),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    attached ? 'foto_ac_indoor.jpg' : 'Tambah foto / video',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: attached ? AppColors.green : AppColors.navyDark,
                    ),
                  ),
                  Text(
                    attached
                        ? '1 file terunggah (1.2 MB) • ketuk untuk hapus'
                        : 'Format JPG, PNG, atau MP4',
                    style: TextStyle(
                      fontSize: 8.5,
                      fontWeight: FontWeight.w500,
                      color: attached ? AppColors.green : AppColors.gray,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              attached ? Icons.check_circle_rounded : Icons.upload_rounded,
              size: 18,
              color: attached ? AppColors.green : AppColors.grayLight,
            ),
          ],
        ),
      ),
    );
  }
}

class _GuaranteeRow extends StatelessWidget {
  const _GuaranteeRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: AppColors.greenSoft,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 14, color: AppColors.green),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  color: AppColors.navyDark,
                ),
              ),
              const SizedBox(height: 1),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 8.5,
                  height: 1.45,
                  fontWeight: FontWeight.w500,
                  color: AppColors.gray,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Layar 10 — Klaim Garansi Berhasil Diajukan.
class WarrantySuccessScreen extends StatelessWidget {
  const WarrantySuccessScreen({super.key, required this.order});

  final PastOrder order;

  static const _ticket = 'CLM-20251225-G01';

  void _copyTicket(BuildContext context) {
    Clipboard.setData(const ClipboardData(text: '#$_ticket'));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Nomor tiket garansi tersalin.'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.navyDark,
          duration: Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final technician = MockData.technicians.first;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            FlowHeader(
              title: 'Status Klaim Garansi',
              subtitle: 'Tiket #$_ticket',
              onBack: () =>
                  Navigator.of(context).popUntil((route) => route.isFirst),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 2, 16, 18),
                children: [
                  AppCard(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Container(
                          width: 62,
                          height: 62,
                          decoration: BoxDecoration(
                            color: AppColors.greenSoft,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.green.withValues(alpha: 0.22),
                              width: 2,
                            ),
                          ),
                          child: Center(
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: const BoxDecoration(
                                color: AppColors.green,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.check_rounded,
                                size: 26,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Klaim Garansi Berhasil Diajukan!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: AppColors.navyDark,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 3),
                        const Text(
                          'Mitra teknisi dikonfirmasi dan diprioritaskan tiba '
                          'ke lokasi Anda.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 9.5,
                            height: 1.5,
                            fontWeight: FontWeight.w500,
                            color: AppColors.gray,
                          ),
                        ),
                        const SizedBox(height: 10),
                        GestureDetector(
                          onTap: () => _copyTicket(context),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.background,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  'Nomor Tiket Klaim',
                                  style: TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.gray,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Text(
                                  '#$_ticket',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.navyDark,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Icon(
                                  Icons.copy_rounded,
                                  size: 13,
                                  color: AppColors.navy,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          '100% Bebas Biaya (Rp 0)',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: AppColors.green,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  AppCard(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.bolt_rounded,
                              size: 16,
                              color: AppColors.orange,
                            ),
                            SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                'Jadwal Prioritas Garansi',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.navyDark,
                                ),
                              ),
                            ),
                            StatusPill(
                              label: 'Express Response',
                              color: AppColors.orange,
                              background: Color(0xFFFFEDE7),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const _InfoRow(
                          icon: Icons.calendar_today_rounded,
                          label: 'Hari & Tanggal',
                          value: 'Hari ini, 25 Nov 2025',
                        ),
                        const _InfoRow(
                          icon: Icons.alarm_rounded,
                          label: 'Estimasi Kedatangan',
                          value: '14.30 – 16.00 WIB',
                          note:
                              'Teknisi mengontak via WA/Telepon 15 menit '
                              'sebelum sampai.',
                        ),
                        _InfoRow(
                          icon: Icons.location_on_rounded,
                          label: 'Alamat Kunjungan',
                          value: state.address,
                          note:
                              'Patokan: Pagar hitam depan Apotek Kimia '
                              'Farma',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  AppCard(
                    padding: const EdgeInsets.all(11),
                    child: Column(
                      children: [
                        TechnicianRow(
                          technician: technician,
                          showDistance: false,
                          avatarSize: 42,
                          trailing: const StatusPill(label: 'Terverifikasi'),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: SoftButton(
                                label: 'Telepon Mitra',
                                icon: Icons.call_outlined,
                                height: 36,
                                onPressed: () {
                                  ScaffoldMessenger.of(context)
                                    ..hideCurrentSnackBar()
                                    ..showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Menghubungi teknisi (demo)...',
                                        ),
                                        behavior: SnackBarBehavior.floating,
                                        backgroundColor: AppColors.navyDark,
                                      ),
                                    );
                                },
                              ),
                            ),
                            const SizedBox(width: 7),
                            Expanded(
                              child: BottomCta(
                                label: 'Chat Teknisi',
                                icon: Icons.chat_bubble_outline_rounded,
                                height: 36,
                                color: AppColors.navy,
                                onPressed: () => Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) =>
                                        ChatScreen(technician: technician),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  AppCard(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Rincian Unit & Servis Garansi',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: AppColors.navyDark,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const _DetailLine(
                          icon: Icons.ac_unit_rounded,
                          label: 'Perangkat',
                          value: 'AC Split Inverter 1 PK',
                        ),
                        const _DetailLine(
                          icon: Icons.report_problem_outlined,
                          label: 'Gejala Keluhan',
                          value: 'Kurang Dingin / Hembusan Hangat',
                        ),
                        const _DetailLine(
                          icon: Icons.verified_user_outlined,
                          label: 'Masa Garansi',
                          value: 'Aktif s.d. 25 Des 2025',
                        ),
                        const _DetailLine(
                          icon: Icons.payments_outlined,
                          label: 'Biaya Perbaikan',
                          value: 'Rp 0 (Gratis)',
                          valueColor: AppColors.green,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  AppCard(
                    color: AppColors.blueSoft,
                    borderColor: const Color(0xFFD7E4FB),
                    shadow: false,
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.task_alt_rounded,
                              size: 15,
                              color: AppColors.navy,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'Hal yang Perlu Disiapkan',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: AppColors.navyDark,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        _PrepareRow(
                          index: 1,
                          title: 'Aksesibilitas Unit',
                          body:
                              'Pastikan unit indoor/outdoor dan remote '
                              'dapat dijangkau teknisi dengan aman.',
                        ),
                        _PrepareRow(
                          index: 2,
                          title: 'Tunjukkan Kode Klaim',
                          body:
                              'Tunjukkan kode tiket #$_ticket kepada '
                              'teknisi saat validasi tiba.',
                        ),
                        _PrepareRow(
                          index: 3,
                          title: 'Uji Suhu Bersama',
                          body:
                              'Cek dingin dan performa unit bersama teknisi '
                              'sebelum menandatangani berita acara.',
                        ),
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BottomCta(
              label: 'Lacak Kunjungan Teknisi',
              icon: Icons.explore_outlined,
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => WarrantyTrackingScreen(order: order),
                ),
              ),
            ),
            const SizedBox(height: 7),
            SoftButton(
              label: 'Kembali ke Beranda',
              icon: Icons.home_outlined,
              height: 40,
              onPressed: () {
                state.setTab(0);
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.note,
  });

  final IconData icon;
  final String label;
  final String value;
  final String? note;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 14, color: AppColors.navy),
          const SizedBox(width: 7),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 8.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.gray,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.navyDark,
                  ),
                ),
                if (note != null) ...[
                  const SizedBox(height: 1),
                  Text(
                    note!,
                    style: const TextStyle(
                      fontSize: 8.5,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  const _DetailLine({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 13, color: AppColors.gray),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 9.5,
                fontWeight: FontWeight.w500,
                color: AppColors.gray,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w700,
              color: valueColor ?? AppColors.navyDark,
            ),
          ),
        ],
      ),
    );
  }
}

class _PrepareRow extends StatelessWidget {
  const _PrepareRow({
    required this.index,
    required this.title,
    required this.body,
  });

  final int index;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 17,
            height: 17,
            decoration: const BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '$index',
                style: const TextStyle(
                  fontSize: 8.5,
                  fontWeight: FontWeight.w800,
                  color: AppColors.navy,
                  fontFamily: AppTheme.fontFamily,
                ),
              ),
            ),
          ),
          const SizedBox(width: 7),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyDark,
                  ),
                ),
                Text(
                  body,
                  style: const TextStyle(
                    fontSize: 8.5,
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

/// Layar 11 — Lacak Teknisi Kunjungan Garansi.
class WarrantyTrackingScreen extends StatelessWidget {
  const WarrantyTrackingScreen({super.key, required this.order});

  final PastOrder order;

  static const _stages = <({String title, String sub, String time, bool done})>[
    (
      title: 'Tiket Klaim Diverifikasi',
      sub: 'Garansi aktif terkonfirmasi sistem bebas biaya tambahan.',
      time: '14.05 WIB',
      done: true,
    ),
    (
      title: 'Teknisi Berangkat ke Lokasi',
      sub: 'Mitra membawa kelengkapan uji pendinginan & suku cadang.',
      time: '14.20 WIB',
      done: true,
    ),
    (
      title: 'Teknisi Dalam Perjalanan',
      sub: 'Sedang melintasi area Jl. Pahlawan menuju alamat Anda.',
      time: 'Tiba ~12 mnt',
      done: false,
    ),
    (
      title: 'Validasi Unit & Pengecekan Suhu AC',
      sub: 'Pemeriksaan evaporator, kebocoran freon, & kompresor.',
      time: '',
      done: false,
    ),
    (
      title: 'Perbaikan Ulang & Berita Acara',
      sub: 'Surat penyelesaian garansi tanpa pungutan biaya apa pun.',
      time: 'Rp 0',
      done: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final technician = MockData.technicians.first;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const FlowHeader(
              title: 'Lacak Teknisi Garansi',
              subtitle: 'Kunjungan Klaim Garansi • Rp 0',
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  SizedBox(
                    height: 250,
                    child: Stack(
                      children: [
                        const Positioned.fill(
                          child: MapSketch(
                            height: 250,
                            progress: 0.62,
                            radius: 0,
                          ),
                        ),
                        Positioned(
                          left: 12,
                          top: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 5,
                            ),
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
                            child: const Row(
                              children: [
                                Icon(
                                  Icons.bolt_rounded,
                                  size: 12,
                                  color: AppColors.orange,
                                ),
                                SizedBox(width: 3),
                                Text(
                                  'Prioritas Express',
                                  style: TextStyle(
                                    fontSize: 8.5,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.navyDark,
                                  ),
                                ),
                              ],
                            ),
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
                                  width: 34,
                                  height: 34,
                                  decoration: BoxDecoration(
                                    color: AppColors.orange.withValues(
                                      alpha: 0.12,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(
                                    Icons.two_wheeler_rounded,
                                    size: 18,
                                    color: AppColors.orange,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Tiba dalam ~12 Menit',
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w800,
                                          color: AppColors.navyDark,
                                        ),
                                      ),
                                      Text(
                                        'Estimasi pukul 14.42 WIB • Jarak '
                                        '1.8 km lagi',
                                        style: TextStyle(
                                          fontSize: 8.5,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.gray,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const StatusPill(
                                  label: 'Lancar',
                                  color: AppColors.green,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppCard(
                          padding: const EdgeInsets.all(11),
                          child: Column(
                            children: [
                              TechnicianRow(
                                technician: technician,
                                showDistance: false,
                                avatarSize: 42,
                                trailing: const StatusPill(
                                  label: 'Mitra Senior',
                                  color: AppColors.navy,
                                  background: AppColors.blueSoft,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.all(8),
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
                                        'Honda Vario Hitam • AA 4821 BG • '
                                        'Membawa manifold gauge & suku '
                                        'cadang kompresor AC resmi.',
                                        style: TextStyle(
                                          fontSize: 8.5,
                                          height: 1.4,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.gray,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Expanded(
                                    child: SoftButton(
                                      label: 'Telepon',
                                      icon: Icons.call_outlined,
                                      height: 36,
                                      onPressed: () {},
                                    ),
                                  ),
                                  const SizedBox(width: 7),
                                  Expanded(
                                    child: SoftButton(
                                      label: 'Kirim Pesan',
                                      icon: Icons.chat_bubble_outline_rounded,
                                      height: 36,
                                      background: AppColors.navy,
                                      foreground: AppColors.white,
                                      onPressed: () => Navigator.of(context)
                                          .push(
                                            MaterialPageRoute<void>(
                                              builder: (_) => ChatScreen(
                                                technician: technician,
                                              ),
                                            ),
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        AppCard(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      'Tahapan Klaim & Pengerjaan',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.navyDark,
                                      ),
                                    ),
                                  ),
                                  StatusPill(
                                    label: '3 dari 5 Tahap',
                                    color: AppColors.navy,
                                    background: AppColors.blueSoft,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 9),
                              for (var i = 0; i < _stages.length; i++)
                                _StageRow(
                                  stage: _stages[i],
                                  active: i == 2,
                                  showLine: i < _stages.length - 1,
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        AppCard(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Detail Unit & Alamat Klaim',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.navyDark,
                                ),
                              ),
                              const SizedBox(height: 7),
                              const _DetailLine(
                                icon: Icons.ac_unit_rounded,
                                label: 'Perangkat',
                                value: 'AC Split Inverter 1 PK',
                              ),
                              const _DetailLine(
                                icon: Icons.receipt_long_outlined,
                                label: 'ID Servis',
                                value: '#SRV-20251125-001',
                              ),
                              const _DetailLine(
                                icon: Icons.report_problem_outlined,
                                label: 'Keluhan',
                                value: 'Kurang Dingin',
                              ),
                              _DetailLine(
                                icon: Icons.location_on_rounded,
                                label: 'Alamat',
                                value: state.address,
                              ),
                              const Divider(
                                height: 14,
                                color: AppColors.border,
                              ),
                              const Row(
                                children: [
                                  Icon(
                                    Icons.shield_rounded,
                                    size: 15,
                                    color: AppColors.green,
                                  ),
                                  SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      'Total Biaya Servis & Part: Rp 0 '
                                      '(Garansi 100%)',
                                      style: TextStyle(
                                        fontSize: 9.5,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.green,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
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
      ),
      bottomNavigationBar: BottomActionBar(
        child: BottomCta(
          label: 'Chat Teknisi Sekarang',
          icon: Icons.chat_bubble_outline_rounded,
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => ChatScreen(technician: technician),
            ),
          ),
        ),
      ),
    );
  }
}

class _StageRow extends StatelessWidget {
  const _StageRow({
    required this.stage,
    required this.active,
    required this.showLine,
  });

  final ({String title, String sub, String time, bool done}) stage;
  final bool active;
  final bool showLine;

  @override
  Widget build(BuildContext context) {
    final Color color = stage.done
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
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: stage.done
                      ? AppColors.green
                      : active
                      ? const Color(0xFFFFEDE7)
                      : AppColors.background,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: stage.done ? AppColors.green : color,
                    width: 1.4,
                  ),
                ),
                child: Icon(
                  stage.done
                      ? Icons.check_rounded
                      : active
                      ? Icons.near_me_rounded
                      : Icons.circle_outlined,
                  size: stage.done ? 12 : 10,
                  color: stage.done ? Colors.white : color,
                ),
              ),
              if (showLine)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 2),
                    color: stage.done ? AppColors.green : AppColors.border,
                  ),
                ),
            ],
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          stage.title,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            color: active
                                ? AppColors.orange
                                : AppColors.navyDark,
                          ),
                        ),
                      ),
                      if (stage.time.isNotEmpty)
                        Text(
                          stage.time,
                          style: TextStyle(
                            fontSize: 8.5,
                            fontWeight: FontWeight.w700,
                            color: active ? AppColors.orange : AppColors.gray,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 1),
                  Text(
                    stage.sub,
                    style: const TextStyle(
                      fontSize: 8.5,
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
