import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Logo resmi TecFixora: kotak biru bergradasi dengan ikon rumah dan badge
/// centang, sama seperti ikon aplikasi pada brand guide.
///
/// Dipakai konsisten di header Login/Daftar, Beranda, dan Profil.
class TecFixoraLogo extends StatelessWidget {
  const TecFixoraLogo({
    super.key,
    this.size = 44,
    this.plate = false,
    this.radius,
    this.showShadow = true,
  });

  /// Ukuran sisi kotak logo biru.
  final double size;

  /// Menambahkan alas putih membulat di sekeliling logo agar tetap jelas di
  /// atas latar gelap (mis. pita navy pada Login/Daftar).
  final bool plate;

  /// Radius sudut kotak logo; default mengikuti proporsi ukuran.
  final double? radius;

  final bool showShadow;

  @override
  Widget build(BuildContext context) {
    final corner = radius ?? size * 0.3;
    final mark = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1C48A8), AppColors.navy],
        ),
        borderRadius: BorderRadius.circular(corner),
        boxShadow: showShadow
            ? [
                BoxShadow(
                  color: AppColors.navy.withValues(alpha: 0.3),
                  blurRadius: size * 0.24,
                  offset: Offset(0, size * 0.11),
                ),
              ]
            : null,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(Icons.home_rounded, size: size * 0.55, color: Colors.white),
          Positioned(
            right: size * 0.1,
            bottom: size * 0.1,
            child: Container(
              width: size * 0.26,
              height: size * 0.26,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_rounded,
                size: size * 0.19,
                color: AppColors.navy,
              ),
            ),
          ),
        ],
      ),
    );

    if (!plate) return mark;

    final pad = size * 0.2;
    return Container(
      padding: EdgeInsets.all(pad),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(corner + pad),
        boxShadow: [
          BoxShadow(
            color: AppColors.navy.withValues(alpha: 0.22),
            blurRadius: size * 0.32,
            offset: Offset(0, size * 0.14),
          ),
        ],
      ),
      child: mark,
    );
  }
}
