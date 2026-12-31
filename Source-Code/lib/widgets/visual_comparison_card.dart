import 'package:material_ui/material_ui.dart';

import '../theme/brand_identity.dart';
import 'section_card.dart';

/// Animated dual-bar visual comparison card for two values.
class VisualComparisonCard extends StatelessWidget {
  const VisualComparisonCard({
    super.key,
    required this.title,
    required this.firstLabel,
    required this.firstValue,
    required this.firstValueText,
    required this.secondLabel,
    required this.secondValue,
    required this.secondValueText,
    this.caption,
  });

  final String title;
  final String firstLabel;
  final double firstValue;
  final String firstValueText;
  final String secondLabel;
  final double secondValue;
  final String secondValueText;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final maxVal = [firstValue.abs(), secondValue.abs(), 0.0001]
        .reduce((a, b) => a > b ? a : b);
    final firstFactor = (firstValue.abs() / maxVal).clamp(0.06, 1.0);
    final secondFactor = (secondValue.abs() / maxVal).clamp(0.06, 1.0);

    return SectionCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.bar_chart_rounded, color: colors.secondary, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _AnimatedBarRow(
            label: firstLabel,
            valueText: firstValueText,
            factor: firstFactor,
            gradient: BrandIdentity.heroGradient,
          ),
          const SizedBox(height: 12),
          _AnimatedBarRow(
            label: secondLabel,
            valueText: secondValueText,
            factor: secondFactor,
            gradient: BrandIdentity.goldGradient,
          ),
          if (caption != null) ...[
            const SizedBox(height: 12),
            Text(
              caption!,
              style: textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _AnimatedBarRow extends StatelessWidget {
  const _AnimatedBarRow({
    required this.label,
    required this.valueText,
    required this.factor,
    required this.gradient,
  });

  final String label;
  final String valueText;
  final double factor;
  final Gradient gradient;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Text(
              valueText,
              style: textTheme.bodySmall?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          height: 14,
          width: double.infinity,
          decoration: BoxDecoration(
            color: colors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(99),
          ),
          alignment: Alignment.centerLeft,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.06, end: factor),
            duration: const Duration(milliseconds: 420),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) => FractionallySizedBox(
              widthFactor: value,
              child: Container(
                height: 14,
                decoration: BoxDecoration(
                  gradient: gradient,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Curated visual benchmark strip comparing iconic traditional vs modern pairs.
class TraditionalVsModernGallery extends StatelessWidget {
  const TraditionalVsModernGallery({super.key});

  static const _benchmarks = [
    _BenchmarkPair(
      title: 'Length: 1 Hasta vs 1 Foot',
      firstLabel: '1 Hasta (Muzham)',
      firstValue: 45.72,
      firstText: '45.7 cm',
      secondLabel: '1 Foot',
      secondValue: 30.48,
      secondText: '30.5 cm',
      caption: '1 Hasta is exactly 1.5 Feet (18 inches).',
    ),
    _BenchmarkPair(
      title: 'Weight: 1 Seer vs 1 Kilogram',
      firstLabel: '1 Seer (80 Tolas)',
      firstValue: 933.1,
      firstText: '933 g',
      secondLabel: '1 Kilogram',
      secondValue: 1000.0,
      secondText: '1,000 g',
      caption: '1 Seer is 93.3% of a modern kilogram.',
    ),
    _BenchmarkPair(
      title: 'Time: 1 Ghati vs 1 Hour',
      firstLabel: '1 Ghati (Danda)',
      firstValue: 24.0,
      firstText: '24 min',
      secondLabel: '1 Hour',
      secondValue: 60.0,
      secondText: '60 min',
      caption: '2.5 Ghatis equal exactly 1 modern hour.',
    ),
    _BenchmarkPair(
      title: 'Area: 1 Guntha vs 1 Cent',
      firstLabel: '1 Guntha',
      firstValue: 101.17,
      firstText: '101.2 m²',
      secondLabel: '1 Cent',
      secondValue: 40.47,
      secondText: '40.5 m²',
      caption: '1 Guntha is exactly 2.5 Cents.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'VISUAL BENCHMARKS',
          style: textTheme.labelMedium?.copyWith(
            color: colors.secondary,
            letterSpacing: 1.3,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Traditional vs. Modern at a glance',
          style: textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 12),
        ..._benchmarks.map(
          (pair) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: VisualComparisonCard(
              title: pair.title,
              firstLabel: pair.firstLabel,
              firstValue: pair.firstValue,
              firstValueText: pair.firstText,
              secondLabel: pair.secondLabel,
              secondValue: pair.secondValue,
              secondValueText: pair.secondText,
              caption: pair.caption,
            ),
          ),
        ),
      ],
    );
  }
}

class _BenchmarkPair {
  const _BenchmarkPair({
    required this.title,
    required this.firstLabel,
    required this.firstValue,
    required this.firstText,
    required this.secondLabel,
    required this.secondValue,
    required this.secondText,
    required this.caption,
  });

  final String title;
  final String firstLabel;
  final double firstValue;
  final String firstText;
  final String secondLabel;
  final double secondValue;
  final String secondText;
  final String caption;
}
