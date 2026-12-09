import 'package:flutter/material.dart';

import '../models/models.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// Kartu teknisi untuk carousel "Teknisi Standby Terdekat".
class TechnicianCard extends StatelessWidget {
  const TechnicianCard({
    super.key,
    required this.technician,
    this.highlighted = false,
    this.onChoose,
  });

  final Technician technician;

  /// Kartu pertama di design diberi border hijau (rekomendasi terdekat).
  final bool highlighted;
  final VoidCallback? onChoose;

  static const double cardWidth = 165;
  static const double cardHeight = 228;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: cardWidth,
      height: cardHeight,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: highlighted
              ? AppColors.green.withValues(alpha: 0.55)
              : const Color(0xFFEFF3FA),
          width: highlighted ? 1.5 : 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: highlighted
                ? AppColors.green.withValues(alpha: 0.10)
                : AppColors.navy.withValues(alpha: 0.05),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _DistancePill(label: technician.distanceLabel),
          const SizedBox(height: 10),
          _Avatar(photoAsset: technician.photoAsset),
          const SizedBox(height: 10),
          Text(
            technician.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
              color: AppColors.navyDark,
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            technician.specialty,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppColors.gray,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.star_rounded, size: 15, color: AppColors.star),
              const SizedBox(width: 3),
              Text(
                technician.rating.toStringAsFixed(1),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: AppColors.navyDark,
                ),
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  '(${technician.reviewLabel} ulasan)',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.gray,
                  ),
                ),
              ),
            ],
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            height: 34,
            child: FilledButton(
              onPressed: onChoose,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.navy,
                foregroundColor: AppColors.white,
                minimumSize: const Size.fromHeight(34),
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                textStyle: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  fontFamily: AppTheme.fontFamily,
                ),
              ),
              child: const Text('Pilih Teknisi'),
            ),
          ),
        ],
      ),
    );
  }
}

class _DistancePill extends StatelessWidget {
  const _DistancePill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.greenSoft,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.green,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: AppColors.green,
            ),
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({this.photoAsset});

  final String? photoAsset;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 56,
      height: 56,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 48,
            height: 48,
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
                ? const Icon(
                    Icons.person_rounded,
                    size: 26,
                    color: AppColors.navy,
                  )
                : null,
          ),
          Positioned(
            right: 2,
            bottom: 2,
            child: Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: AppColors.green,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.white, width: 1.8),
              ),
              child: const Icon(
                Icons.check_rounded,
                size: 10,
                color: AppColors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
