import 'package:flutter/material.dart';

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
import '../widgets/technician_avatar.dart';
import 'schedule_screen.dart';
import 'technician_pick_screen.dart';

/// Layar 01b - Pilih Layanan & Lokasi.
class CategoryScreen extends StatefulWidget {
  const CategoryScreen({
    super.key,
    this.initialCategory,
    this.technicianPreselected = false,
  });

  final ServiceCategory? initialCategory;

  /// True bila pengguna masuk dari hasil pencarian teknisi: teknisi sudah
  /// terpilih dan kategori awal mengikuti keahliannya.
  final bool technicianPreselected;

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  late final TextEditingController _note;
  final TextEditingController _search = TextEditingController();
  String _query = '';
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    final state = AppScope.of(context);
    _note = TextEditingController(text: state.note);
  }

  @override
  void dispose() {
    _note.dispose();
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final selected = state.category ?? widget.initialCategory;
    final selectedDetail = MockData.detailFor(selected);
    final selectedTechnician = widget.technicianPreselected
        ? state.technician
        : null;
    final standbyCount = selected == null
        ? 0
        : MockData.techniciansForCategory(selected.id).length;
    final categories = MockData.categories.where((c) {
      final q = _query.toLowerCase();
      return q.isEmpty ||
          c.label.toLowerCase().contains(q) ||
          c.subtitle.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const FlowHeader(
              title: 'Pilih Layanan & Lokasi',
              subtitle: 'TecFixora Magelang',
            ),
            const StepBar(current: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 18),
                children: [
                  _AddressCard(address: state.address),
                  if (selectedTechnician != null) ...[
                    const SizedBox(height: 10),
                    _SelectedTechnicianCard(
                      technician: selectedTechnician,
                      categoryLabel: selected?.label ?? 'Layanan',
                    ),
                  ],
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Kategori Elektronik / Perangkat',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            color: AppColors.navyDark,
                          ),
                        ),
                      ),
                      Text(
                        'Pilih salah satu',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: AppColors.gray.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 9),
                  _SearchField(
                    controller: _search,
                    onChanged: (v) => setState(() => _query = v),
                  ),
                  const SizedBox(height: 12),
                  _CategoryGrid(
                    categories: categories,
                    selectedId: selected?.id,
                    onSelect: (category) => state.selectCategory(
                      category,
                      keepTechnician: widget.technicianPreselected,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _ComplaintCard(
                    categoryLabel: selected?.label ?? 'Servis',
                    issueOptions: selectedDetail.extras,
                    issues: state.issues,
                    onToggle: state.toggleIssue,
                    noteController: _note,
                    onNoteChanged: state.setNote,
                  ),
                  const SizedBox(height: 12),
                  const _TrustNote(),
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
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: AppColors.green,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                const Text(
                  'Layanan dipilih:',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.gray,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  selected?.label ?? '-',
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyDark,
                  ),
                ),
                const Spacer(),
                Text(
                  '$standbyCount Teknisi Standby',
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.navy,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            BottomCta(
              label: selectedTechnician != null
                  ? 'Lanjut Atur Jadwal'
                  : 'Lanjut Cari Teknisi Terdekat',
              icon: Icons.arrow_forward_rounded,
              onPressed: () {
                if (state.category == null) {
                  state.selectCategory(
                    widget.initialCategory ?? MockData.categories.first,
                    keepTechnician: widget.technicianPreselected,
                  );
                }
                final tech = widget.technicianPreselected
                    ? state.technician
                    : null;
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => tech != null
                        ? const ScheduleScreen()
                        : const TechnicianPickScreen(),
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

class _AddressCard extends StatelessWidget {
  const _AddressCard({required this.address});

  final String address;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: AppColors.greenSoft,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: const Icon(
                  Icons.location_on_rounded,
                  size: 13,
                  color: AppColors.green,
                ),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Alamat Kunjungan Teknisi',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyDark,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => showAddressPicker(context),
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(0, 28),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'Ubah Lokasi',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.navy,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 4),
                child: Icon(Icons.circle, size: 6, color: AppColors.green),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      address,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: AppColors.navyDark,
                      ),
                    ),
                    const SizedBox(height: 1),
                    const Text(
                      'Rumah cat putih pagar hitam • Kota Magelang, Jawa Tengah',
                      style: TextStyle(
                        fontSize: 10,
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
          const SizedBox(height: 10),
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: const MapSketch(height: 118, progress: 0),
              ),
              Positioned(
                right: 8,
                bottom: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        size: 12,
                        color: AppColors.orange,
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Atur Pin Point',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: AppColors.navyDark,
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

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller, required this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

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
          const Icon(Icons.search_rounded, size: 17, color: AppColors.gray),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.navyDark,
              ),
              decoration: const InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: 'Cari jenis perangkat (misal: AC, Mesin Cuci...)',
                hintStyle: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                  color: AppColors.grayLight,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryGrid extends StatelessWidget {
  const _CategoryGrid({
    required this.categories,
    required this.selectedId,
    required this.onSelect,
  });

  final List<ServiceCategory> categories;
  final String? selectedId;
  final ValueChanged<ServiceCategory> onSelect;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 1.28,
      children: [
        for (final category in categories)
          _CategoryTile(
            category: category,
            selected: category.id == selectedId,
            onTap: () => onSelect(category),
          ),
      ],
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.category,
    required this.selected,
    required this.onTap,
  });

  final ServiceCategory category;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? const Color(0xFFF4F8FF) : AppColors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected ? AppColors.navy : AppColors.border,
              width: selected ? 1.8 : 1,
            ),
          ),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.blueSoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(category.icon, size: 20, color: AppColors.navy),
                  ),
                  const Spacer(),
                  Text(
                    category.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                      color: AppColors.navyDark,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    category.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10,
                      height: 1.35,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray,
                    ),
                  ),
                ],
              ),
              if (selected)
                const Positioned(
                  top: 0,
                  right: 0,
                  child: Icon(
                    Icons.check_circle_rounded,
                    size: 18,
                    color: AppColors.navy,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ComplaintCard extends StatelessWidget {
  const _ComplaintCard({
    required this.categoryLabel,
    required this.issueOptions,
    required this.issues,
    required this.onToggle,
    required this.noteController,
    required this.onNoteChanged,
  });

  final String categoryLabel;
  final List<String> issueOptions;
  final Set<String> issues;
  final ValueChanged<String> onToggle;
  final TextEditingController noteController;
  final ValueChanged<String> onNoteChanged;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Detail Keluhan ($categoryLabel)',
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyDark,
                  ),
                ),
              ),
              const Text(
                '•  Opsional',
                style: TextStyle(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w500,
                  color: AppColors.grayLight,
                ),
              ),
              const Spacer(),
              const Text(
                'Bisa pilih >1',
                style: TextStyle(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.navy,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final issue in issueOptions)
                _IssueChip(
                  label: issue,
                  selected: issues.contains(issue),
                  onTap: () => onToggle(issue),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: TextField(
              controller: noteController,
              onChanged: onNoteChanged,
              maxLines: 3,
              minLines: 2,
              style: const TextStyle(
                fontSize: 11.5,
                height: 1.45,
                fontWeight: FontWeight.w500,
                color: AppColors.navyDark,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText:
                    'Tulis catatan kendala untuk teknisi (misal: bunyi kasar '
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
    );
  }
}

class _IssueChip extends StatelessWidget {
  const _IssueChip({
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
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? AppColors.navy : AppColors.white,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected ? AppColors.navy : AppColors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (selected) ...[
              const Icon(Icons.check_rounded, size: 11, color: AppColors.white),
              const SizedBox(width: 3),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                color: selected ? AppColors.white : AppColors.gray,
                fontFamily: AppTheme.fontFamily,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SelectedTechnicianCard extends StatelessWidget {
  const _SelectedTechnicianCard({
    required this.technician,
    required this.categoryLabel,
  });

  final Technician technician;
  final String categoryLabel;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      borderColor: AppColors.navy,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.lock_rounded,
                size: 13,
                color: AppColors.navy,
              ),
              const SizedBox(width: 5),
              const Expanded(
                child: Text(
                  'Teknisi Terpilih',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyDark,
                  ),
                ),
              ),
              StatusPill(
                label: categoryLabel,
                color: AppColors.navy,
                background: AppColors.blueSoft,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              TechnicianAvatar(
                photoAsset: technician.photoAsset,
                size: 44,
                showOnline: true,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      technician.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: AppColors.navyDark,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${technician.specialty} - ${technician.distanceLabel}',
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
                          '${technician.rating} '
                          '(${technician.reviewLabel} ulasan)',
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
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Pilih layanan & lokasi kunjungan, lalu atur jadwal teknisi ini. '
            'Bila layanan yang dipilih di luar keahliannya, kamu bisa memilih '
            'teknisi lain.',
            style: TextStyle(
              fontSize: 9.5,
              height: 1.45,
              fontWeight: FontWeight.w500,
              color: AppColors.gray,
            ),
          ),
        ],
      ),
    );
  }
}

class _TrustNote extends StatelessWidget {
  const _TrustNote();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: AppColors.greenSoft,
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Icon(
              Icons.verified_user_rounded,
              size: 14,
              color: AppColors.green,
            ),
          ),
          const SizedBox(width: 9),
          const Expanded(
            child: Text.rich(
              TextSpan(
                text: 'Semua teknisi mitra ',
                children: [
                  TextSpan(
                    text: 'TecFixora',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                  TextSpan(
                    text:
                        ' telah diverifikasi kartu identitas dan tersertifikasi '
                        'resmi.',
                  ),
                ],
              ),
              style: TextStyle(
                fontSize: 10,
                height: 1.45,
                fontWeight: FontWeight.w500,
                color: AppColors.gray,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
