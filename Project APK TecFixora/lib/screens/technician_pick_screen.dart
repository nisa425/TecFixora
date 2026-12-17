import 'package:flutter/material.dart';

import '../app_scope.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../utils/contact.dart';
import '../widgets/address_picker.dart';
import '../widgets/app_card.dart';
import '../widgets/flow_ui.dart';
import '../widgets/map_sketch.dart';
import '../widgets/technician_profile_sheet.dart';
import '../widgets/technician_result_card.dart';
import 'chat_screen.dart';
import 'schedule_screen.dart';

/// Layar 02b - Pilih Teknisi Terdekat untuk kategori yang dipilih.
class TechnicianPickScreen extends StatefulWidget {
  const TechnicianPickScreen({super.key});

  @override
  State<TechnicianPickScreen> createState() => _TechnicianPickScreenState();
}

class _TechnicianPickScreenState extends State<TechnicianPickScreen> {
  final TextEditingController _search = TextEditingController();

  /// 0 = semua, 1 = rating 4.8+, 2 = terdekat (<2 km).
  int _filter = 0;
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<Technician> _visibleTechnicians(String categoryId) {
    var list = MockData.searchTechnicians(_query, categoryId: categoryId);
    if (_filter == 1) {
      list = list.where((tech) => tech.rating >= 4.8).toList()
        ..sort((a, b) {
          final byRating = b.rating.compareTo(a.rating);
          if (byRating != 0) return byRating;
          return a.distanceKm.compareTo(b.distanceKm);
        });
    } else if (_filter == 2) {
      list = list.where((tech) => tech.distanceKm < 2).toList()
        ..sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
    }
    return list;
  }

