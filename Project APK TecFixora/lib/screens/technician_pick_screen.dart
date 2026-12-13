import 'package:flutter/material.dart';

import '../app_scope.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../utils/contact.dart';
import '../utils/format.dart';
import '../widgets/app_card.dart';
import '../widgets/address_picker.dart';
import '../widgets/flow_ui.dart';
import '../widgets/map_sketch.dart';
import '../widgets/technician_avatar.dart';
import 'chat_screen.dart';
import 'schedule_screen.dart';

/// Layar 02b — Pilih Teknisi Terdekat.
class TechnicianPickScreen extends StatefulWidget {
  const TechnicianPickScreen({super.key});

  @override
  State<TechnicianPickScreen> createState() => _TechnicianPickScreenState();
}

class _TechnicianPickScreenState extends State<TechnicianPickScreen> {
  int _sort = 0; // 0 = terdekat, 1 = rating, 2 = pengalaman

  /// Skill diturunkan dari kategori terpilih agar tidak selalu AC.
  static List<String> _skillsFor(Technician tech, CategoryDetail detail) => [
    'Spesialis ${detail.unitLabel}',
    tech.specialty,
    ...detail.extras.take(2),
  ];

  List<Technician> get _technicians {
    final list = [...MockData.technicians];
    if (_sort == 1) {
      list.sort((a, b) => b.rating.compareTo(a.rating));
    } else if (_sort == 2) {
      list.sort((a, b) => b.completedJobs.compareTo(a.completedJobs));
    } else {
      list.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final category = state.category ?? MockData.categories.first;
    final detail = MockData.detailFor(category);
    final technicians = _technicians;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            FlowHeader(
              title: 'Pilih Teknisi ${detail.unitLabel}',
              subtitle: 'OmahServis Magelang',
            ),
            const StepBar(current: 2),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                children: [
                  _AddressCard(
                    address: state.address,
                    complaint:
                        '${state.complaintLabel} (${state.unitCount} Unit)',
                  ),
                  const SizedBox(height: 12),
                  _FilterRow(
                    total: technicians.length,
                    sort: _sort,
                    onSort: (value) => setState(() => _sort = value),
                  ),
                  const SizedBox(height: 10),
                  _MapCard(count: technicians.length),
                  const SizedBox(height: 12),
                  const _EscrowNote(),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Rekomendasi Teknisi',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            color: AppColors.navyDark,
                          ),
                        ),
                      ),
                      const StatusPill(
                        label: 'Tersedia',
                        color: AppColors.navy,
                        background: AppColors.blueSoft,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Urut: ${_sortLabel(_sort)}',
                        style: const TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.gray,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  for (var i = 0; i < technicians.length; i++) ...[
                    _TechnicianCard(
                      technician: technicians[i],
                      skills: _skillsFor(technicians[i], detail),
                      badge: _badgeFor(i, detail),
                      price: category.basePrice,
                      selected: state.technician?.name == technicians[i].name,
                      onProfile: () => _showTechnicianProfile(
                        context,
                        technicians[i],
                        _skillsFor(technicians[i], detail),
                        detail,
                      ),
                      onChat: () {
                        state.selectTechnician(technicians[i]);
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                ChatScreen(technician: technicians[i]),
                          ),
                        );
                      },
                      onChoose: () {
                        state.selectTechnician(technicians[i]);
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const ScheduleScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                  ],
                  const SizedBox(height: 4),
                  Center(
                    child: TextButton(
                      onPressed: () =>
                          launchPhoneCall(context, MockData.customerCarePhone),
                      child: const Text.rich(
                        TextSpan(
                          text: 'Butuh bantuan darurat atau konsultasi teknisi?\n',
                          children: [
                            TextSpan(
                              text: 'Hubungi CS 24 Jam ↗',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: AppColors.navy,
                              ),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 10.5,
                          height: 1.6,
                          fontWeight: FontWeight.w500,
                          color: AppColors.gray,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _sortLabel(int sort) => switch (sort) {
    1 => 'Rating',
    2 => 'Pengalaman',
    _ => 'Terdekat',
  };

  static ({String label, Color color, Color background}) _badgeFor(
    int i,
    CategoryDetail detail,
  ) {
    return switch (i) {
      0 => (
        label: 'Paling Cepat Tiba (±10 mnt)',
        color: AppColors.orange,
        background: const Color(0xFFFFF1EA),
      ),
      1 => (
        label: 'Rating Tertinggi (Top Rated)',
        color: const Color(0xFFB7791F),
        background: const Color(0xFFFFF6E0),
      ),
      _ => (
        label: 'Spesialis ${detail.unitLabel} & Rumah Tangga',
        color: AppColors.navy,
        background: AppColors.blueSoft,
      ),
    };
  }
}

/// Profil singkat teknisi beserta keahlian dan tombol kontak.
Future<void> _showTechnicianProfile(
  BuildContext context,
  Technician technician,
  List<String> skills,
  CategoryDetail detail,
) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.white,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
    ),
    builder: (sheetContext) => SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                TechnicianAvatar(
                  photoAsset: technician.photoAsset,
                  size: 58,
                  showOnline: true,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              technician.name,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                                color: AppColors.navyDark,
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.verified_rounded,
                            size: 15,
                            color: AppColors.green,
                          ),
                        ],
                      ),
                      Text(
                        '${technician.specialty} • Spesialis '
                        '${detail.unitLabel}',
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w500,
                          color: AppColors.gray,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  _ProfileStat(value: '${technician.rating}', label: 'Rating'),
                  _ProfileStat(
                    value: '${technician.completedJobs}',
                    label: 'Selesai',
                  ),
                  _ProfileStat(value: technician.distanceLabel, label: 'Jarak'),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Keahlian',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                color: AppColors.navyDark,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final skill in skills)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.blueSoft,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      skill,
                      style: const TextStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.navy,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: const Color(0xFFF0FAF3),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFCFEBD8)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.shield_rounded, size: 16, color: AppColors.green),
                  SizedBox(width: 7),
                  Expanded(
                    child: Text(
                      'Pembayaran ditahan sistem escrow sampai pekerjaan '
                      'selesai sesuai kepuasan Anda.',
                      style: TextStyle(
                        fontSize: 9.5,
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
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(sheetContext).pop();
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => ChatScreen(technician: technician),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.chat_bubble_outline_rounded,
                      size: 16,
                    ),
                    label: const Text('Chat'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.navy,
                      side: const BorderSide(color: AppColors.border),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        fontFamily: AppTheme.fontFamily,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => launchPhoneCall(
                      sheetContext,
                      technician.phone ?? MockData.customerCarePhone,
                    ),
                    icon: const Icon(Icons.call_outlined, size: 16),
                    label: const Text('Telepon'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.navy,
                      foregroundColor: AppColors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        fontFamily: AppTheme.fontFamily,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: AppColors.navyDark,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w500,
              color: AppColors.gray,
            ),
          ),
        ],
      ),
    );
  }
}

