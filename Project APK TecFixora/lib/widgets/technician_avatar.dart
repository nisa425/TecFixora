import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Avatar teknisi dengan badge terverifikasi.
class TechnicianAvatar extends StatelessWidget {
  const TechnicianAvatar({
    super.key,
    this.photoAsset,
    this.size = 48,
    this.showOnline = true,
  });

  final String? photoAsset;
  final double size;
  final bool showOnline;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFFEDF1F8),
              border: Border.all(color: AppColors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: AppColors.navy.withValues(alpha: 0.12),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
              image: photoAsset == null
                  ? null
                  : DecorationImage(
                      image: AssetImage(photoAsset!),
                      fit: BoxFit.cover,
                    ),
            ),
            child: photoAsset == null
                ? Icon(
                    Icons.person_rounded,
                    size: size * 0.5,
                    color: AppColors.navy,
                  )
                : null,
          ),
          if (showOnline)
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: size * 0.36,
                height: size * 0.36,
                decoration: BoxDecoration(
                  color: AppColors.green,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.white, width: 1.8),
                ),
                child: Icon(
                  Icons.check_rounded,
                  size: size * 0.2,
                  color: AppColors.white,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
