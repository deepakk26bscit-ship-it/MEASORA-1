import 'package:material_ui/material_ui.dart';

import '../theme/brand_identity.dart';

/// Scalable vector logo mark for MEASORA.
///
/// Draws a crisp geometric "M" monogram formed from precision caliper strokes
/// with a central mint-aqua measurement tick mark.
class MeasoraLogo extends StatelessWidget {
  const MeasoraLogo({
    super.key,
    this.size = 64,
    this.showBadge = true,
    this.showWordmark = false,
    this.onDark = false,
  });

  final double size;
  final bool showBadge;
  final bool showWordmark;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final mark = CustomPaint(
      size: Size.square(showBadge ? size * 0.62 : size),
      painter: _MeasoraMarkPainter(
        strokeColor: showBadge || onDark
            ? BrandIdentity.warmCream
            : BrandIdentity.deepIndigo,
        accentColor: showBadge || onDark
            ? BrandIdentity.champagneGold
            : BrandIdentity.burnishedGold,
      ),
    );

    final badge = showBadge
        ? Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              gradient: BrandIdentity.heroGradient,
              borderRadius: BorderRadius.circular(size * 0.26),
              border: Border.all(
                color: BrandIdentity.burnishedGold.withValues(alpha: 0.55),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: BrandIdentity.royalPurple.withValues(alpha: 0.28),
                  blurRadius: size * 0.24,
                  offset: Offset(0, size * 0.08),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: mark,
          )
        : mark;

    if (!showWordmark) {
      return badge;
    }

    final textColor = onDark
        ? BrandIdentity.warmCream
        : Theme.of(context).colorScheme.onSurface;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        badge,
        SizedBox(height: size * 0.2),
        Text(
          BrandIdentity.wordmark,
          style: TextStyle(
            fontSize: (size * 0.3).clamp(18.0, 36.0),
            fontWeight: FontWeight.w800,
            letterSpacing: 3.2,
            color: textColor,
          ),
        ),
      ],
    );
  }
}

class _MeasoraMarkPainter extends CustomPainter {
  const _MeasoraMarkPainter({
    required this.strokeColor,
    required this.accentColor,
  });

  final Color strokeColor;
  final Color accentColor;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final strokeWidth = w * 0.125;

    final mainPaint = Paint()
      ..color = strokeColor
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    // Geometric caliper "M" monogram
    final mPath = Path()
      ..moveTo(w * 0.14, h * 0.80)
      ..lineTo(w * 0.14, h * 0.22)
      ..lineTo(w * 0.50, h * 0.58)
      ..lineTo(w * 0.86, h * 0.22)
      ..lineTo(w * 0.86, h * 0.80);
    canvas.drawPath(mPath, mainPaint);

    // Subtle precision ruler base line
    final tickPaint = Paint()
      ..color = accentColor
      ..strokeWidth = strokeWidth * 0.68
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    // Central precision crosshair / calibration tick
    canvas.drawLine(
      Offset(w * 0.50, h * 0.69),
      Offset(w * 0.50, h * 0.84),
      tickPaint,
    );
    canvas.drawLine(
      Offset(w * 0.34, h * 0.84),
      Offset(w * 0.66, h * 0.84),
      tickPaint,
    );

    // Precision top dot marking the apex measurement point
    final dotPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(w * 0.50, h * 0.22), w * 0.068, dotPaint);
  }

  @override
  bool shouldRepaint(covariant _MeasoraMarkPainter oldDelegate) {
    return oldDelegate.strokeColor != strokeColor ||
        oldDelegate.accentColor != accentColor;
  }
}
