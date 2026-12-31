import 'package:material_ui/material_ui.dart';

import '../models/conversion_rates.dart';
import '../models/indian_unit_system.dart';
import '../models/measurement_record.dart';
import '../providers/measora_controller.dart';
import '../theme/brand_identity.dart';
import '../utils/formatters.dart';
import '../widgets/section_card.dart';
import '../widgets/visual_comparison_card.dart';

enum _CompareMode { converter, compare }

/// Interactive traditional-to-modern measurement converter and side-by-side comparator.
class CompareScreen extends StatefulWidget {
  const CompareScreen({super.key, required this.controller});

  final MeasoraController controller;

  @override
  State<CompareScreen> createState() => _CompareScreenState();
}

class _CompareScreenState extends State<CompareScreen> {
  _CompareMode _mode = _CompareMode.converter;

  // Converter state
  IndianUnitCategory _category = IndianUnitCategory.area;
  int _tradIndex = 2; // Ground (TN)
  int _modernIndex = 1; // Square Feet
  bool _traditionalToModern = true;
  final _inputController = TextEditingController(text: '1');

  // Side-by-side compare state
  final _firstController = TextEditingController(text: '12');
  final _secondController = TextEditingController(text: '18');

  @override
  void dispose() {
    _inputController.dispose();
    _firstController.dispose();
    _secondController.dispose();
    super.dispose();
  }

  List<ConvertibleUnit> get _tradList =>
      ConversionCatalog.traditionalUnits[_category]!;
  List<ConvertibleUnit> get _modList =>
      ConversionCatalog.modernUnits[_category]!;

  void _selectCategory(IndianUnitCategory category) {
    setState(() {
      _category = category;
      _tradIndex = 0;
      _modernIndex = 0;
    });
  }

