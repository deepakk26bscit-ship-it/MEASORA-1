import 'package:material_ui/material_ui.dart';

import '../providers/measora_controller.dart';
import '../theme/brand_identity.dart';
import '../utils/formatters.dart';
import '../widgets/section_card.dart';

/// Compare two numeric measurements side by side with difference and ratio.
class CompareScreen extends StatefulWidget {
  const CompareScreen({super.key, required this.controller});

  final MeasoraController controller;

  @override
  State<CompareScreen> createState() => _CompareScreenState();
}

class _CompareScreenState extends State<CompareScreen> {
  final _firstController = TextEditingController(text: '12');
  final _secondController = TextEditingController(text: '18');

  @override
  void dispose() {
    _firstController.dispose();
    _secondController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    final a = double.tryParse(_firstController.text.trim()) ?? 0;
    final b = double.tryParse(_secondController.text.trim()) ?? 0;
    final diff = (b - a).abs();
    final ratio = (a > 0 && b > 0) ? (b / a) : 0.0;
    final unit = widget.controller.unitSystem.name == 'metric' ? 'm' : 'ft';

    return Scaffold(
      appBar: AppBar(title: const Text('Compare')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          SectionCard(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Side-by-side values',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _firstController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(labelText: 'First value ($unit)'),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _secondController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration:
                      InputDecoration(labelText: 'Second value ($unit)'),
                  onChanged: (_) => setState(() {}),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: BrandIdentity.heroGradient,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: BrandIdentity.burnishedGold.withValues(alpha: 0.45),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'COMPARISON SUMMARY',
                  style: textTheme.labelMedium?.copyWith(
                    color: BrandIdentity.champagneGold,
                    letterSpacing: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _SummaryStat(
                        label: 'Difference',
                        value: '${Formatters.number(diff)} $unit',
                      ),
                    ),
                    Expanded(
                      child: _SummaryStat(
                        label: 'Ratio (B / A)',
                        value: ratio > 0 ? '${Formatters.number(ratio)}×' : '—',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  a == b
                      ? 'Both measurements are equal.'
                      : b > a
                          ? 'Second measurement is larger by ${Formatters.number(diff)} $unit.'
                          : 'First measurement is larger by ${Formatters.number(diff)} $unit.',
                  style: textTheme.bodySmall?.copyWith(
                    color: BrandIdentity.warmCream.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryStat extends StatelessWidget {
  const _SummaryStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.bodySmall?.copyWith(
            color: BrandIdentity.softCream.withValues(alpha: 0.72),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: textTheme.headlineSmall?.copyWith(
            color: BrandIdentity.warmCream,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
