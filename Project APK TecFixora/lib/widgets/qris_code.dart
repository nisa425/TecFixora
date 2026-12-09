import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// QR code dekoratif untuk simulasi pembayaran QRIS.
/// Polanya deterministik supaya terlihat seperti QR asli, bukan gambar acak.
class QrisCode extends StatelessWidget {
  const QrisCode({super.key, this.size = 196});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border, width: 1.2),
      ),
      child: CustomPaint(painter: const _QrisPainter()),
    );
  }
}

class _QrisPainter extends CustomPainter {
  const _QrisPainter();

  static const int _modules = 25;

  bool _inFinder(int x, int y, int ox, int oy) =>
      x >= ox && x < ox + 7 && y >= oy && y < oy + 7;

  bool _finderModule(int x, int y, int ox, int oy) {
    final lx = x - ox;
    final ly = y - oy;
    final onBorder = lx == 0 || ly == 0 || lx == 6 || ly == 6;
    final inCenter = lx >= 2 && lx <= 4 && ly >= 2 && ly <= 4;
    return onBorder || inCenter;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / _modules;
    final dark = Paint()..color = AppColors.navyDark;
    final light = Paint()..color = AppColors.white;

    canvas.drawRect(Offset.zero & size, light);

    const finders = [(0, 0), (18, 0), (0, 18)];

    for (var y = 0; y < _modules; y++) {
      for (var x = 0; x < _modules; x++) {
        bool isDark;
        var inFinderArea = false;
        for (final f in finders) {
          if (_inFinder(x, y, f.$1, f.$2)) {
            inFinderArea = true;
            isDark = _finderModule(x, y, f.$1, f.$2);
            if (isDark) {
              canvas.drawRect(
                Rect.fromLTWH(x * cell, y * cell, cell, cell),
                dark,
              );
            }
            break;
          }
        }
        if (inFinderArea) continue;

        // Pola pseudo-acak deterministik.
        isDark = (x * 3 + y * 5 + x * y) % 7 < 3;
        if (isDark) {
          canvas.drawRect(Rect.fromLTWH(x * cell, y * cell, cell, cell), dark);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_QrisPainter oldDelegate) => false;
}