  Future<void> _saveConversion(
    double result,
    ConvertibleUnit from,
    ConvertibleUnit to,
    double input,
  ) async {
    final record = MeasurementRecord(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: '${Formatters.number(input)} ${from.label} → ${to.label}',
      category: _category.label,
      primaryValue: double.parse(result.toStringAsFixed(3)),
      primaryUnit: to.symbol,
      createdAt: DateTime.now(),
      notes: 'Converted via MEASORA Traditional Converter',
    );
    await widget.controller.addRecord(record);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Conversion saved to your library.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Compare & Convert')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        children: [
          SegmentedButton<_CompareMode>(
            segments: const [
              ButtonSegment(
                value: _CompareMode.converter,
                icon: Icon(Icons.swap_horiz_rounded, size: 18),
                label: Text('Convert'),
              ),
              ButtonSegment(
                value: _CompareMode.compare,
                icon: Icon(Icons.compare_arrows_rounded, size: 18),
                label: Text('Compare'),
              ),
            ],
            selected: {_mode},
            onSelectionChanged: (sel) => setState(() => _mode = sel.first),
          ),
          const SizedBox(height: 16),
          if (_mode == _CompareMode.converter)
            _buildConverter(context)
          else
            _buildComparator(context),
        ],
      ),
    );
  }

  Widget _buildConverter(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    final trad = _tradList[_tradIndex.clamp(0, _tradList.length - 1)];
    final mod = _modList[_modernIndex.clamp(0, _modList.length - 1)];
    final from = _traditionalToModern ? trad : mod;
    final to = _traditionalToModern ? mod : trad;

    final rawInput = double.tryParse(_inputController.text.trim()) ?? 0;
    final result = ConversionCatalog.convert(value: rawInput, from: from, to: to);
    final oneUnitFactor =
        ConversionCatalog.convert(value: 1, from: from, to: to);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Category chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: IndianUnitCategory.values
                .map(
                  (cat) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(cat.label),
                      selected: _category == cat,
                      onSelected: (_) => _selectCategory(cat),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 14),

        // Converter Input Card
        SectionCard(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _traditionalToModern
                          ? 'Traditional → Modern'
                          : 'Modern → Traditional',
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: () => setState(
                      () => _traditionalToModern = !_traditionalToModern,
                    ),
                    icon: const Icon(Icons.swap_vert_rounded, size: 18),
                    label: const Text('Swap'),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<int>(
                key: ValueKey('from_${_category.name}_$_traditionalToModern'),
                initialValue: _traditionalToModern ? _tradIndex : _modernIndex,
                decoration: InputDecoration(
                  labelText: _traditionalToModern
                      ? 'From (Traditional)'
                      : 'From (Modern)',
                ),
                items: List.generate(
                  _traditionalToModern ? _tradList.length : _modList.length,
                  (i) => DropdownMenuItem(
                    value: i,
                    child: Text(
                      _traditionalToModern
                          ? _tradList[i].label
                          : _modList[i].label,
                    ),
                  ),
                ),
                onChanged: (idx) {
                  if (idx == null) return;
                  setState(() {
                    if (_traditionalToModern) {
                      _tradIndex = idx;
                    } else {
                      _modernIndex = idx;
                    }
                  });
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                key: ValueKey('to_${_category.name}_$_traditionalToModern'),
                initialValue: _traditionalToModern ? _modernIndex : _tradIndex,
                decoration: InputDecoration(
                  labelText: _traditionalToModern
                      ? 'To (Modern)'
                      : 'To (Traditional)',
                ),
                items: List.generate(
                  _traditionalToModern ? _modList.length : _tradList.length,
                  (i) => DropdownMenuItem(
                    value: i,
                    child: Text(
                      _traditionalToModern
                          ? _modList[i].label
                          : _tradList[i].label,
                    ),
                  ),
                ),
                onChanged: (idx) {
                  if (idx == null) return;
                  setState(() {
                    if (_traditionalToModern) {
                      _modernIndex = idx;
                    } else {
                      _tradIndex = idx;
                    }
                  });
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _inputController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'Enter value (${from.symbol})',
                ),
                onChanged: (_) => setState(() {}),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Luxury Result Spotlight Card
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: BrandIdentity.heroGradient,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: BrandIdentity.burnishedGold.withValues(alpha: 0.5),
              width: 1.2,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'CONVERTED RESULT',
                style: textTheme.labelMedium?.copyWith(
                  color: BrandIdentity.champagneGold,
                  letterSpacing: 1.4,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '${Formatters.number(result, decimals: 3)} ${to.symbol}',
                style: textTheme.displaySmall?.copyWith(
                  color: BrandIdentity.warmCream,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '1 ${from.label} ≈ ${Formatters.number(oneUnitFactor, decimals: 4)} ${to.label}',
                style: textTheme.bodySmall?.copyWith(
                  color: BrandIdentity.softCream.withValues(alpha: 0.8),
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: rawInput > 0
                    ? () => _saveConversion(result, from, to, rawInput)
                    : null,
                style: FilledButton.styleFrom(
                  backgroundColor: BrandIdentity.burnishedGold,
                  foregroundColor: BrandIdentity.midnightIndigo,
                ),
                icon: const Icon(Icons.bookmark_add_outlined, size: 18),
                label: const Text('Save conversion'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        VisualComparisonCard(
          title: 'Single-unit scale comparison',
          firstLabel: '1 ${from.label}',
          firstValue: from.toBaseFactor,
          firstValueText: '${Formatters.number(from.toBaseFactor, decimals: 3)} base',
          secondLabel: '1 ${to.label}',
          secondValue: to.toBaseFactor,
          secondValueText: '${Formatters.number(to.toBaseFactor, decimals: 3)} base',
          caption: 'Bar lengths compare the real physical size of 1 unit of each system.',
        ),
        const SizedBox(height: 18),
        const TraditionalVsModernGallery(),
        const SizedBox(height: 10),
        Text(
          'Note: Historical regional units (such as Bigha and Padi) vary slightly by district; standard reference factors are shown.',
          style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _buildComparator(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final a = double.tryParse(_firstController.text.trim()) ?? 0;
    final b = double.tryParse(_secondController.text.trim()) ?? 0;
    final diff = (b - a).abs();
    final ratio = (a > 0 && b > 0) ? (b / a) : 0.0;
    final unit = widget.controller.unitSystem.name == 'metric' ? 'm' : 'ft';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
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
                decoration: InputDecoration(labelText: 'Second value ($unit)'),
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
        const SizedBox(height: 14),
        VisualComparisonCard(
          title: 'Live visual scale',
          firstLabel: 'First value',
          firstValue: a,
          firstValueText: '${Formatters.number(a)} $unit',
          secondLabel: 'Second value',
          secondValue: b,
          secondValueText: '${Formatters.number(b)} $unit',
          caption: ratio > 0
              ? 'Second value is ${Formatters.number(ratio)}× the first.'
              : 'Enter positive values to compare bars proportionally.',
        ),
        const SizedBox(height: 18),
        const TraditionalVsModernGallery(),
      ],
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