class _AddressCard extends StatelessWidget {
  const _AddressCard({required this.address, required this.complaint});

  final String address;
  final String complaint;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: AppColors.greenSoft,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.location_on_rounded,
              size: 17,
              color: AppColors.green,
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  address,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text.rich(
                  TextSpan(
                    text: 'Kendala: ',
                    children: [
                      TextSpan(
                        text: complaint,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: AppColors.navy,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    height: 1.4,
                    fontWeight: FontWeight.w500,
                    color: AppColors.gray,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          TextButton(
            onPressed: () => showAddressPicker(context),
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: const Size(0, 26),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text(
              'Ubah',
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: AppColors.navy,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterRow extends StatelessWidget {
  const _FilterRow({
    required this.total,
    required this.sort,
    required this.onSort,
  });

  final int total;
  final int sort;
  final ValueChanged<int> onSort;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _Chip(
            label: 'Semua ($total)',
            selected: sort == 0,
            onTap: () => onSort(0),
          ),
          const SizedBox(width: 6),
          _Chip(
            label: 'Rating 4.8+',
            selected: sort == 1,
            onTap: () => onSort(1),
          ),
          const SizedBox(width: 6),
          _Chip(
            label: 'Terdekat (<2 km)',
            selected: sort == 2,
            onTap: () => onSort(2),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? AppColors.navy : AppColors.white,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected ? AppColors.navy : AppColors.border,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w700,
            color: selected ? AppColors.white : AppColors.gray,
            fontFamily: AppTheme.fontFamily,
          ),
        ),
      ),
    );
  }
}

class _MapCard extends StatelessWidget {
  const _MapCard({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          const MapSketch(height: 148, progress: 0, radius: 0),
          Positioned(
            left: 8,
            bottom: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.wifi_tethering_rounded,
                    size: 12,
                    color: AppColors.green,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '$count Teknisi Standby di Magelang',
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: AppColors.navyDark,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            right: 8,
            bottom: 8,
            child: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border),
              ),
              child: const Icon(
                Icons.my_location_rounded,
                size: 15,
                color: AppColors.navy,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EscrowNote extends StatelessWidget {
  const _EscrowNote();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: const Color(0xFFF0FAF3),
      borderColor: const Color(0xFFCFEBD8),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: const Color(0xFFCFEBD8)),
            ),
            child: const Icon(
              Icons.shield_rounded,
              size: 15,
              color: AppColors.green,
            ),
          ),
          const SizedBox(width: 9),
          const Expanded(
            child: Text.rich(
              TextSpan(
                text: 'Garansi Pembayaran Escrow OmahServis\n',
                children: [
                  TextSpan(
                    text:
                        'Biaya ditahan aman oleh sistem sampai pengerjaan AC '
                        'dingin dan bersih sesuai kepuasan Anda.',
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              style: TextStyle(
                fontSize: 10,
                height: 1.5,
                fontWeight: FontWeight.w800,
                color: AppColors.navyDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TechnicianCard extends StatelessWidget {
  const _TechnicianCard({
    required this.technician,
    required this.skills,
    required this.badge,
    required this.price,
    required this.selected,
    required this.onProfile,
    required this.onChat,
    required this.onChoose,
  });

  final Technician technician;
  final List<String> skills;
  final ({String label, Color color, Color background}) badge;
  final int price;
  final bool selected;
  final VoidCallback onProfile;
  final VoidCallback onChat;
  final VoidCallback onChoose;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      borderColor: selected ? AppColors.navy : AppColors.border,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: badge.background,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Text(
                  badge.label,
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    color: badge.color,
                  ),
                ),
              ),
              const Spacer(),
              const Icon(Icons.circle, size: 6, color: AppColors.green),
              const SizedBox(width: 4),
              const Text(
                'Standby',
                style: TextStyle(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TechnicianAvatar(
                photoAsset: technician.photoAsset,
                size: 52,
                showOnline: true,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            technician.name
                                .replaceFirst('Pak ', '')
                                .replaceFirst('Ibu ', ''),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: AppColors.navyDark,
                            ),
                          ),
                        ),
                        const SizedBox(width: 3),
                        const Icon(
                          Icons.verified_rounded,
                          size: 13,
                          color: AppColors.green,
                        ),
                      ],
                    ),
                    Text(
                      '${technician.specialty} • ${technician.completedJobs} '
                      'Pengerjaan',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: AppColors.gray,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          size: 13,
                          color: AppColors.star,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          '${technician.rating} (${technician.reviewLabel})',
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: AppColors.navyDark,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.near_me_rounded,
                          size: 11,
                          color: AppColors.grayLight,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          '${technician.distanceLabel} '
                          '(±${(technician.distanceKm * 8).round()} mnt)',
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: AppColors.gray,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          Wrap(
            spacing: 5,
            runSpacing: 5,
            children: [
              for (final skill in skills)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(7),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Text(
                    skill,
                    style: const TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      color: AppColors.gray,
                    ),
                  ),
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
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Biaya Cek & Transport',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w500,
                          color: AppColors.gray,
                        ),
                      ),
                      Text(
                        rupiah(10000),
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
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
                      'Estimasi Jasa Servis',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w500,
                        color: AppColors.gray,
                      ),
                    ),
                    Text(
                      'Mulai ${rupiah(price)}',
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: AppColors.navyDark,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 9),
          Row(
            children: [
              _IconAction(icon: Icons.person_outline_rounded, onTap: onProfile),
              const SizedBox(width: 6),
              Expanded(
                child: _OutlineAction(
                  icon: Icons.chat_bubble_outline_rounded,
                  label: 'Chat',
                  onTap: onChat,
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                flex: 2,
                child: SizedBox(
                  height: 40,
                  child: FilledButton(
                    onPressed: onChoose,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.orange,
                      foregroundColor: AppColors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        fontFamily: AppTheme.fontFamily,
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            'Pilih & Pesan',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.arrow_forward_rounded, size: 15),
                      ],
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

class _IconAction extends StatelessWidget {
  const _IconAction({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(11),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(11),
        child: Container(
          width: 42,
          height: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(11),
            border: Border.all(color: AppColors.border),
          ),
          child: Icon(icon, size: 18, color: AppColors.navy),
        ),
      ),
    );
  }
}

class _OutlineAction extends StatelessWidget {
  const _OutlineAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: OutlinedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 15),
        label: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.navy,
          side: const BorderSide(color: AppColors.border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(11),
          ),
          textStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            fontFamily: AppTheme.fontFamily,
          ),
        ),
      ),
    );
  }
}
