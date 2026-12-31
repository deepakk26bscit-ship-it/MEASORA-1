import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../models/cultural_story.dart';
import '../theme/brand_identity.dart';

/// Crisp geometric vector illustration matching each cultural story.
class StoryIllustration extends StatelessWidget {
  const StoryIllustration({
    super.key,
    required this.type,
    this.height = 160,
  });

  final StoryIllustrationType type;
  final double height;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          height: height,
          width: double.infinity,
          decoration: const BoxDecoration(gradient: BrandIdentity.brandGradient),
          child: CustomPaint(
            painter: _StoryArtPainter(type: type),
          ),
        ),
      ),
    );
  }
}

class _StoryArtPainter extends CustomPainter {
  const _StoryArtPainter({required this.type});
  final StoryIllustrationType type;

  @override
  void paint(Canvas canvas, Size size) {
    switch (type) {
      case StoryIllustrationType.templeGranary:
        _paintTempleGranary(canvas, size);
      case StoryIllustrationType.kosMinar:
        _paintKosMinar(canvas, size);
      case StoryIllustrationType.goldsmithScale:
        _paintGoldsmithScale(canvas, size);
      case StoryIllustrationType.waterClock:
        _paintWaterClock(canvas, size);
    }
  }

  void _paintTempleGranary(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Warm cream sun halo
    canvas.drawCircle(
      Offset(w * 0.72, h * 0.34),
      h * 0.24,
      Paint()..color = BrandIdentity.champagneGold.withValues(alpha: 0.22),
    );

    // Tiered gopuram silhouette
    final goldPaint = Paint()..color = BrandIdentity.burnishedGold;
    for (var i = 0; i < 4; i++) {
      final tierW = w * (0.34 - i * 0.065);
      final tierH = h * 0.14;
      final top = h * (0.76 - (i + 1) * 0.13);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(w * 0.5, top + tierH / 2), width: tierW, height: tierH),
          const Radius.circular(6),
        ),
        Paint()
          ..color = i.isEven
              ? BrandIdentity.warmCream.withValues(alpha: 0.9)
              : BrandIdentity.champagneGold.withValues(alpha: 0.85),
      );
    }

    // Kalasam spire
    canvas.drawCircle(Offset(w * 0.5, h * 0.20), 6, goldPaint);

    // Brass grain vessel in foreground
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(w * 0.24, h * 0.72), width: w * 0.12, height: h * 0.28),
        const Radius.circular(8),
      ),
      goldPaint,
    );

    // Ground line
    canvas.drawLine(
      Offset(w * 0.10, h * 0.86),
      Offset(w * 0.90, h * 0.86),
      Paint()
        ..color = BrandIdentity.champagneGold.withValues(alpha: 0.7)
        ..strokeWidth = 2.5,
    );
  }

  void _paintKosMinar(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Horizon & winding road
    final roadPath = Path()
      ..moveTo(w * 0.12, h * 0.96)
      ..quadraticBezierTo(w * 0.42, h * 0.72, w * 0.56, h * 0.52)
      ..lineTo(w * 0.62, h * 0.52)
      ..quadraticBezierTo(w * 0.55, h * 0.74, w * 0.36, h * 0.96)
      ..close();
    canvas.drawPath(
      roadPath,
      Paint()..color = BrandIdentity.warmCream.withValues(alpha: 0.24),
    );

    // Distant horizon arc
    canvas.drawLine(
      Offset(0, h * 0.56),
      Offset(w, h * 0.56),
      Paint()
        ..color = BrandIdentity.champagneGold.withValues(alpha: 0.32)
        ..strokeWidth = 1.5,
    );

    // Moon / dawn glow
    canvas.drawCircle(
      Offset(w * 0.24, h * 0.30),
      h * 0.14,
      Paint()..color = BrandIdentity.champagneGold.withValues(alpha: 0.85),
    );

    // Tapered Kos Minar milestone tower
    final tower = Path()
      ..moveTo(w * 0.62, h * 0.84)
      ..lineTo(w * 0.67, h * 0.26)
      ..lineTo(w * 0.73, h * 0.26)
      ..lineTo(w * 0.78, h * 0.84)
      ..close();
    canvas.drawPath(tower, Paint()..color = BrandIdentity.warmCream);
    canvas.drawCircle(
      Offset(w * 0.70, h * 0.22),
      8,
      Paint()..color = BrandIdentity.burnishedGold,
    );
    canvas.drawRect(
      Rect.fromCenter(center: Offset(w * 0.70, h * 0.85), width: w * 0.22, height: 10),
      Paint()..color = BrandIdentity.burnishedGold,
    );
  }

  void _paintGoldsmithScale(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final pivot = Offset(w * 0.5, h * 0.28);

    // Aura circle
    canvas.drawCircle(
      Offset(w * 0.5, h * 0.52),
      h * 0.36,
      Paint()..color = BrandIdentity.champagneGold.withValues(alpha: 0.12),
    );

    // Balance stand
    final stand = Paint()
      ..color = BrandIdentity.warmCream.withValues(alpha: 0.88)
      ..strokeWidth = 4.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(pivot, Offset(w * 0.5, h * 0.84), stand);
    canvas.drawLine(Offset(w * 0.36, h * 0.84), Offset(w * 0.64, h * 0.84), stand);

    // Gold beam
    final left = Offset(w * 0.24, h * 0.28);
    final right = Offset(w * 0.76, h * 0.28);
    canvas.drawLine(
      left,
      right,
      Paint()
        ..color = BrandIdentity.burnishedGold
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(pivot, 6, Paint()..color = BrandIdentity.champagneGold);

    // Hanging pans
    for (final hook in [left, right]) {
      final center = Offset(hook.dx, hook.dy + h * 0.32);
      final cord = Paint()
        ..color = BrandIdentity.warmCream.withValues(alpha: 0.7)
        ..strokeWidth = 1.6;
      canvas.drawLine(hook, Offset(center.dx - 20, center.dy), cord);
      canvas.drawLine(hook, Offset(center.dx + 20, center.dy), cord);
      canvas.drawArc(
        Rect.fromCenter(center: center, width: 44, height: 18),
        0,
        math.pi,
        false,
        Paint()
          ..color = BrandIdentity.champagneGold
          ..strokeWidth = 3.8
          ..style = PaintingStyle.stroke,
      );
    }

    // Crimson ratti seed accent dots on left pan
    final seedPaint = Paint()..color = const Color(0xFFDC2626);
    canvas.drawCircle(Offset(left.dx - 6, left.dy + h * 0.30), 4, seedPaint);
    canvas.drawCircle(Offset(left.dx + 5, left.dy + h * 0.30), 4, seedPaint);
  }

  void _paintWaterClock(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Concentric ripple rings
    final ringPaint = Paint()
      ..color = BrandIdentity.champagneGold.withValues(alpha: 0.22)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    canvas.drawCircle(Offset(w * 0.5, h * 0.56), h * 0.36, ringPaint);
    canvas.drawCircle(Offset(w * 0.5, h * 0.56), h * 0.25, ringPaint);

    // Wide water basin
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(w * 0.5, h * 0.68), width: w * 0.58, height: h * 0.34),
        const Radius.circular(18),
      ),
      Paint()..color = BrandIdentity.royalPurple.withValues(alpha: 0.6),
    );

    // Floating copper/gold bowl
    final bowl = Path()
      ..moveTo(w * 0.34, h * 0.48)
      ..quadraticBezierTo(w * 0.5, h * 0.74, w * 0.66, h * 0.48);
    canvas.drawPath(
      bowl,
      Paint()
        ..color = BrandIdentity.burnishedGold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4.6
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      Offset(w * 0.31, h * 0.48),
      Offset(w * 0.69, h * 0.48),
      Paint()
        ..color = BrandIdentity.champagneGold
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round,
    );

    // Rising droplet above pinhole
    canvas.drawCircle(
      Offset(w * 0.5, h * 0.34),
      5,
      Paint()..color = BrandIdentity.warmCream,
    );
  }

  @override
  bool shouldRepaint(covariant _StoryArtPainter oldDelegate) =>
      oldDelegate.type != type;
}
