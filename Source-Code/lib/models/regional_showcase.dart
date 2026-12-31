/// Curated regional heritage profile showcasing traditional measurements.
class RegionalProfile {
  const RegionalProfile({
    required this.id,
    required this.region,
    required this.subtitle,
    required this.era,
    required this.isFeatured,
    required this.description,
    required this.signatureUnits,
    required this.culturalNote,
  });

  final String id;
  final String region;
  final String subtitle;
  final String era;
  final bool isFeatured;
  final String description;
  final List<RegionalUnitHighlight> signatureUnits;
  final String culturalNote;
}

/// Highlighted measurement within a regional profile.
class RegionalUnitHighlight {
  const RegionalUnitHighlight({
    required this.name,
    required this.equivalent,
    required this.usage,
    this.libraryUnitName,
  });

  final String name;
  final String equivalent;
  final String usage;
  final String? libraryUnitName;
}

/// Offline catalog showcasing traditional measurements across Tamil Nadu and India.
abstract final class RegionalCatalog {
  static const List<RegionalProfile> profiles = [
    RegionalProfile(
      id: 'tamil_nadu',
      region: 'Tamil Nadu',
      subtitle: 'Chola, Pandya & Sangam Heritage',
      era: '300 BCE – Present',
      isFeatured: true,
      description:
          'Tamil Nadu preserves one of the world’s richest living measurement traditions — uniting temple granary volume vessels, textile lengths, and widely used urban and agricultural land units.',
      signatureUnits: [
        RegionalUnitHighlight(
          name: 'Ground',
          equivalent: '2,400 sq ft (222.97 m²)',
          usage: 'Urban plots in Chennai & coastal towns',
          libraryUnitName: 'Ground',
        ),
        RegionalUnitHighlight(
          name: 'Cent',
          equivalent: '435.6 sq ft (40.47 m²)',
          usage: 'Residential & orchard plots (1/100 acre)',
          libraryUnitName: 'Cent',
        ),
        RegionalUnitHighlight(
          name: 'Padi / Nali',
          equivalent: '≈ 1.3 – 1.8 L',
          usage: 'Brass vessel for rice, pulses & milk',
          libraryUnitName: 'Padi / Nali',
        ),
        RegionalUnitHighlight(
          name: 'Marakkal',
          equivalent: '≈ 5.5 – 6.5 L',
          usage: 'Harvest paddy & grain market measure',
          libraryUnitName: 'Marakkal',
        ),
        RegionalUnitHighlight(
          name: 'Kalam',
          equivalent: '≈ 60 – 90 L',
          usage: 'Temple endowment & bulk harvest unit',
          libraryUnitName: 'Kalam',
        ),
        RegionalUnitHighlight(
          name: 'Muzham (Hasta)',
          equivalent: '≈ 45.7 cm (18 in)',
          usage: 'Flower garlands, textiles & craftwork',
          libraryUnitName: 'Hasta',
        ),
      ],
      culturalNote:
          'Brihadeeswarar temple inscriptions at Thanjavur carefully record land grants and grain endowments in kalams, marakkals, and velis.',
    ),
    RegionalProfile(
      id: 'kerala',
      region: 'Kerala',
      subtitle: 'Malabar Spice & Land Tradition',
      era: 'Medieval – Present',
      isFeatured: false,
      description:
          'Along the Malabar coast, traditional wooden and brass grain measures evolved alongside maritime spice trade and compact garden-plot land divisions.',
      signatureUnits: [
        RegionalUnitHighlight(
          name: 'Cent',
          equivalent: '40.47 m² (435.6 sq ft)',
          usage: 'Everyday house & plantation plots',
          libraryUnitName: 'Cent',
        ),
        RegionalUnitHighlight(
          name: 'Edangazhi / Nali',
          equivalent: '≈ 1.3 – 1.6 L',
          usage: 'Domestic grain & festival offerings',
          libraryUnitName: 'Padi / Nali',
        ),
        RegionalUnitHighlight(
          name: 'Para',
          equivalent: '≈ 10 – 13 L',
          usage: 'Traditional wooden paddy measure',
        ),
      ],
      culturalNote:
          'Brass-rimmed para vessels are still displayed symbolically during Onam and harvest celebrations across Kerala.',
    ),
    RegionalProfile(
      id: 'maharashtra',
      region: 'Maharashtra & Deccan',
      subtitle: 'Revenue Survey & Bazaar Standards',
      era: '17th Century – Present',
      isFeatured: false,
      description:
          'Western and Deccan India standardized land records around clean fractional acres and balanced grain weights for rural markets and trade caravans.',
      signatureUnits: [
        RegionalUnitHighlight(
          name: 'Guntha',
          equivalent: '1,089 sq ft (101.17 m²)',
          usage: 'Farmland & layout plotting (1/40 acre)',
          libraryUnitName: 'Guntha',
        ),
        RegionalUnitHighlight(
          name: 'Seer (Sher)',
          equivalent: '≈ 933.1 g',
          usage: 'Everyday retail spice & grain weight',
          libraryUnitName: 'Seer',
        ),
        RegionalUnitHighlight(
          name: 'Tola',
          equivalent: '≈ 11.664 g',
          usage: 'Bullion & jewelry trade weight',
          libraryUnitName: 'Tola',
        ),
      ],
      culturalNote:
          'Forty gunthas make exactly one acre, making field parceling practical without decimals.',
    ),
    RegionalProfile(
      id: 'north_india',
      region: 'North & Central India',
      subtitle: 'Arthashastra to Imperial Trunk Road',
      era: '400 BCE – 19th Century',
      isFeatured: false,
      description:
          'From ancient Mauryan urban planning to Mughal highway milestones, North India produced pan-Indian length, weight, and classical time standards.',
      signatureUnits: [
        RegionalUnitHighlight(
          name: 'Angula',
          equivalent: '≈ 1.76 – 1.9 cm',
          usage: 'Sculpture, architecture & carpentry',
          libraryUnitName: 'Angula',
        ),
        RegionalUnitHighlight(
          name: 'Dhanusha',
          equivalent: '≈ 1.83 m (6 ft)',
          usage: 'Civic road & fortification surveying',
          libraryUnitName: 'Dhanusha',
        ),
        RegionalUnitHighlight(
          name: 'Kos (Krosa)',
          equivalent: '≈ 3.2 – 3.7 km',
          usage: 'Highway staging marked by kos minars',
          libraryUnitName: 'Krosa',
        ),
        RegionalUnitHighlight(
          name: 'Pucca Bigha',
          equivalent: '≈ 2,529 m² (UP/Rajasthan)',
          usage: 'Agricultural land records',
          libraryUnitName: 'Bigha',
        ),
      ],
      culturalNote:
          'Stone kos minars built along the Grand Trunk Road remain visible landmarks between Agra, Delhi, and Punjab.',
    ),
    RegionalProfile(
      id: 'east_india',
      region: 'East India (Bengal)',
      subtitle: 'Riverine Trade & Granary Network',
      era: 'Medieval – Present',
      isFeatured: false,
      description:
          'Across Bengal, Bihar, and Odisha, wholesale river trade relied on bulk maund weights and neatly subdivided agricultural bigha-katha systems.',
      signatureUnits: [
        RegionalUnitHighlight(
          name: 'Bigha (Bengal)',
          equivalent: '≈ 1,337.8 m² (1/3 acre)',
          usage: 'Standardized at 20 kathas',
          libraryUnitName: 'Bigha',
        ),
        RegionalUnitHighlight(
          name: 'Maund (Mann)',
          equivalent: '≈ 37.324 kg',
          usage: 'Bulk jute, rice & river freight',
          libraryUnitName: 'Maund',
        ),
        RegionalUnitHighlight(
          name: 'Ratti',
          equivalent: '≈ 0.121 g',
          usage: 'Goldsmith & gemstone precision mass',
          libraryUnitName: 'Ratti',
        ),
      ],
      culturalNote:
          'The Bengal standard bigha (20 kathas) provided a clean 1/3-acre benchmark widely referenced in eastern land registries.',
    ),
  ];
}
