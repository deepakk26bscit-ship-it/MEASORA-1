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

/// Short, memorable interesting fact rotating daily inside MEASORA.
class InterestingFact {
  const InterestingFact({
    required this.category,
    required this.headline,
    required this.body,
  });

  final String category;
  final String headline;
  final String body;
}

/// Offline-first catalog of featured measurements, daily discoveries, and facts.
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

  static const List<InterestingFact> interestingFacts = [
    InterestingFact(
      category: 'Seeds & Precision',
      headline: 'A seed calibrated ancient gold trade',
      body:
          'Dried red ratti (gunja) seeds are remarkably uniform in weight (~0.121 g), allowing goldsmiths across India to weigh precious metals accurately centuries before digital balances.',
    ),
    InterestingFact(
      category: 'Sexagesimal Time',
      headline: 'Why 60 Ghatis equal one full day',
      body:
          'Classical Indian astronomy divided the 24-hour day into 60 equal Ghatis (24 minutes each), cleanly mirroring 360° celestial circles and making angular math effortless.',
    ),
    InterestingFact(
      category: 'Tamil Nadu',
      headline: '1 Ground is exactly 40 ft × 60 ft',
      body:
          'Still widely quoted in Chennai real estate, 1 Ground equals 2,400 sq ft (≈ 222.97 m²), which divides neatly into roughly 5.51 South Indian Cents.',
    ),
    InterestingFact(
      category: 'Everyday Scale',
      headline: 'A Seer was nearly one kilogram',
      body:
          'Before metrication in 1956, India’s everyday market Seer weighed 933.1 g — so switching to the 1,000 g kilogram felt remarkably familiar to shoppers.',
    ),
    InterestingFact(
      category: 'Human Geometry',
      headline: 'The origin of the word “cubit” & “hasta”',
      body:
          'Both words trace to the forearm distance from elbow to middle fingertip (~45.7 cm), a portable ruler that merchants carried everywhere they traveled.',
    ),
    InterestingFact(
      category: 'Highways',
      headline: 'Kos Minars were medieval GPS markers',
      body:
          'Along the Grand Trunk Road, brick pillars stood roughly every 3.2 km (1 Kos) to help couriers, traders, and pilgrims pace their journeys accurately.',
    ),
  ];

  /// Returns a deterministic daily fact for the given [date].
  static InterestingFact dailyFactForDate(DateTime date) {
    final dayIndex = date.difference(DateTime(date.year, 1, 1)).inDays.abs();
    return interestingFacts[dayIndex % interestingFacts.length];
  }
}
