import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Sketsa peta sederhana (tanpa SDK peta) untuk prototipe:
/// jalan, blok kota, rute, pin rumah & pin teknisi.
class MapSketch extends StatelessWidget {
  const MapSketch({
    super.key,
    this.height = 170,
    this.progress = 1,
    this.showHome = true,
    this.showTechnician = true,
    this.radius = 16,
  });

  final double height;

  /// 0 = teknisi di titik awal, 1 = teknisi sampai di rumah.
  final double progress;
  final bool showHome;
  final bool showTechnician;
  final double radius;

  /// Titik rute dalam koordinat fraksi (0..1).
  static const List<Offset> route = [
    Offset(0.14, 0.20),
    Offset(0.26, 0.32),
    Offset(0.26, 0.58),
    Offset(0.50, 0.58),
    Offset(0.50, 0.76),
    Offset(0.80, 0.76),
  ];

  static Offset pointAt(double t) {
    final clamped = t.clamp(0.0, 1.0).toDouble();
    final lengths = <double>[];
    var total = 0.0;
    for (var i = 0; i < route.length - 1; i++) {
      final d = (route[i + 1] - route[i]).distance;
      lengths.add(d);
      total += d;
    }
    var target = total * clamped;
    for (var i = 0; i < lengths.length; i++) {
      if (target <= lengths[i] || i == lengths.length - 1) {
        final f = lengths[i] == 0 ? 0.0 : target / lengths[i];
        return Offset.lerp(route[i], route[i + 1], f.clamp(0.0, 1.0))!;
      }
      target -= lengths[i];
    }
    return route.last;
  }

  @override
  Widget build(BuildContext context) {
    final techPoint = pointAt(progress);
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: const Color(0xFFE3E8F1), width: 1.2),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _MapPainter(progress))),
          if (showHome) _pinAt(route.last, _MapPin.home()),
          if (showTechnician) _pinAt(techPoint, _MapPin.technician()),
        ],
      ),
    );
  }

  Widget _pinAt(Offset fraction, Widget pin) {
    return Align(
      alignment: Alignment(fraction.dx * 2 - 1, fraction.dy * 2 - 1),
      child: FractionalTranslation(
        translation: const Offset(-0.5, -1),
        child: pin,
      ),
    );
  }
}

class _MapPin extends StatelessWidget {
  const _MapPin.home() : icon = Icons.home_rounded, background = AppColors.navy;

  const _MapPin.technician()
    : icon = Icons.engineering_rounded,
      background = AppColors.green;

  final IconData icon;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: background,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.white, width: 2.5),
            boxShadow: [
              BoxShadow(
                color: background.withValues(alpha: 0.35),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(icon, size: 17, color: AppColors.white),
        ),
        Container(
          width: 3,
          height: 6,
          decoration: BoxDecoration(
            color: background.withValues(alpha: 0.45),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }
}

class _MapPainter extends CustomPainter {
  const _MapPainter(this.progress);

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFFEDF2F9),
    );

    final block = Paint()..color = const Color(0xFFE1EAF6);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.04, h * 0.34, w * 0.16, h * 0.16),
        const Radius.circular(8),
      ),
      block,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.62, h * 0.08, w * 0.22, h * 0.2),
        const Radius.circular(8),
      ),
      block,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.60, h * 0.86, w * 0.26, h * 0.1),
        const Radius.circular(8),
      ),
      block,
    );

    final garden = Paint()..color = const Color(0xFFDDF0E4);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.8, h * 0.34, w * 0.18, h * 0.18),
        const Radius.circular(10),
      ),
      garden,
    );

    final road = Paint()
      ..color = Colors.white
      ..strokeWidth = 13
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    canvas.drawLine(Offset(0, h * 0.58), Offset(w, h * 0.58), road);
    canvas.drawLine(Offset(0, h * 0.78), Offset(w, h * 0.78), road);
    canvas.drawLine(Offset(w * 0.26, 0), Offset(w * 0.26, h), road);
    canvas.drawLine(Offset(w * 0.50, 0), Offset(w * 0.50, h), road);

    // Rute perjalanan teknisi.
    final fullPath = Path()
      ..moveTo(MapSketch.route.first.dx * w, MapSketch.route.first.dy * h);
    for (var i = 1; i < MapSketch.route.length; i++) {
      fullPath.lineTo(MapSketch.route[i].dx * w, MapSketch.route[i].dy * h);
    }

    canvas.drawPath(
      fullPath,
      Paint()
        ..color = AppColors.navy.withValues(alpha: 0.14)
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke,
    );

    if (progress > 0) {
      final travelled = <Offset>[MapSketch.route.first];
      // Bangun potongan rute yang sudah dilalui.
      final lengths = <double>[];
      var total = 0.0;
      for (var i = 0; i < MapSketch.route.length - 1; i++) {
        final d = (MapSketch.route[i + 1] - MapSketch.route[i]).distance;
        lengths.add(d);
        total += d;
      }
      var target = total * progress.clamp(0.0, 1.0);
      for (var i = 0; i < lengths.length; i++) {
        if (target >= lengths[i]) {
          travelled.add(MapSketch.route[i + 1]);
          target -= lengths[i];
        } else {
          travelled.add(
            Offset.lerp(
              MapSketch.route[i],
              MapSketch.route[i + 1],
              lengths[i] == 0 ? 0 : target / lengths[i],
            )!,
          );
          break;
        }
      }
      if (travelled.length < 2) {
        travelled.add(MapSketch.pointAt(progress));
      }

      final path = Path()
        ..moveTo(travelled.first.dx * w, travelled.first.dy * h);
      for (var i = 1; i < travelled.length; i++) {
        path.lineTo(travelled[i].dx * w, travelled[i].dy * h);
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = AppColors.navy
          ..strokeWidth = 4.5
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke,
      );
    }
  }

  @override
  bool shouldRepaint(_MapPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
