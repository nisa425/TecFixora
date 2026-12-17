import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/flow_ui.dart';
import '../widgets/primary_button.dart';

/// Status persetujuan pengguna atas pemrosesan data.
///
/// Prototipe: disimpan selama aplikasi berjalan. Di aplikasi nyata, status ini
/// disimpan di penyimpanan lokal perangkat atau di server agar tetap ada
/// setelah aplikasi ditutup.
abstract final class ConsentStore {
  static bool granted = false;
  static DateTime? grantedAt;

  static String get grantedLabel {
    final d = grantedAt;
    if (d == null) return 'Sudah disetujui';
    return 'Sudah disetujui pada ${d.day}/${d.month}/${d.year}';
  }
}

/// Membuka [PrivacyScreen] bila pengguna belum memberi persetujuan.
///
/// Dipakai tepat sebelum aplikasi menyimpan data pribadi (mis. saat memilih
/// alamat servis). Mengembalikan `true` bila persetujuan sudah ada.
Future<bool> ensureConsent(BuildContext context) async {
  if (ConsentStore.granted) return true;
  await Navigator.of(context).push<bool>(
    MaterialPageRoute<bool>(
      builder: (_) => const PrivacyScreen(requireConsent: true),
    ),
  );
  return ConsentStore.granted;
}

/// Layar Syarat Ketentuan & Privasi sekaligus layar persetujuan pengguna.
class PrivacyScreen extends StatefulWidget {
  const PrivacyScreen({super.key, this.requireConsent = false});

  /// `true` bila layar dibuka sebagai langkah persetujuan sebelum data diambil.
  final bool requireConsent;

  @override
  State<PrivacyScreen> createState() => _PrivacyScreenState();
}

class _PrivacyScreenState extends State<PrivacyScreen> {
  bool _checked = false;

  void _accept() {
    ConsentStore.granted = true;
    ConsentStore.grantedAt ??= DateTime.now();
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final bool sudah = ConsentStore.granted;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const FlowHeader(
              title: 'Syarat & Privasi',
              subtitle: 'Kebijakan data dan garansi servis',
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                children: [
                  const Text(
                    'Kebijakan Privasi',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: AppColors.navyDark,
                      letterSpacing: -0.4,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Berlaku sejak 15 Desember 2026. Ringkasan ini ditulis '
                    'sederhana agar mudah dibaca sebelum Anda memesan.',
                    style: TextStyle(
                      fontSize: 11.5,
                      height: 1.45,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray,
                    ),
                  ),
                  const SizedBox(height: 14),
                  for (final s in _sections) ...[
                    _SectionCard(icon: s.$1, title: s.$2, body: s.$3),
                    const SizedBox(height: 10),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomActionBar(
        note: sudah
            ? 'Persetujuan dapat dicabut kapan saja lewat Pusat Bantuan.'
            : 'Data tidak disimpan sebelum Anda menyetujui kebijakan di atas.',
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _ConsentRow(
              granted: sudah,
              checked: _checked || sudah,
              onChanged: sudah
                  ? null
                  : (v) => setState(() => _checked = v ?? false),
            ),
            const SizedBox(height: 9),
            PrimaryButton(
              label: sudah ? 'Tutup' : 'Setuju & lanjutkan',
              icon: sudah ? null : Icons.verified_user_rounded,
              color: sudah ? AppColors.navy : AppColors.orange,
              onPressed: sudah
                  ? () => Navigator.of(context).pop(ConsentStore.granted)
                  : (_checked ? _accept : null),
            ),
          ],
        ),
      ),
    );
  }
}

const List<(IconData, String, String)> _sections = [
  (
    Icons.assignment_ind_outlined,
    'Data yang dikumpulkan',
    'Nama, nomor telepon, email, alamat servis, catatan keluhan, serta riwayat '
        'pesanan dan pembayaran. Tidak ada data lain yang diambil dari ponsel Anda.',
  ),
  (
    Icons.task_alt_rounded,
    'Untuk apa data dipakai',
    'Membuat dan menjalankan pesanan, menugaskan teknisi terdekat, menampilkan '
        'status pelacakan, serta menyimpan riwayat dan klaim garansi 30 hari.',
  ),
  (
    Icons.share_outlined,
    'Dibagikan ke siapa',
    'Hanya kepada teknisi yang ditugaskan: nama, alamat, nomor telepon, dan '
        'keluhan Anda. Teknisi tidak menerima data pembayaran maupun email.',
  ),
  (
    Icons.schedule_rounded,
    'Berapa lama disimpan',
    'Data pesanan disimpan 12 bulan untuk keperluan garansi lalu dihapus. Data '
        'akun dihapus bila Anda meminta, paling lambat 7 hari kerja.',
  ),
  (
    Icons.block_rounded,
    'Yang tidak kami lakukan',
    'Tidak menjual data ke pihak ketiga, tidak meminta kata sandi atau kode OTP '
        'lewat chat, dan tidak menyimpan nomor kartu karena pembayaran lewat QRIS.',
  ),
  (
    Icons.person_outline_rounded,
    'Hak Anda',
    'Melihat, memperbaiki, atau menghapus data kapan saja lewat menu Pusat '
        'Bantuan & CS. Permintaan Anda dicatat dan dibalas tim pada hari kerja.',
  ),
];

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.fromLTRB(14, 13, 14, 13),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: AppColors.blueSoft,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 17, color: AppColors.navy),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyDark,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  body,
                  style: const TextStyle(
                    fontSize: 11,
                    height: 1.5,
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

/// Baris persetujuan: kotak centang sebelum setuju, label hijau sesudahnya.
class _ConsentRow extends StatelessWidget {
  const _ConsentRow({
    required this.granted,
    required this.checked,
    required this.onChanged,
  });

  final bool granted;
  final bool checked;
  final ValueChanged<bool?>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 12, 8),
      decoration: BoxDecoration(
        color: granted ? AppColors.greenSoft : AppColors.blueSoft,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: granted ? const Color(0xFFCDEBD8) : const Color(0xFFD7E4FB),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 30,
            height: 30,
            child: granted
                ? const Icon(
                    Icons.verified_rounded,
                    size: 21,
                    color: AppColors.green,
                  )
                : Checkbox(
                    value: checked,
                    onChanged: onChanged,
                    activeColor: AppColors.green,
                    visualDensity: VisualDensity.compact,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              granted
                  ? ConsentStore.grantedLabel
                  : 'Saya menyetujui pengumpulan dan penggunaan data saya '
                      'sesuai kebijakan di atas.',
              style: TextStyle(
                fontSize: 10.5,
                height: 1.4,
                fontWeight: FontWeight.w600,
                color: granted ? AppColors.green : AppColors.navyDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
