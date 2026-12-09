import 'package:flutter/material.dart';

import '../app_scope.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../screens/category_screen.dart';
import '../screens/technician_pick_screen.dart';
import '../theme/app_colors.dart';
import '../widgets/address_picker.dart';
import '../widgets/escrow_card.dart';
import '../widgets/home_header.dart';
import '../widgets/promo_banner.dart';
import '../widgets/section_header.dart';
import '../widgets/service_category_grid.dart';
import '../widgets/technician_card.dart';

/// Layar 01 — Beranda (Home).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _hPad = EdgeInsets.symmetric(horizontal: 16);

  void _openCategory(BuildContext context, [ServiceCategory? category]) {
    if (category != null) {
      AppScope.of(context).selectCategory(category);
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CategoryScreen(initialCategory: category),
      ),
    );
  }

  void _openTechnicianPicker(BuildContext context, [Technician? technician]) {
    final state = AppScope.of(context);
    if (state.category == null) {
      state.selectCategory(MockData.categories.first);
    }
    if (technician != null) state.selectTechnician(technician);
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const TechnicianPickScreen()),
    );
  }

  void _showSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$feature segera hadir'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.navyDark,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);

    return ColoredBox(
      color: AppColors.background,
      child: SingleChildScrollView(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeHeader(
              address: state.address,
              onChangeAddress: () => showAddressPicker(context),
              onSearchTap: () => _openCategory(context),
              onFilterTap: () => _openCategory(context),
              onHelpTap: () => _showSoon(context, 'Pusat bantuan'),
              onNotificationTap: () => _showSoon(context, 'Notifikasi'),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: _hPad,
              child: PromoBanner(onOrderTap: () => _openCategory(context)),
            ),
            const SizedBox(height: 22),
            SectionHeader(
              title: 'Pilihan Kategori Servis',
              actionLabel: 'Semua (${MockData.totalCategories})',
              padding: _hPad,
              onAction: () => _openCategory(context),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: _hPad,
              child: ServiceCategoryGrid(
                categories: MockData.categories.take(6).toList(),
                onCategoryTap: (category) => _openCategory(context, category),
              ),
            ),
            const SizedBox(height: 22),
            SectionHeader(
              title: 'Teknisi Standby Terdekat',
              subtitle: 'Siap berangkat langsung ke alamat Anda',
              actionLabel: 'Lihat Semua',
              padding: _hPad,
              onAction: () => _openTechnicianPicker(context),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: TechnicianCard.cardHeight,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: MockData.technicians.length,
                clipBehavior: Clip.none,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final technician = MockData.technicians[index];
                  return TechnicianCard(
                    technician: technician,
                    highlighted: index == 0,
                    onChoose: () => _openTechnicianPicker(context, technician),
                  );
                },
              ),
            ),
            const SizedBox(height: 22),
            Padding(
              padding: _hPad,
              child: EscrowCard(
                onTap: () => _showSoon(context, 'Info Rekening Bersama'),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: _hPad,
              child: Row(
                children: [
                  const Icon(
                    Icons.verified_rounded,
                    size: 14,
                    color: AppColors.green,
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      'Teknisi terverifikasi • Garansi servis 30 hari',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: AppColors.gray.withValues(alpha: 0.9),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
