import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/brand_identity.dart';
import '../utils/formatters.dart';
import 'section_card.dart';

/// Interactive simulation of the classical Indian copper bowl water clock (Ghatika-Yantra).
class GhatikaYantraSimulation extends StatefulWidget {
  const GhatikaYantraSimulation({super.key});

  @override
  State<GhatikaYantraSimulation> createState() =>
      _GhatikaYantraSimulationState();
}

class _GhatikaYantraSimulationState extends State<GhatikaYantraSimulation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  double _progress = 0.35; // 0..1 within one 24-minute Ghati
  int _completedGhatis = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )
      ..addListener(() {
        if (!mounted) return;
        setState(() {
          _progress = _controller.value;
        });
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) {
          setState(() => _completedGhatis += 1);
          _controller.forward(from: 0);
        }
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    if (_controller.isAnimating) {
      _controller.stop();
    } else {
      _controller.forward(from: _progress >= 1.0 ? 0.0 : _progress);
    }
    setState(() {});
  }

  void _reset() {
    _controller.stop();
    setState(() {
      _progress = 0.0;
      _completedGhatis = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final minutes = _progress * 24.0;
    final vighatis = (_progress * 60.0).round();

    return SectionCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'WATER CLOCK · TIME',
            style: textTheme.labelMedium?.copyWith(
              color: colors.secondary,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Ghatika-Yantra (Sinking Bowl)',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 150,
            width: double.infinity,
            child: RepaintBoundary(
              child: CustomPaint(
                painter: _GhatikaPainter(progress: _progress),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${Formatters.number(minutes, decimals: 1)} / 24 min',
                style: textTheme.titleSmall?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                '$vighatis Vighatis · $_completedGhatis sunk',
                style: textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          Slider(
            value: _progress,
            onChanged: (value) {
              _controller.stop();
              setState(() => _progress = value);
            },
          ),
          Row(
            children: [
              FilledButton.icon(
                onPressed: _toggle,
                icon: Icon(
                  _controller.isAnimating
                      ? Icons.pause_rounded
                      : Icons.play_arrow_rounded,
                  size: 18,
                ),
                label: Text(_controller.isAnimating ? 'Pause' : 'Simulate'),
              ),
              const SizedBox(width: 10),
              TextButton.icon(
                onPressed: _reset,
                icon: const Icon(Icons.replay_rounded, size: 18),
                label: const Text('Reset'),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'A tiny bottom pinhole lets water trickle into the copper bowl until it sinks once every Ghati (24 minutes).',
            style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _GhatikaPainter extends CustomPainter {
  const _GhatikaPainter({required this.progress});
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Outer water basin
    final basinRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.14, h * 0.34, w * 0.72, h * 0.56),
      const Radius.circular(18),
    );
    canvas.drawRRect(
      basinRect,
      Paint()..color = BrandIdentity.deepIndigo.withValues(alpha: 0.9),
    );

    // Basin water level
    final waterRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.15, h * 0.44, w * 0.70, h * 0.45),
      const Radius.circular(14),
    );
    canvas.drawRRect(
      waterRect,
      Paint()..color = BrandIdentity.royalPurple.withValues(alpha: 0.55),
    );

    // Sinking copper/gold bowl position
    final bowlTop = h * (0.28 + progress * 0.30);
    final bowlRect = Rect.fromCenter(
      center: Offset(w * 0.5, bowlTop + 18),
      width: w * 0.34,
      height: 46,
    );
    final bowlPath = Path()
      ..moveTo(bowlRect.left, bowlRect.top)
      ..quadraticBezierTo(
        bowlRect.center.dx,
        bowlRect.bottom + 14,
        bowlRect.right,
        bowlRect.top,
      );

    // Water filling inside the bowl
    canvas.save();
    canvas.clipPath(bowlPath);
    final fillTop = bowlRect.bottom - (bowlRect.height * progress * 0.95);
    canvas.drawRect(
      Rect.fromLTWH(
        bowlRect.left,
        fillTop,
        bowlRect.width,
        bowlRect.bottom - fillTop + 20,
      ),
      Paint()..color = BrandIdentity.vividPurple.withValues(alpha: 0.85),
    );
    canvas.restore();

    // Bowl metallic rim & body stroke
    canvas.drawPath(
      bowlPath,
      Paint()
        ..color = BrandIdentity.burnishedGold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4.2
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      Offset(bowlRect.left - 4, bowlRect.top),
      Offset(bowlRect.right + 4, bowlRect.top),
      Paint()
        ..color = BrandIdentity.champagneGold
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round,
    );

    // Small rising drip indicator at pinhole
    if (progress > 0.02 && progress < 0.98) {
      canvas.drawCircle(
        Offset(w * 0.5, bowlTop + 34 - (progress * 10)),
        3,
        Paint()..color = BrandIdentity.warmCream.withValues(alpha: 0.85),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _GhatikaPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// Interactive proportional caliper scaling from 1 to 24 Angulas (1 Hasta).
class AngulaCaliperSimulation extends StatefulWidget {
  const AngulaCaliperSimulation({super.key});

  @override
  State<AngulaCaliperSimulation> createState() =>
      _AngulaCaliperSimulationState();
}

class _AngulaCaliperSimulationState extends State<AngulaCaliperSimulation> {
  double _angulas = 12;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final cm = _angulas * 1.905;
    final inches = cm / 2.54;
    final hastaFraction = _angulas / 24.0;

    return SectionCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'PROPORTIONAL CALIPER · LENGTH',
            style: textTheme.labelMedium?.copyWith(
              color: colors.secondary,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Angula to Hasta Caliper',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 110,
            width: double.infinity,
            child: RepaintBoundary(
              child: CustomPaint(
                painter: _CaliperPainter(fraction: hastaFraction),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${_angulas.round()} Angulas',
                style: textTheme.titleSmall?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                '${Formatters.number(cm, decimals: 1)} cm · ${Formatters.number(inches, decimals: 1)} in',
                style: textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          Slider(
            min: 1,
            max: 24,
            divisions: 23,
            value: _angulas,
            onChanged: (value) => setState(() => _angulas = value),
          ),
          Text(
            'Currently ${Formatters.number(hastaFraction * 100, decimals: 0)}% of 1 Hasta (24 Angulas = 45.7 cm).',
            style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _CaliperPainter extends CustomPainter {
  const _CaliperPainter({required this.fraction});
  final double fraction;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final startX = w * 0.08;
    final trackW = w * 0.84;
    final jawX = startX + trackW * fraction;

    // Cream ruler beam
    final beam = RRect.fromRectAndRadius(
      Rect.fromLTWH(startX, h * 0.46, trackW, 24),
      const Radius.circular(8),
    );
    canvas.drawRRect(beam, Paint()..color = BrandIdentity.softCream);
    canvas.drawRRect(
      beam,
      Paint()
        ..color = BrandIdentity.burnishedGold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );

    // 24 tick marks
    final tickPaint = Paint()..color = BrandIdentity.deepIndigo;
    for (var i = 0; i <= 24; i++) {
      final tx = startX + (trackW / 24) * i;
      final isMajor = i % 6 == 0;
      tickPaint.strokeWidth = isMajor ? 2.2 : 1.0;
      canvas.drawLine(
        Offset(tx, h * 0.46),
        Offset(tx, h * 0.46 + (isMajor ? 14 : 7)),
        tickPaint,
      );
    }

    // Active gold span
    canvas.drawLine(
      Offset(startX, h * 0.30),
      Offset(jawX, h * 0.30),
      Paint()
        ..color = BrandIdentity.royalPurple
        ..strokeWidth = 3.2
        ..strokeCap = StrokeCap.round,
    );

    // Fixed left jaw & sliding right jaw
    final jawPaint = Paint()
      ..color = BrandIdentity.deepIndigo
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(startX, h * 0.24), Offset(startX, h * 0.86), jawPaint);
    canvas.drawLine(
      Offset(jawX, h * 0.24),
      Offset(jawX, h * 0.86),
      Paint()
        ..color = BrandIdentity.burnishedGold
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _CaliperPainter oldDelegate) =>
      oldDelegate.fraction != fraction;
}

/// Interactive brass balance scale (Tula) comparing Tola weights against grams.
class TolaBalanceSimulation extends StatefulWidget {
  const TolaBalanceSimulation({super.key});

  @override
  State<TolaBalanceSimulation> createState() => _TolaBalanceSimulationState();
}

class _TolaBalanceSimulationState extends State<TolaBalanceSimulation> {
  double _tolas = 5;
  double _grams = 60;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final tolaGrams = _tolas * 11.6638;
    final diff = _grams - tolaGrams;
    final isBalanced = diff.abs() <= 2.5;
    final tiltRadians = (diff / 120.0).clamp(-0.24, 0.24);

    return SectionCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'BRASS BALANCE · MASS',
                      style: textTheme.labelMedium?.copyWith(
                        color: colors.secondary,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tulā Balance Scale',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: isBalanced
                      ? BrandIdentity.burnishedGold.withValues(alpha: 0.22)
                      : colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  isBalanced ? 'Balanced' : 'Adjusting',
                  style: textTheme.labelMedium?.copyWith(
                    color: isBalanced
                        ? BrandIdentity.mutedGold
                        : colors.onSurfaceVariant,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 136,
            width: double.infinity,
            child: RepaintBoundary(
              child: CustomPaint(
                painter: _BalancePainter(tilt: tiltRadians),
              ),
            ),
          ),
          Text(
            'Left Pan: ${_tolas.round()} Tolas (${Formatters.number(tolaGrams, decimals: 1)} g)',
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          Slider(
            min: 1,
            max: 10,
            divisions: 9,
            value: _tolas,
            onChanged: (value) => setState(() => _tolas = value),
          ),
          Text(
            'Right Pan: ${_grams.round()} g',
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          Slider(
            min: 10,
            max: 120,
            divisions: 110,
            value: _grams,
            onChanged: (value) => setState(() => _grams = value),
          ),
          Text(
            'Balance the brass beam: 1 Tola equals ≈ 11.66 g (96 Rattis).',
            style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _BalancePainter extends CustomPainter {
  const _BalancePainter({required this.tilt});
  final double tilt;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final pivot = Offset(w * 0.5, h * 0.30);
    final arm = w * 0.32;

    // Stand pillar & base
    final standPaint = Paint()
      ..color = BrandIdentity.deepIndigo
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(pivot, Offset(w * 0.5, h * 0.88), standPaint);
    canvas.drawLine(Offset(w * 0.36, h * 0.88), Offset(w * 0.64, h * 0.88), standPaint);

    // Tilting beam endpoints
    final dx = math.cos(tilt) * arm;
    final dy = math.sin(tilt) * arm;
    final left = Offset(pivot.dx - dx, pivot.dy - dy);
    final right = Offset(pivot.dx + dx, pivot.dy + dy);

    canvas.drawLine(
      left,
      right,
      Paint()
        ..color = BrandIdentity.burnishedGold
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round,
    );

    // Pivot cap
    canvas.drawCircle(pivot, 7, Paint()..color = BrandIdentity.champagneGold);
    canvas.drawCircle(pivot, 3.5, Paint()..color = BrandIdentity.midnightIndigo);

    // Left & right hanging pans
    _drawPan(canvas, left, BrandIdentity.royalPurple);
    _drawPan(canvas, right, BrandIdentity.burnishedGold);
  }

  void _drawPan(Canvas canvas, Offset hook, Color panColor) {
    final panCenter = Offset(hook.dx, hook.dy + 42);
    final cordPaint = Paint()
      ..color = BrandIdentity.richIndigo.withValues(alpha: 0.65)
      ..strokeWidth = 1.6;
    canvas.drawLine(hook, Offset(panCenter.dx - 22, panCenter.dy), cordPaint);
    canvas.drawLine(hook, Offset(panCenter.dx + 22, panCenter.dy), cordPaint);
    canvas.drawArc(
      Rect.fromCenter(center: panCenter, width: 48, height: 18),
      0,
      math.pi,
      false,
      Paint()
        ..color = panColor
        ..strokeWidth = 4
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _BalancePainter oldDelegate) =>
      oldDelegate.tilt != tilt;
}
