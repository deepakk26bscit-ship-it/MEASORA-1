import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/brand_identity.dart';

/// Animated educational vector illustrations for MEASORA onboarding slides.
enum OnboardingArtworkType { precision, compare, learnAndSave }

class OnboardingIllustration extends StatefulWidget {
  const OnboardingIllustration({
    super.key,
    required this.type,
    this.size = 230,
  });

  final OnboardingArtworkType type;
  final double size;

  @override
  State<OnboardingIllustration> createState() => _OnboardingIllustrationState();
}

class _OnboardingIllustrationState extends State<OnboardingIllustration>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final t = Curves.easeInOut.transform(_controller.value);
          return CustomPaint(
            size: Size.square(widget.size),
            painter: switch (widget.type) {
              OnboardingArtworkType.precision => _PrecisionPainter(progress: t),
              OnboardingArtworkType.compare => _ComparePainter(progress: t),
              OnboardingArtworkType.learnAndSave =>
                _LearnAndSavePainter(progress: t),
            },
          );
        },
      ),
    );
  }
}

/// Slide 1: Animated ruler, caliper brackets, and glowing gold span indicator.
class _PrecisionPainter extends CustomPainter {
  const _PrecisionPainter({required this.progress});
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final center = Offset(w * 0.5, h * 0.5);

    // Subtle concentric backdrop rings
    final ringPaint = Paint()
      ..color = BrandIdentity.champagneGold.withValues(alpha: 0.14)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawCircle(center, w * (0.38 + progress * 0.03), ringPaint);
    canvas.drawCircle(center, w * (0.28 + (1 - progress) * 0.02), ringPaint);

