import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/brand_identity.dart';

/// Animated infographic showing the classical Indian body-to-distance scale ladder:
/// Angula -> Hasta -> Dhanusha -> Krosa -> Yojana.
class BodyScaleDiagram extends StatefulWidget {
  const BodyScaleDiagram({super.key, this.height = 176});

  final double height;

  @override
  State<BodyScaleDiagram> createState() => _BodyScaleDiagramState();
}

class _BodyScaleDiagramState extends State<BodyScaleDiagram>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => CustomPaint(
            painter: _BodyScalePainter(
              progress: Curves.easeInOut.transform(_controller.value),
            ),
          ),
        ),
      ),
    );
  }
}

class _BodyScalePainter extends CustomPainter {
  const _BodyScalePainter({required this.progress});
  final double progress;

  static const _steps = [
    ('Angula', '≈ 1.9 cm', 0.22),
    ('Hasta', '×24', 0.40),
    ('Dhanusha', '×4', 0.58),
    ('Krosa', '×2000', 0.78),
    ('Yojana', '×4', 0.96),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final baseY = h * 0.74;
    final gap = w / _steps.length;

    // Baseline
    canvas.drawLine(
      Offset(gap * 0.35, baseY),
      Offset(w - gap * 0.35, baseY),
      Paint()
        ..color = BrandIdentity.burnishedGold.withValues(alpha: 0.45)
        ..strokeWidth = 1.6,
    );

    final activeIndex = (progress * (_steps.length - 0.01)).floor();

    for (var i = 0; i < _steps.length; i++) {
      final (label, mult, heightRatio) = _steps[i];
      final cx = gap * (i + 0.5);
      final barH = (h * 0.50) * heightRatio;
      final isHighlighted = i == activeIndex;
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - gap * 0.28, baseY - barH, gap * 0.56, barH),
        const Radius.circular(10),
      );

      final paint = Paint()
        ..shader = (isHighlighted
                ? BrandIdentity.goldGradient
                : BrandIdentity.heroGradient)
            .createShader(rect.outerRect);
      canvas.drawRRect(rect, paint);

      // Node dot above bar
      canvas.drawCircle(
        Offset(cx, baseY - barH - 9),
        isHighlighted ? 5.2 : 3.5,
        Paint()
          ..color = isHighlighted
              ? BrandIdentity.champagneGold
              : BrandIdentity.royalPurple.withValues(alpha: 0.55),
      );

      // Label below baseline
      _drawText(
        canvas,
        label,
        Offset(cx, baseY + 14),
        TextStyle(
          fontSize: 10.5,
          fontWeight: isHighlighted ? FontWeight.w800 : FontWeight.w600,
          color: BrandIdentity.deepIndigo,
        ),
      );

      // Multiplier badge above node
      _drawText(
        canvas,
        mult,
        Offset(cx, baseY - barH - 22),
        TextStyle(
          fontSize: 9.5,
          fontWeight: FontWeight.w700,
          color: isHighlighted
              ? BrandIdentity.mutedGold
              : BrandIdentity.richIndigo.withValues(alpha: 0.72),
        ),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BodyScalePainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// Animated proportional diagram comparing traditional Indian land area units.
class LandAreaDiagram extends StatefulWidget {
  const LandAreaDiagram({super.key, this.height = 176});

  final double height;

  @override
  State<LandAreaDiagram> createState() => _LandAreaDiagramState();
}

class _LandAreaDiagramState extends State<LandAreaDiagram>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => CustomPaint(
            painter: _LandAreaPainter(
              progress: Curves.easeInOut.transform(_controller.value),
            ),
          ),
        ),
      ),
    );
  }
}

class _LandAreaPainter extends CustomPainter {
  const _LandAreaPainter({required this.progress});
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final pad = 12.0;

    // Outer container representing 1 Bigha (WB ~ 1,338 m²)
    final outer = RRect.fromRectAndRadius(
      Rect.fromLTWH(pad, pad, w - pad * 2, h - pad * 2 - 20),
      const Radius.circular(18),
    );
    canvas.drawRRect(
      outer,
      Paint()..color = BrandIdentity.deepIndigo.withValues(alpha: 0.90),
    );
    canvas.drawRRect(
      outer,
      Paint()
        ..color = BrandIdentity.burnishedGold.withValues(alpha: 0.65)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );

    // Subtle grid lines
    final gridPaint = Paint()
      ..color = BrandIdentity.warmCream.withValues(alpha: 0.08)
      ..strokeWidth = 1;
    for (var i = 1; i < 6; i++) {
      final gx = pad + ((w - pad * 2) / 6) * i;
      canvas.drawLine(Offset(gx, pad), Offset(gx, h - pad - 20), gridPaint);
    }

    // 1 Ground (~223 m²) nested tile
    final groundW = (w - pad * 2) * (0.44 + progress * 0.02);
    final groundH = (h - pad * 2 - 20) * (0.58 + progress * 0.02);
    final ground = RRect.fromRectAndRadius(
      Rect.fromLTWH(pad + 14, h - pad - 34 - groundH, groundW, groundH),
      const Radius.circular(12),
    );
    canvas.drawRRect(
      ground,
      Paint()..color = BrandIdentity.royalPurple.withValues(alpha: 0.92),
    );
    _drawText(
      canvas,
      '1 Ground · 223 m²',
      Offset(pad + 14 + groundW * 0.5, h - pad - 34 - groundH + 14),
      const TextStyle(
        fontSize: 9.5,
        fontWeight: FontWeight.w700,
        color: BrandIdentity.warmCream,
      ),
    );

