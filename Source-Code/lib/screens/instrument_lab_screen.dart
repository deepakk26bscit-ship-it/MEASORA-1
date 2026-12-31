import 'package:material_ui/material_ui.dart';

import '../theme/brand_identity.dart';
import '../widgets/instrument_simulations.dart';

/// Interactive laboratory featuring simulations of historical measuring instruments.
class InstrumentLabScreen extends StatelessWidget {
  const InstrumentLabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Instrument Lab')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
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
                  'INTERACTIVE SIMULATIONS',
                  style: textTheme.labelMedium?.copyWith(
                    color: BrandIdentity.champagneGold,
                    letterSpacing: 1.4,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Historical Measuring Tools',
                  style: textTheme.titleLarge?.copyWith(
                    color: BrandIdentity.warmCream,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Experiment hands-on with a sinking water clock, an Angula caliper, and a traditional brass Tulā balance.',
                  style: textTheme.bodySmall?.copyWith(
                    color: BrandIdentity.softCream.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const GhatikaYantraSimulation(),
          const SizedBox(height: 14),
          const AngulaCaliperSimulation(),
          const SizedBox(height: 14),
          const TolaBalanceSimulation(),
        ],
      ),
    );
  }
}