    // Rounded cream ruler bar
    final rulerRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(w * 0.5, h * 0.55), width: w * 0.78, height: h * 0.22),
      const Radius.circular(18),
    );
    canvas.drawRRect(
      rulerRect,
      Paint()..color = BrandIdentity.warmCream.withValues(alpha: 0.96),
    );
    canvas.drawRRect(
      rulerRect,
      Paint()
        ..color = BrandIdentity.burnishedGold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    // Ruler calibration tick marks
    final tickPaint = Paint()
      ..color = BrandIdentity.deepIndigo
      ..strokeCap = StrokeCap.round;
    const tickCount = 13;
    final startX = w * 0.17;
    final spacing = (w * 0.66) / (tickCount - 1);
    for (var i = 0; i < tickCount; i++) {
      final x = startX + spacing * i;
      final isMajor = i % 3 == 0;
      tickPaint.strokeWidth = isMajor ? 2.6 : 1.6;
      final tickLen = isMajor ? h * 0.085 : h * 0.048;
      canvas.drawLine(
        Offset(x, h * 0.44),
        Offset(x, h * 0.44 + tickLen),
        tickPaint,
      );
    }

    // Animated gold caliper bracket sliding across the ruler
    final spanEnd = w * (0.48 + progress * 0.24);
    final spanStart = w * 0.24;
    final spanPaint = Paint()
      ..color = BrandIdentity.burnishedGold
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(spanStart, h * 0.34), Offset(spanEnd, h * 0.34), spanPaint);
    canvas.drawLine(Offset(spanStart, h * 0.30), Offset(spanStart, h * 0.44), spanPaint);
    canvas.drawLine(Offset(spanEnd, h * 0.30), Offset(spanEnd, h * 0.44), spanPaint);

    // Floating focal dot at caliper apex
    canvas.drawCircle(
      Offset((spanStart + spanEnd) / 2, h * 0.34),
      6.5,
      Paint()..color = BrandIdentity.champagneGold,
    );
    canvas.drawCircle(
      Offset((spanStart + spanEnd) / 2, h * 0.34),
      3,
      Paint()..color = BrandIdentity.deepIndigo,
    );

    // Subtle geometric accent stars
    _drawDiamond(canvas, Offset(w * 0.18, h * 0.25), 5 + progress * 2);
    _drawDiamond(canvas, Offset(w * 0.83, h * 0.77), 4.5 + (1 - progress) * 2);
  }

  @override
  bool shouldRepaint(covariant _PrecisionPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// Slide 2: Animated dual measurement bars and golden ratio arc.
class _ComparePainter extends CustomPainter {
  const _ComparePainter({required this.progress});
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Cream frame base plate
    final baseRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(w * 0.5, h * 0.53), width: w * 0.78, height: h * 0.62),
      const Radius.circular(24),
    );
    canvas.drawRRect(
      baseRect,
      Paint()..color = BrandIdentity.warmCream.withValues(alpha: 0.12),
    );
    canvas.drawRRect(
      baseRect,
      Paint()
        ..color = BrandIdentity.champagneGold.withValues(alpha: 0.4)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );

    // Subtle grid lines
    final gridPaint = Paint()
      ..color = BrandIdentity.warmCream.withValues(alpha: 0.18)
      ..strokeWidth = 1;
    for (var i = 1; i <= 3; i++) {
      final y = h * (0.30 + i * 0.12);
      canvas.drawLine(Offset(w * 0.18, y), Offset(w * 0.82, y), gridPaint);
    }

    // Animated Bar A (Warm Cream)
    final barAHeight = h * (0.24 + progress * 0.08);
    final barARect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.27, h * 0.74 - barAHeight, w * 0.16, barAHeight),
      const Radius.circular(12),
    );
    canvas.drawRRect(barARect, Paint()..color = BrandIdentity.warmCream);

    // Animated Bar B (Burnished Gold)
    final barBHeight = h * (0.38 + (1 - progress) * 0.09);
    final barBRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.57, h * 0.74 - barBHeight, w * 0.16, barBHeight),
      const Radius.circular(12),
    );
    canvas.drawRRect(
      barBRect,
      Paint()
        ..shader = BrandIdentity.goldGradient.createShader(barBRect.outerRect),
    );

    // Connecting ratio arc between tops of both bars
    final p1 = Offset(w * 0.35, h * 0.74 - barAHeight - 8);
    final p2 = Offset(w * 0.65, h * 0.74 - barBHeight - 8);
    final arcPath = Path()
      ..moveTo(p1.dx, p1.dy)
      ..quadraticBezierTo(w * 0.5, math.min(p1.dy, p2.dy) - 24, p2.dx, p2.dy);
    canvas.drawPath(
      arcPath,
      Paint()
        ..color = BrandIdentity.champagneGold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..strokeCap = StrokeCap.round,
    );

    // Baseline
    canvas.drawLine(
      Offset(w * 0.20, h * 0.74),
      Offset(w * 0.80, h * 0.74),
      Paint()
        ..color = BrandIdentity.warmCream.withValues(alpha: 0.75)
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round,
    );

    _drawDiamond(canvas, Offset(w * 0.50, h * 0.18), 5 + progress * 1.8);
  }

  @override
  bool shouldRepaint(covariant _ComparePainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// Slide 3: Animated stacked knowledge cards with pulsing gold verification badge.
class _LearnAndSavePainter extends CustomPainter {
  const _LearnAndSavePainter({required this.progress});
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final lift = progress * 6;

    // Back stacked card (Indigo-Gold outline)
    final backRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(w * 0.56, h * 0.48 - lift * 0.5), width: w * 0.54, height: h * 0.50),
      const Radius.circular(20),
    );
    canvas.drawRRect(
      backRect,
      Paint()..color = BrandIdentity.richIndigo.withValues(alpha: 0.75),
    );
    canvas.drawRRect(
      backRect,
      Paint()
        ..color = BrandIdentity.champagneGold.withValues(alpha: 0.45)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );

    // Front stacked card (Warm Cream)
    final frontRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(w * 0.45, h * 0.54 - lift), width: w * 0.56, height: h * 0.52),
      const Radius.circular(22),
    );
    canvas.drawRRect(frontRect, Paint()..color = BrandIdentity.warmCream);
    canvas.drawRRect(
      frontRect,
      Paint()
        ..color = BrandIdentity.burnishedGold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    // Simulated crisp typography lines inside card
    final linePaint = Paint()
      ..color = BrandIdentity.deepIndigo.withValues(alpha: 0.25)
      ..strokeWidth = 4.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(w * 0.27, h * 0.40 - lift), Offset(w * 0.54, h * 0.40 - lift), linePaint);
    canvas.drawLine(Offset(w * 0.27, h * 0.49 - lift), Offset(w * 0.62, h * 0.49 - lift), linePaint);
    canvas.drawLine(Offset(w * 0.27, h * 0.57 - lift), Offset(w * 0.58, h * 0.57 - lift), linePaint);
    canvas.drawLine(Offset(w * 0.27, h * 0.65 - lift), Offset(w * 0.46, h * 0.65 - lift), linePaint);

    // Pulsing gold verification badge
    final badgeCenter = Offset(w * 0.68, h * 0.70 - lift * 0.6);
    canvas.drawCircle(
      badgeCenter,
      24 + progress * 6,
      Paint()..color = BrandIdentity.champagneGold.withValues(alpha: 0.22),
    );
    canvas.drawCircle(
      badgeCenter,
      21,
      Paint()
        ..shader = BrandIdentity.goldGradient.createShader(
          Rect.fromCircle(center: badgeCenter, radius: 21),
        ),
    );

    final checkPath = Path()
      ..moveTo(badgeCenter.dx - 8, badgeCenter.dy + 1)
      ..lineTo(badgeCenter.dx - 2, badgeCenter.dy + 7)
      ..lineTo(badgeCenter.dx + 9, badgeCenter.dy - 6);
    canvas.drawPath(
      checkPath,
      Paint()
        ..color = BrandIdentity.midnightIndigo
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    _drawDiamond(canvas, Offset(w * 0.20, h * 0.25), 5 + (1 - progress) * 2);
  }

  @override
  bool shouldRepaint(covariant _LearnAndSavePainter oldDelegate) =>
      oldDelegate.progress != progress;
}

void _drawDiamond(Canvas canvas, Offset center, double radius) {
  final path = Path()
    ..moveTo(center.dx, center.dy - radius)
    ..lineTo(center.dx + radius, center.dy)
    ..lineTo(center.dx, center.dy + radius)
    ..lineTo(center.dx - radius, center.dy)
    ..close();
  canvas.drawPath(path, Paint()..color = BrandIdentity.champagneGold);
}
