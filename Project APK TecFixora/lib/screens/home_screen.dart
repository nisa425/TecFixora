import 'package:flutter/material.dart';

import '../app_scope.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../screens/category_screen.dart';
import '../screens/technician_pick_screen.dart';
import '../screens/technician_search_screen.dart';
import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../utils/contact.dart';
import '../utils/format.dart';
import '../widgets/address_picker.dart';
import '../widgets/escrow_card.dart';
import '../widgets/flow_ui.dart';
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

  void _openSearch(BuildContext context, {String initialQuery = ''}) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TechnicianSearchScreen(initialQuery: initialQuery),
      ),
    );
  }

  void _openTechnicianPicker(BuildContext context, Technician technician) {
    final state = AppScope.of(context);
    state.startBookingWithTechnician(technician);
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const TechnicianPickScreen()),
    );
  }

  void _showFilterSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Pilih Kategori Servis',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.navyDark,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Ketuk kategori untuk melihat layanan & harga.',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.gray,
                ),
              ),
              const SizedBox(height: 12),
              for (final category in MockData.categories)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: AppColors.blueSoft,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(category.icon, size: 19, color: AppColors.navy),
                  ),
                  title: Text(
                    category.label,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.navyDark,
                    ),
                  ),
                  subtitle: Text(
                    'Mulai ${rupiah(category.basePrice)}',
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: AppColors.grayLight,
                  ),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    _openCategory(context, category);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _showNotifications(BuildContext context) {
    final state = AppScope.of(context);
    final active = state.phase != OrderPhase.idle;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Notifikasi',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.navyDark,
                ),
              ),
              const SizedBox(height: 12),
              _NotifTile(
                icon: active
                    ? Icons.local_shipping_outlined
                    : Icons.waving_hand_outlined,
                title: active
                    ? 'Pesanan #${state.orderCode} berjalan'
                    : 'Selamat datang di TecFixora',
                body: active
                    ? 'Pantau posisi teknisi dan status servis lewat tab '
                          'Pelacakan.'
                    : 'Pesan servis pertama Anda, teknisi terverifikasi siap '
                          'membantu.',
                time: 'Baru',
              ),
              const SizedBox(height: 8),
              const _NotifTile(
                icon: Icons.local_offer_outlined,
                title: 'Promo Spesial Bulan Ini',
                body:
                    'Potongan Rp 15.000 untuk servis pertama. Otomatis '
                    'dipakai saat pemesanan.',
                time: '1 hari lalu',
              ),
              const SizedBox(height: 8),
              const _NotifTile(
                icon: Icons.verified_user_outlined,
                title: 'Garansi 30 Hari Aktif',
                body:
                    'Setiap pekerjaan dilindungi garansi dan escrow '
                    'TecFixora.',
                time: '3 hari lalu',
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showEscrowInfo(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.shield_rounded, size: 20, color: AppColors.green),
                  SizedBox(width: 7),
                  Text(
                    'Rekening Bersama (Escrow)',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: AppColors.navyDark,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Text(
                'Dana Anda ditahan aman oleh sistem, bukan langsung diteruskan '
                'ke teknisi. Pembayaran baru dilepas setelah pekerjaan selesai '
                'dan Anda mengonfirmasi hasilnya.',
                style: TextStyle(
                  fontSize: 11.5,
                  height: 1.55,
                  fontWeight: FontWeight.w500,
                  color: AppColors.gray,
                ),
              ),
              const SizedBox(height: 12),
              const _EscrowStep(
                number: '1',
                title: 'Bayar DP 30%',
                body: 'DP dikunci di rekening bersama TecFixora.',
              ),
              const _EscrowStep(
                number: '2',
                title: 'Teknisi Bekerja',
                body: 'Pekerjaan dipantau lewat aplikasi sampai selesai.',
              ),
              const _EscrowStep(
                number: '3',
                title: 'Pelunasan Aman',
                body: 'Sisa biaya dibayar setelah Anda puas dengan hasilnya.',
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () =>
                      launchPhoneCall(sheetContext, MockData.customerCarePhone),
                  icon: const Icon(Icons.headset_mic_outlined, size: 17),
                  label: const Text('Tanya CS TecFixora'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.navy,
                    side: const BorderSide(color: AppColors.border),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(11),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final nearbyTechnicians = MockData.nearestTechnicians();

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
              onSearchTap: () => _openSearch(context),
              onFilterTap: () => _showFilterSheet(context),
              onHelpTap: () => showHelpSheet(context),
              onNotificationTap: () => _showNotifications(context),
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
              onAction: () => _openSearch(context),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: TechnicianCard.cardHeight,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: nearbyTechnicians.length,
                clipBehavior: Clip.none,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final technician = nearbyTechnicians[index];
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
              child: EscrowCard(onTap: () => _showEscrowInfo(context)),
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

class _NotifTile extends StatelessWidget {
  const _NotifTile({
    required this.icon,
    required this.title,
    required this.body,
    required this.time,
  });

  final IconData icon;
  final String title;
  final String body;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: AppColors.navy),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                          color: AppColors.navyDark,
                        ),
                      ),
                    ),
                    Text(
                      time,
                      style: const TextStyle(
                        fontSize: 8.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.grayLight,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  body,
                  style: const TextStyle(
                    fontSize: 10,
                    height: 1.45,
                    fontWeight: FontWeight.w500,
                    color: AppColors.gray,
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

class _EscrowStep extends StatelessWidget {
  const _EscrowStep({
    required this.number,
    required this.title,
    required this.body,
  });

  final String number;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22,
            height: 22,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.blueSoft,
              shape: BoxShape.circle,
            ),
            child: Text(
              number,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w800,
                color: AppColors.navy,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyDark,
                  ),
                ),
                Text(
                  body,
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
        ],
      ),
    );
  }
}
