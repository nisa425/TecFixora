import 'package:flutter/material.dart';

import '../app_scope.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../theme/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/flow_ui.dart';
import '../widgets/technician_profile_sheet.dart';
import '../widgets/technician_result_card.dart';
import 'category_screen.dart';
import 'chat_screen.dart';

/// Layar pencarian teknisi lintas kategori.
///
/// Pengguna bisa mengetik nama teknisi, jenis layanan, atau keluhan
/// (mis. "servis pompa listrik") lalu melihat teknisi yang relevan.
class TechnicianSearchScreen extends StatefulWidget {
  const TechnicianSearchScreen({super.key, this.initialQuery = ''});

  final String initialQuery;

  @override
  State<TechnicianSearchScreen> createState() => _TechnicianSearchScreenState();
}

class _TechnicianSearchScreenState extends State<TechnicianSearchScreen> {
  late final TextEditingController _search;
  late String _query;

  @override
  void initState() {
    super.initState();
    _query = widget.initialQuery;
    _search = TextEditingController(text: widget.initialQuery);
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _applySuggestion(String value) {
    _search.value = TextEditingValue(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
    );
    setState(() => _query = value);
  }

  void _clear() {
    _search.clear();
    setState(() => _query = '');
  }

  void _chooseTechnician(Technician technician) {
    final state = AppScope.of(context);
    state.startBookingWithTechnician(technician);
    final category = state.category ?? MockData.primaryCategoryFor(technician);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CategoryScreen(
          initialCategory: category,
          technicianPreselected: true,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final results = MockData.searchTechnicians(_query);
    final trimmed = _query.trim();
    final searching = trimmed.isNotEmpty;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const FlowHeader(title: 'Cari Teknisi', subtitle: 'TecFixora Magelang'),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 2, 16, 0),
              child: Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.border, width: 1.2),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.navy.withValues(alpha: 0.05),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.search_rounded,
                      size: 20,
                      color: AppColors.navy,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _search,
                        autofocus: true,
                        textInputAction: TextInputAction.search,
                        onChanged: (value) => setState(() => _query = value),
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.navyDark,
                        ),
                        decoration: const InputDecoration(
                          isDense: true,
                          border: InputBorder.none,
                          filled: false,
                          contentPadding: EdgeInsets.zero,
                          hintText:
                              'Ketik layanan, mis. servis pompa listrik...',
                          hintStyle: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            color: AppColors.grayLight,
                          ),
                        ),
                      ),
                    ),
                    if (searching)
                      GestureDetector(
                        onTap: _clear,
                        behavior: HitTestBehavior.opaque,
                        child: const Padding(
                          padding: EdgeInsets.all(4),
                          child: Icon(
                            Icons.close_rounded,
                            size: 18,
                            color: AppColors.gray,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                children: [
                  if (!searching) ...[
                    const Text(
                      'Cari cepat layanan',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.navyDark,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        for (final suggestion in MockData.suggestions)
                          _SuggestionChip(
                            label: suggestion,
                            onTap: () => _applySuggestion(suggestion),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          searching
                              ? 'Hasil pencarian "$trimmed"'
                              : 'Teknisi Standby Terdekat',
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            color: AppColors.navyDark,
                          ),
                        ),
                      ),
                      StatusPill(
                        label: '${results.length} teknisi',
                        color: AppColors.navy,
                        background: AppColors.blueSoft,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    searching
                        ? 'Diurutkan dari yang paling sesuai dengan kata kunci.'
                        : 'Semua teknisi terverifikasi yang siap berangkat.',
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray,
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (results.isEmpty)
                    _EmptySearch(query: trimmed, onReset: _clear)
                  else
                    for (final technician in results) ...[
                      Builder(
                        builder: (context) {
                          final category = MockData.primaryCategoryFor(
                            technician,
                          );
                          return TechnicianResultCard(
                            technician: technician,
                            skills: technician.skills.take(3).toList(),
                            badge: (
                              label: category.label,
                              color: AppColors.navy,
                              background: AppColors.blueSoft,
                            ),
                            price: category.basePrice,
                            selected: false,
                            onProfile: () => showTechnicianProfile(
                              context,
                              technician,
                              onChoose: () => _chooseTechnician(technician),
                            ),
                            onChat: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) =>
                                    ChatScreen(technician: technician),
                              ),
                            ),
                            onChoose: () => _chooseTechnician(technician),
                          );
                        },
                      ),
                      const SizedBox(height: 10),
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

class _SuggestionChip extends StatelessWidget {
  const _SuggestionChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.search_rounded,
                size: 13,
                color: AppColors.navy,
              ),
              const SizedBox(width: 4),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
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

class _EmptySearch extends StatelessWidget {
  const _EmptySearch({required this.query, required this.onReset});

  final String query;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: const BoxDecoration(
              color: AppColors.blueSoft,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person_search_rounded,
              size: 25,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Teknisi untuk "$query" belum ditemukan',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12.5,
              height: 1.4,
              fontWeight: FontWeight.w800,
              color: AppColors.navyDark,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Coba kata kunci lain seperti "servis AC", "mesin cuci", '
            '"kulkas", "TV", "alat dapur", atau "pompa listrik".',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 10.5,
              height: 1.5,
              fontWeight: FontWeight.w500,
              color: AppColors.gray,
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: onReset,
            icon: const Icon(Icons.refresh_rounded, size: 16),
            label: const Text('Hapus pencarian'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.navy,
              side: const BorderSide(color: AppColors.border),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              textStyle: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