    // 1 Guntha (~101 m²) nested tile
    final gunthaW = groundW * 0.64;
    final gunthaH = groundH * 0.52;
    final guntha = RRect.fromRectAndRadius(
      Rect.fromLTWH(pad + 22, h - pad - 42 - gunthaH, gunthaW, gunthaH),
      const Radius.circular(10),
    );
    canvas.drawRRect(
      guntha,
      Paint()..color = BrandIdentity.champagneGold.withValues(alpha: 0.95),
    );
    _drawText(
      canvas,
      '1 Guntha · 101 m²',
      Offset(pad + 22 + gunthaW * 0.5, h - pad - 42 - gunthaH * 0.5),
      const TextStyle(
        fontSize: 9,
        fontWeight: FontWeight.w800,
        color: BrandIdentity.midnightIndigo,
      ),
    );

    // 1 Cent (~40.5 m²) pill callout on right side
    final cent = RRect.fromRectAndRadius(
      Rect.fromLTWH(w - pad - 102, h - pad - 82, 88, 48),
      const Radius.circular(12),
    );
    canvas.drawRRect(
      cent,
      Paint()..color = BrandIdentity.warmCream,
    );
    _drawText(
      canvas,
      '1 Cent',
      Offset(cent.left + 44, cent.top + 17),
      const TextStyle(
        fontSize: 10.5,
        fontWeight: FontWeight.w800,
        color: BrandIdentity.deepIndigo,
      ),
    );
    _drawText(
      canvas,
      '40.47 m²',
      Offset(cent.left + 44, cent.top + 32),
      const TextStyle(
        fontSize: 9.5,
        fontWeight: FontWeight.w700,
        color: BrandIdentity.royalPurple,
      ),
    );

    // Caption under outer frame
    _drawText(
      canvas,
      'Outer frame: 1 Bigha (WB ≈ 1,338 m²) — not strictly to 1:1 scale',
      Offset(w * 0.5, h - 10),
      TextStyle(
        fontSize: 9.5,
        fontWeight: FontWeight.w600,
        color: BrandIdentity.richIndigo.withValues(alpha: 0.72),
      ),
    );
  }

  @override
  bool shouldRepaint(covariant _LandAreaPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// Animated circular diagram showing a 24-hour solar day divided into 8 Praharas.
class DayWheelDiagram extends StatefulWidget {
  const DayWheelDiagram({super.key, this.size = 190});

  final double size;

  @override
  State<DayWheelDiagram> createState() => _DayWheelDiagramState();
}

class _DayWheelDiagramState extends State<DayWheelDiagram>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 9),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => CustomPaint(
            painter: _DayWheelPainter(angle: _controller.value * 2 * math.pi),
          ),
        ),
      ),
    );
  }
}

class _DayWheelPainter extends CustomPainter {
  const _DayWheelPainter({required this.angle});
  final double angle;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.39;

    // 8 Prahara segments
    const segments = 8;
    const sweep = (2 * math.pi) / segments;
    for (var i = 0; i < segments; i++) {
      final isDay = i < 4;
      final start = -math.pi / 2 + i * sweep;
      final paint = Paint()
        ..color = isDay
            ? (i.isEven
                ? BrandIdentity.burnishedGold
                : BrandIdentity.champagneGold)
            : (i.isEven
                ? BrandIdentity.deepIndigo
                : BrandIdentity.royalPurple)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 18;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        start + 0.04,
        sweep - 0.08,
        false,
        paint,
      );
    }

    // Orbiting solar indicator
    final markerAngle = -math.pi / 2 + angle;
    final markerPos = Offset(
      center.dx + math.cos(markerAngle) * radius,
      center.dy + math.sin(markerAngle) * radius,
    );
    canvas.drawCircle(
      markerPos,
      8.5,
      Paint()..color = BrandIdentity.warmCream,
    );
    canvas.drawCircle(
      markerPos,
      4.5,
      Paint()..color = BrandIdentity.deepIndigo,
    );

    // Center hub
    canvas.drawCircle(
      center,
      radius * 0.62,
      Paint()..color = BrandIdentity.midnightIndigo,
    );
    _drawText(
      canvas,
      '8 Praharas',
      Offset(center.dx, center.dy - 9),
      const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w800,
        color: BrandIdentity.champagneGold,
      ),
    );
    _drawText(
      canvas,
      '60 Ghatis · 24h',
      Offset(center.dx, center.dy + 9),
      const TextStyle(
        fontSize: 9.5,
        fontWeight: FontWeight.w600,
        color: BrandIdentity.warmCream,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant _DayWheelPainter oldDelegate) =>
      oldDelegate.angle != angle;
}

void _drawText(Canvas canvas, String text, Offset center, TextStyle style) {
  final painter = TextPainter(
    text: TextSpan(text: text, style: style),
    textAlign: TextAlign.center,
    textDirection: TextDirection.ltr,
  )..layout();
  painter.paint(
    canvas,
    Offset(center.dx - painter.width / 2, center.dy - painter.height / 2),
  );
}
