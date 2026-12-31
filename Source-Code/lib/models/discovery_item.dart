import 'package:material_ui/material_ui.dart';

/// Curated spotlight measurement displayed prominently on the Home dashboard.
class FeaturedMeasurement {
  const FeaturedMeasurement({
    required this.label,
    required this.title,
    required this.metricValue,
    required this.imperialValue,
    required this.subtitle,
    required this.fact,
  });

  final String label;
  final String title;
  final String metricValue;
  final String imperialValue;
  final String subtitle;
  final String fact;
}

/// Curated daily discovery card shown in the Home horizontal carousel.
class DailyDiscovery {
  const DailyDiscovery({
    required this.icon,
    required this.category,
    required this.title,
    required this.value,
    required this.summary,
    required this.detail,
  });

  final IconData icon;
  final String category;
  final String title;
  final String value;
  final String summary;
  final String detail;
}

/// Offline-first catalog of featured measurements and daily discoveries.
abstract final class DiscoveryCatalog {
  static const FeaturedMeasurement featured = FeaturedMeasurement(
    label: 'FEATURED MEASUREMENT',
    title: 'The Golden Ratio',
    metricValue: '1.618 φ',
    imperialValue: '1.618 φ',
    subtitle: 'Nature’s benchmark for visual harmony and proportion.',
    fact:
        'When a line is divided so the whole length divided by the longer part equals the longer part divided by the shorter part, the ratio is approximately 1.618.',
  );

  static const List<DailyDiscovery> dailyDiscoveries = [
    DailyDiscovery(
      icon: Icons.bolt_rounded,
      category: 'Physics',
      title: 'Light in 1 ns',
      value: '29.98 cm',
      summary: 'Distance light travels in a single nanosecond.',
      detail:
          'In vacuum, light travels at 299,792,458 m/s — roughly the length of a standard school ruler (about 11.8 inches) every billionth of a second.',
    ),
    DailyDiscovery(
      icon: Icons.directions_run_rounded,
      category: 'Distance',
      title: 'Standard Marathon',
      value: '42.195 km',
      summary: 'Exact official distance (26.22 mi) since 1908.',
      detail:
          'Set at the 1908 London Olympics from Windsor Castle to White City Stadium, the marathon distance was standardized globally by World Athletics in 1921.',
    ),
    DailyDiscovery(
      icon: Icons.account_balance_rounded,
      category: 'Architecture',
      title: 'Great Pyramid',
      value: '138.5 m',
      summary: 'Current height (454 ft) of Giza’s tallest pyramid.',
      detail:
          'Originally standing around 146.6 m tall, the Great Pyramid of Giza held the record for the world’s tallest human-made structure for over 3,800 years.',
    ),
    DailyDiscovery(
      icon: Icons.public_rounded,
      category: 'Geography',
      title: 'Earth Equator',
      value: '40,075 km',
      summary: 'Full equatorial circumference (24,901 mi).',
      detail:
          'Because Earth spins, it bulges slightly at the equator — making the equatorial circumference about 67 km longer than the pole-to-pole meridian circle.',
    ),
  ];
}
