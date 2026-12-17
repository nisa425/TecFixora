import 'package:flutter/material.dart';

import '../app_scope.dart';
import '../screens/privacy_screen.dart';
import '../theme/app_colors.dart';

/// Bottom sheet pemilihan alamat servis (prototipe: daftar alamat tersimpan).
///
/// Sebelum alamat disimpan, pengguna diminta menyetujui kebijakan
/// privasi lewat [ensureConsent].
Future<void> showAddressPicker(BuildContext context) {
  final state = AppScope.of(context);
  const options = <String>[
    'Jl. Pahlawan No. 42, Magelang',
    'Jl. Tidar No. 18, Magelang',
    'Jl. Ahmad Yani No. 7, Mertoyudan',
  ];

  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
    ),
    builder: (sheetContext) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Pilih Lokasi Servis',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: AppColors.navyDark,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Alamat yang tersimpan di akun Anda',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                  color: AppColors.gray,
                ),
              ),
              const SizedBox(height: 8),
              for (final option in options)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.greenSoft,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: const Icon(
                      Icons.location_on_rounded,
                      size: 18,
                      color: AppColors.green,
                    ),
                  ),
                  title: Text(
                    option,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.navyDark,
                    ),
                  ),
                  trailing: option == state.address
                      ? const Icon(
                          Icons.check_circle_rounded,
                          size: 20,
                          color: AppColors.green,
                        )
                      : const Icon(
                          Icons.circle_outlined,
                          size: 20,
                          color: AppColors.border,
                        ),
                  onTap: () async {
                    final bool boleh = await ensureConsent(sheetContext);
                    if (!boleh || !sheetContext.mounted) return;
                    state.setAddress(option);
                    Navigator.of(sheetContext).pop();
                  },
                ),
            ],
          ),
        ),
      );
    },
  );
}
