import 'dart:async';

import 'package:flutter/material.dart';

import '../app_scope.dart';
import '../data/mock_data.dart';
import '../state/profile_store.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/address_picker.dart';
import '../widgets/app_card.dart';
import '../widgets/flow_ui.dart';
import 'profile_subpages.dart';
import 'warranty_screen.dart';

/// Tab Profil.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ProfileStore _profileStore = ProfileStore.instance;

  @override
  void initState() {
    super.initState();
    unawaited(_profileStore.load());
  }

  void _openPage(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
  }

  void _openWarranty(BuildContext context) {
    if (MockData.pastOrders.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Belum ada riwayat servis untuk melihat garansi.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    _openPage(context, WarrantyScreen(order: MockData.pastOrders.first));
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final state = AppScope.of(context);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text(
          'Keluar dari akun?',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w800,
            color: AppColors.navyDark,
          ),
        ),
        content: const Text(
          'Semua data pesanan di prototipe akan dikosongkan dan Anda '
          'kembali ke Beranda.',
          style: TextStyle(
            fontSize: 12,
            height: 1.5,
            fontWeight: FontWeight.w500,
            color: AppColors.gray,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text(
              'Batal',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.gray,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text(
              'Ya, keluar',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.red,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    state.resetDemo();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);

    return ColoredBox(
      color: AppColors.background,
      child: Column(
        children: [
          AnimatedBuilder(
            animation: _profileStore,
            builder: (context, child) {
              return _TopBar(
                initials: _getInitials(_profileStore.name),
                onNotification: () {
                  _openPage(context, const NotificationScreen());
                },
              );
            },
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              children: [
                const Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Profil Saya',
                            style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                              color: AppColors.navyDark,
                              letterSpacing: -0.5,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Kelola akun, perangkat & garansi servis',
                            style: TextStyle(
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

                const SizedBox(height: 12),

                AnimatedBuilder(
                  animation: _profileStore,
                  builder: (context, child) {
                    return _AccountCard(
                      name: _profileStore.name,
                      phone: _profileStore.phone,
                      email: _profileStore.email,
                      initials: _getInitials(_profileStore.name),
                      onEdit: () {
                        _openPage(context, const EditProfileScreen());
                      },
                    );
                  },
                ),

                const SizedBox(height: 10),

                _Stats(
                  onOrders: () => state.setTab(1),
                  onWarranty: () => _openWarranty(context),
                ),

                const SizedBox(height: 14),

                const _SectionTitle(title: 'Preferensi & Perangkat'),

                const SizedBox(height: 7),

                AppCard(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Column(
                    children: [
                      _MenuTile(
                        icon: Icons.location_on_outlined,
                        title: 'Alamat Tersimpan',
                        subtitle: '${state.address} (Utama)',
                        onTap: () => showAddressPicker(context),
                      ),

                      const _TileDivider(),

                      _MenuTile(
                        icon: Icons.devices_other_rounded,
                        title: 'Daftar Perangkat Saya',
                        subtitle: 'AC Sharp 1 PK, Kulkas LG 2 Pintu',
                        onTap: () {
                          _openPage(context, const DeviceListScreen());
                        },
                      ),

                      const _TileDivider(),

                      _MenuTile(
                        icon: Icons.support_agent_rounded,
                        title: 'Pusat Bantuan & CS',
                        subtitle: 'Informasi bantuan dan layanan pelanggan',
                        onTap: () {
                          _openPage(
                            context,
                            const ProfileInfoScreen(
                              title: 'Pusat Bantuan',
                              icon: Icons.support_agent_rounded,
                              description:
                                  'Pusat Bantuan OmahServis menyediakan '
                                  'informasi mengenai pemesanan servis, '
                                  'pembayaran, pembatalan pesanan, dan '
                                  'garansi layanan.\n\n'
                                  'Untuk prototipe ini, informasi bantuan '
                                  'ditampilkan sebagai halaman contoh.',
                            ),
                          );
                        },
                      ),

                      const _TileDivider(),

                      _MenuTile(
                        icon: Icons.policy_outlined,
                        title: 'Syarat Ketentuan & Privasi',
                        subtitle: 'Informasi aturan penggunaan aplikasi',
                        onTap: () {
                          _openPage(
                            context,
                            const ProfileInfoScreen(
                              title: 'Syarat & Ketentuan',
                              icon: Icons.policy_outlined,
                              description:
                                  'Pengguna diharapkan memberikan informasi '
                                  'yang benar saat melakukan pemesanan servis.\n\n'
                                  'Pengguna perlu memeriksa kembali detail '
                                  'pesanan sebelum melakukan konfirmasi.\n\n'
                                  'Informasi pribadi pengguna digunakan '
                                  'untuk mendukung kebutuhan layanan '
                                  'OmahServis dalam prototipe aplikasi ini.',
                            ),
                          );
                        },
                      ),

                      const _TileDivider(),

                      _MenuTile(
                        icon: Icons.info_outline_rounded,
                        title: 'Tentang Aplikasi',
                        subtitle: 'OmahServis v1.0.0 (Prototipe UI)',
                        onTap: () {
                          _openPage(
                            context,
                            const ProfileInfoScreen(
                              title: 'Tentang Aplikasi',
                              icon: Icons.info_outline_rounded,
                              description:
                                  'OmahServis merupakan aplikasi layanan '
                                  'pemesanan jasa servis perangkat rumah '
                                  'tangga.\n\n'
                                  'Aplikasi ini dirancang untuk membantu '
                                  'pengguna menemukan teknisi, melakukan '
                                  'pemesanan servis, memantau pesanan, '
                                  'dan melihat informasi garansi.\n\n'
                                  'Versi aplikasi: 1.0.0\n'
                                  'Status: Prototipe UI',
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                AppCard(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  onTap: () => _confirmLogout(context),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                    child: Row(
                      children: [
                        Icon(
                          Icons.logout_rounded,
                          size: 18,
                          color: AppColors.red,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Keluar dari Akun',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.red,
                                ),
                              ),
                              SizedBox(height: 1),
                              Text(
                                'Kembali ke awal & mulai ulang demo',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.gray,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          size: 18,
                          color: AppColors.grayLight,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                const Text(
                  'Terhubung resmi dengan teknisi berlisensi\n'
                  'Jawa Tengah & DIY',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 9,
                    height: 1.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.grayLight,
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

/// Mengambil inisial dari nama pengguna.
String _getInitials(String name) {
  final words = name.trim().split(RegExp(r'\s+'));

  if (name.trim().isEmpty) return 'U';

  if (words.length == 1) {
    return words.first.substring(0, 1).toUpperCase();
  }

  return '${words.first.substring(0, 1)}'
          '${words.last.substring(0, 1)}'
      .toUpperCase();
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.initials, required this.onNotification});

  final String initials;
  final VoidCallback onNotification;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.fromLTRB(16, 10, 12, 10),
      child: Row(
        children: [
          Container(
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
            child: const Icon(
              Icons.home_repair_service_rounded,
              size: 17,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 9),
          const Text(
            'OmahServis',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: AppColors.navyDark,
              letterSpacing: -0.3,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: onNotification,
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
            child: Center(
              child: Text(
                initials,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AccountCard extends StatelessWidget {
  const _AccountCard({
    required this.name,
    required this.phone,
    required this.email,
    required this.initials,
    required this.onEdit,
  });

  final String name;
  final String phone;
  final String email;
  final String initials;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF2C5BBE), AppColors.navy],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(
                    initials,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: AppColors.navyDark,
                              letterSpacing: -0.3,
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
                    const SizedBox(height: 3),
                    const StatusPill(
                      label: 'Terverifikasi',
                      icon: Icons.shield_rounded,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      phone,
                      style: const TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.gray,
                      ),
                    ),
                    Text(
                      email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10,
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
          SizedBox(
            width: double.infinity,
            child: TextButton.icon(
              onPressed: onEdit,
              icon: const Icon(Icons.edit_note_rounded, size: 16),
              label: const Text('Ubah Profil'),
              style: TextButton.styleFrom(
                backgroundColor: AppColors.blueSoft,
                foregroundColor: AppColors.navy,
                minimumSize: const Size.fromHeight(34),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                textStyle: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  fontFamily: AppTheme.fontFamily,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Stats extends StatelessWidget {
  const _Stats({required this.onOrders, required this.onWarranty});

  final VoidCallback onOrders;
  final VoidCallback onWarranty;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: Icons.task_alt_rounded,
            color: AppColors.green,
            background: AppColors.greenSoft,
            value: '3',
            label: 'Servis\nSelesai',
            onTap: onOrders,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _StatCard(
            icon: Icons.build_circle_outlined,
            color: AppColors.navy,
            background: AppColors.blueSoft,
            value: '1',
            label: 'Servis\nAktif',
            onTap: onOrders,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _StatCard(
            icon: Icons.verified_user_outlined,
            color: AppColors.orange,
            background: const Color(0xFFFFEDE7),
            value: '30',
            label: 'Hari Garansi\nAman',
            onTap: onWarranty,
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.color,
    required this.background,
    required this.value,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final Color background;
  final String value;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, size: 16, color: color),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: AppColors.navyDark,
              letterSpacing: -0.4,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 8.5,
              height: 1.3,
              fontWeight: FontWeight.w600,
              color: AppColors.gray,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 12.5,
        fontWeight: FontWeight.w800,
        color: AppColors.navyDark,
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.blueSoft,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Icon(icon, size: 16, color: AppColors.navy),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.navyDark,
                    ),
                  ),
                  Text(
                    subtitle,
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
            const Icon(
              Icons.chevron_right_rounded,
              size: 17,
              color: AppColors.grayLight,
            ),
          ],
        ),
      ),
    );
  }
}

class _TileDivider extends StatelessWidget {
  const _TileDivider();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(left: 51),
      child: Divider(height: 1, color: Color(0xFFF1F4F9)),
    );
  }
}
