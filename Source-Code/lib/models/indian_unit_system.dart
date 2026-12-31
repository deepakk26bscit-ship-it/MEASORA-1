/// Categories of traditional Indian measurement systems.
enum IndianUnitCategory {
  length('Length'),
  area('Area'),
  volume('Volume'),
  weight('Weight'),
  time('Time');

  const IndianUnitCategory(this.label);
  final String label;
}

/// Immutable entry describing a traditional Indian unit of measurement.
class IndianUnit {
  const IndianUnit({
    required this.name,
    required this.localName,
    required this.category,
    required this.equivalent,
    required this.region,
    required this.summary,
    required this.details,
  });

  final String name;
  final String localName;
  final IndianUnitCategory category;
  final String equivalent;
  final String region;
  final String summary;
  final String details;
}

/// Curated offline library of traditional Indian measurement systems.
abstract final class IndianUnitLibrary {
  static const List<IndianUnit> units = [
    // Length & Distance
    IndianUnit(
      name: 'Angula',
      localName: 'अङ्गुल · Finger-width',
      category: IndianUnitCategory.length,
      equivalent: '≈ 1.76 – 1.9 cm',
      region: 'Pan-Indian (Vedic & Arthashastra)',
      summary: 'Classical base unit derived from the width of a thumb/finger.',
      details:
          'Standardized in ancient texts such as the Arthashastra and Shilpa Shastras, the angula served as the foundational unit for sculpture, temple architecture (Vastu Shastra), and everyday carpentry.',
    ),
    IndianUnit(
      name: 'Hasta',
      localName: 'हस्त · Cubit',
      category: IndianUnitCategory.length,
      equivalent: '≈ 45.7 cm (18 in)',
      region: 'Pan-Indian',
      summary: 'Distance from the elbow to the tip of the middle finger.',
      details:
          'Traditionally equal to 24 angulas, the hasta (also called muzham in Tamil) was widely used for measuring textiles, ropes, timber, and structural proportions.',
    ),
    IndianUnit(
      name: 'Dhanusha',
      localName: 'धनुष · Bow-length',
      category: IndianUnitCategory.length,
      equivalent: '≈ 1.83 m (6 ft)',
      region: 'North & Central India',
      summary: 'Traditional surveying unit equal to 4 hastas.',
      details:
          'Named after the length of a classical bow, the dhanusha was used in royal land surveys, road layouts, and fortification planning.',
    ),
    IndianUnit(
      name: 'Krosa',
      localName: 'क्रोश · Kos',
      category: IndianUnitCategory.length,
      equivalent: '≈ 3.2 – 3.7 km',
      region: 'North & East India',
      summary: 'Travel distance marker historically marked by kos minars.',
      details:
          'Often equal to 2,000 dhanushas, the kos was used across highways such as the Grand Trunk Road, with stone pillars (kos minars) placed at regular intervals.',
    ),
    IndianUnit(
      name: 'Yojana',
      localName: 'योजन',
      category: IndianUnitCategory.length,
      equivalent: '≈ 12 – 15 km',
      region: 'Classical India',
      summary: 'Long-distance unit used in astronomy and historical travelogues.',
      details:
          'Usually defined as 4 krosas, the yojana appears frequently in ancient Sanskrit astronomical treatises, epics, and pilgrim route descriptions.',
    ),

    // Area & Land
    IndianUnit(
      name: 'Cent',
      localName: 'சென்ட் · One-hundredth acre',
      category: IndianUnitCategory.area,
      equivalent: '≈ 40.47 m² (435.6 sq ft)',
      region: 'Tamil Nadu, Kerala & Karnataka',
      summary: 'Widely used residential plot measurement in South India.',
      details:
          'Exactly 1/100th of an acre, the cent remains common today for real estate listings and agricultural land records across South India.',
    ),
    IndianUnit(
      name: 'Ground',
      localName: 'கிரவுண்ட் · Urban plot',
      category: IndianUnitCategory.area,
      equivalent: '≈ 222.97 m² (2,400 sq ft)',
      region: 'Tamil Nadu',
      summary: 'Standard urban residential plot unit in Chennai and nearby cities.',
      details:
          'Historically adopted during the early mapping of Madras Presidency, 1 ground equals 2,400 square feet or roughly 5.51 cents.',
    ),
    IndianUnit(
      name: 'Guntha',
      localName: 'गुंठा · Gunta',
      category: IndianUnitCategory.area,
      equivalent: '≈ 101.17 m² (1,089 sq ft)',
      region: 'Maharashtra, Karnataka & Gujarat',
      summary: 'Traditional land parcel equal to 1/40th of an acre.',
      details:
          'A square guntha measures 33 ft × 33 ft. Forty gunthas make one acre, making it practical for dividing rural farmland.',
    ),
    IndianUnit(
      name: 'Bigha',
      localName: 'बीघा',
      category: IndianUnitCategory.area,
      equivalent: '≈ 1,337 – 2,529 m² (varies)',
      region: 'North & East India',
      summary: 'Major agricultural land unit with regional standardizations.',
      details:
          'Bigha sizes vary by state: in Uttar Pradesh and Rajasthan a pucca bigha is roughly 2,529 m², while in West Bengal it is about 1,337 m².',
    ),

    // Volume & Grain
    IndianUnit(
      name: 'Padi / Nali',
      localName: 'படி · நாழி',
      category: IndianUnitCategory.volume,
      equivalent: '≈ 1.3 – 1.8 L',
      region: 'Tamil Nadu & Kerala',
      summary: 'Traditional brass vessel measure for rice, pulses, and milk.',
      details:
          'Used in household kitchens and grain markets across South India, standardized vessels were crafted in graduated sets for accurate trade.',
    ),
    IndianUnit(
      name: 'Marakkal',
      localName: 'மரக்கால்',
      category: IndianUnitCategory.volume,
      equivalent: '≈ 5.5 – 6.5 L (varies)',
      region: 'Tamil Nadu',
      summary: 'Larger wooden or metal grain measure for harvest trade.',
      details:
          'Historically equal to 4 to 8 padis depending on the district, the marakkal was used to measure paddy and dry cereals at local markets.',
    ),
    IndianUnit(
      name: 'Kalam',
      localName: 'கலம்',
      category: IndianUnitCategory.volume,
      equivalent: '≈ 60 – 90 L (varies)',
      region: 'Tamil Nadu',
      summary: 'Bulk harvest measurement recorded in Chola temple inscriptions.',
      details:
          'Equal to 12 marakkals in several traditional schedules, the kalam served as a fiscal and temple-granary accounting unit for centuries.',
    ),

    // Weight & Mass
    IndianUnit(
      name: 'Ratti',
      localName: 'रत्ती · Gunja seed',
      category: IndianUnitCategory.weight,
      equivalent: '≈ 0.121 g',
      region: 'Pan-Indian',
      summary: 'Jeweler’s precision mass unit based on the red Abrus seed.',
      details:
          'Because dried gunja seeds exhibit remarkable weight consistency, the ratti became the standard for weighing gold, silver, and gemstones.',
    ),
    IndianUnit(
      name: 'Tola',
      localName: 'तोला',
      category: IndianUnitCategory.weight,
      equivalent: '≈ 11.664 g',
      region: 'South Asia',
      summary: 'Precious metal weight equal to 12 mashas (96 rattis).',
      details:
          'Standardized by the weight of a silver rupee coin in the 19th century, the tola is still widely referenced in traditional gold jewelry markets.',
    ),
    IndianUnit(
      name: 'Seer',
      localName: 'सेर · Sher',
      category: IndianUnitCategory.weight,
      equivalent: '≈ 933.1 g',
      region: 'North, West & Central India',
      summary: 'Historical market weight close to one kilogram.',
      details:
          'Equal to 80 tolas, the seer was the primary retail unit for grain, sugar, and spices prior to India’s metrication in 1956.',
    ),
    IndianUnit(
      name: 'Maund',
      localName: 'मन · Mann',
      category: IndianUnitCategory.weight,
      equivalent: '≈ 37.324 kg',
      region: 'North & East India',
      summary: 'Bulk trade weight equal to 40 seers.',
      details:
          'Used across wholesale grain, salt, and cotton trade networks for centuries, the maund simplified large-scale caravan and river freight accounting.',
    ),

    // Time
    IndianUnit(
      name: 'Ghati',
      localName: 'घटी · Danda / Nadi',
      category: IndianUnitCategory.time,
      equivalent: '24 minutes',
      region: 'Classical India',
      summary: 'One-sixtieth of a full solar day (60 ghatis = 24 hours).',
      details:
          'Historically measured using a copper bowl water clock (ghatika-yantra) that sank at regular intervals, forming the basis of panchang calendars.',
    ),
    IndianUnit(
      name: 'Muhurta',
      localName: 'मुहूर्त',
      category: IndianUnitCategory.time,
      equivalent: '48 minutes',
      region: 'Pan-Indian',
      summary: 'One-thirtieth of a day, equal to 2 ghatis.',
      details:
          'Used in traditional Indian timekeeping and almanacs to denote distinct auspicious or scheduled periods across sunrise-to-sunrise cycles.',
    ),
    IndianUnit(
      name: 'Prahara',
      localName: 'प्रहर · Yaama',
      category: IndianUnitCategory.time,
      equivalent: '≈ 3 hours',
      region: 'Pan-Indian',
      summary: 'One-eighth of a day, dividing day and night into 4 watches each.',
      details:
          'Traditionally announced by temple gongs and deeply connected to Hindustani classical music ragas performed at specific hours of the day.',
    ),
  ];
}