  void _chooseTechnician(Technician technician) {
    AppScope.of(context).selectTechnician(technician);
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const ScheduleScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final category = state.category ?? MockData.categories.first;
    final detail = MockData.detailFor(category);
    final allInCategory = MockData.techniciansForCategory(category.id);
    final technicians = _visibleTechnicians(category.id);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            FlowHeader(
              title: 'Pilih Teknisi ${detail.unitLabel}',
              subtitle: 'TecFixora Magelang',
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
                  _SearchField(
                    controller: _search,
                    onChanged: (value) => setState(() => _query = value),
                    onClear: () {
                      _search.clear();
                      setState(() => _query = '');
                    },
                  ),
                  const SizedBox(height: 10),
                  _FilterRow(
                    total: allInCategory.length,
                    filter: _filter,
                    onFilter: (value) => setState(() => _filter = value),
                  ),
                  const SizedBox(height: 10),
                  _MapCard(count: technicians.length),
                  const SizedBox(height: 12),
                  _EscrowNote(detail: detail),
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
                        'Urut: ${_filterLabel(_filter)}',
                        style: const TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.gray,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (technicians.isEmpty)
                    _EmptyResult(
                      hasQuery: _query.trim().isNotEmpty || _filter != 0,
                      categoryLabel: category.label,
                      onReset: () {
                        _search.clear();
                        setState(() {
                          _query = '';
                          _filter = 0;
                        });
                      },
                    )
                  else
                    for (var i = 0; i < technicians.length; i++) ...[
                      TechnicianResultCard(
                        technician: technicians[i],
                        skills: technicians[i].skills.take(3).toList(),
                        badge: _badgeFor(
                          technicians[i],
                          technicians,
                          detail,
                        ),
                        price: category.basePrice,
                        selected: state.technician?.id == technicians[i].id,
                        onProfile: () => showTechnicianProfile(
                          context,
                          technicians[i],
                          categoryLabel: category.label,
                          onChoose: () => _chooseTechnician(technicians[i]),
                        ),
                        onChat: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                ChatScreen(technician: technicians[i]),
                          ),
                        ),
                        onChoose: () => _chooseTechnician(technicians[i]),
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
                              text: 'Hubungi CS 24 Jam >',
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

  static String _filterLabel(int filter) => switch (filter) {
    1 => 'Rating 4.8+',
    2 => 'Terdekat (<2 km)',
    _ => 'Terdekat',
  };

  static TechnicianBadge _badgeFor(
    Technician technician,
    List<Technician> list,
    CategoryDetail detail,
  ) {
    final nearest = list.reduce(
      (a, b) => a.distanceKm <= b.distanceKm ? a : b,
    );
    final topRated = list.reduce((a, b) => a.rating >= b.rating ? a : b);
    if (technician.id == nearest.id) {
      return (
        label: 'Paling Cepat Tiba (±${(technician.distanceKm * 8).round()} mnt)',
        color: AppColors.orange,
        background: const Color(0xFFFFF1EA),
      );
    }
    if (technician.id == topRated.id) {
      return (
        label: 'Rating Tertinggi (Top Rated)',
        color: const Color(0xFFB7791F),
        background: const Color(0xFFFFF6E0),
      );
    }
    return (
      label: 'Spesialis ${detail.unitLabel}',
      color: AppColors.navy,
      background: AppColors.blueSoft,
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          const Icon(Icons.search_rounded, size: 18, color: AppColors.gray),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              textInputAction: TextInputAction.search,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.navyDark,
              ),
              decoration: const InputDecoration(
                isDense: true,
                border: InputBorder.none,
                filled: false,
                contentPadding: EdgeInsets.zero,
                hintText: 'Cari nama atau keahlian teknisi di kategori ini...',
                hintStyle: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.grayLight,
                ),
              ),
            ),
          ),
          if (controller.text.isNotEmpty)
            GestureDetector(
              onTap: onClear,
              child: const Padding(
                padding: EdgeInsets.only(left: 6),
                child: Icon(
                  Icons.close_rounded,
                  size: 17,
                  color: AppColors.gray,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _EmptyResult extends StatelessWidget {
  const _EmptyResult({
    required this.hasQuery,
    required this.categoryLabel,
    required this.onReset,
  });

  final bool hasQuery;
  final String categoryLabel;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
      child: Column(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: const BoxDecoration(
              color: AppColors.blueSoft,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.search_off_rounded,
              size: 23,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            hasQuery
                ? 'Belum ada teknisi yang cocok di kategori $categoryLabel.'
                : 'Belum ada teknisi untuk kategori $categoryLabel.',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              height: 1.45,
              fontWeight: FontWeight.w700,
              color: AppColors.navyDark,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Coba kata kunci lain, atau cari teknisi dari beranda untuk '
            'semua kategori layanan.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 10.5,
              height: 1.45,
              fontWeight: FontWeight.w500,
              color: AppColors.gray,
            ),
          ),
          if (hasQuery) ...[
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: onReset,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.navy,
                side: const BorderSide(color: AppColors.border),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Reset pencarian',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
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
    required this.filter,
    required this.onFilter,
  });

  final int total;
  final int filter;
  final ValueChanged<int> onFilter;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _Chip(
            label: 'Semua ($total)',
            selected: filter == 0,
            onTap: () => onFilter(0),
          ),
          const SizedBox(width: 6),
          _Chip(
            label: 'Rating 4.8+',
            selected: filter == 1,
            onTap: () => onFilter(1),
          ),
          const SizedBox(width: 6),
          _Chip(
            label: 'Terdekat (<2 km)',
            selected: filter == 2,
            onTap: () => onFilter(2),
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
          const MapSketch(height: 140, progress: 0, radius: 0),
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
  const _EscrowNote({required this.detail});

  final CategoryDetail detail;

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
          Expanded(
            child: Text.rich(
              TextSpan(
                text: 'Garansi Pembayaran Escrow TecFixora\n',
                children: [
                  TextSpan(
                    text:
                        'Biaya ditahan aman oleh sistem sampai pekerjaan '
                        '${detail.unitLabel} selesai sesuai kepuasan Anda.',
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              style: const TextStyle(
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
