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

/// Immutable entry describing a traditional Indian unit of measurement
/// with rich educational detail for the dedicated detail screen.
class IndianUnit {
  const IndianUnit({
    required this.name,
    required this.localName,
    required this.category,
    required this.equivalent,
    required this.region,
    required this.summary,
    required this.origin,
    required this.uses,
    required this.history,
    required this.examples,
  });

  final String name;
  final String localName;
  final IndianUnitCategory category;
  final String equivalent;
  final String region;
  final String summary;
  final String origin;
  final List<String> uses;
  final String history;
  final List<String> examples;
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
      origin:
          'Derived from the Sanskrit word "angula" meaning finger. Classical treatises define it as the width of the middle joint of the thumb or eight barley grains laid side by side.',
      uses: [
        'Iconography and temple sculpture proportions (Shilpa Shastras)',
        'Traditional Vastu Shastra architectural ratios',
        'Fine carpentry, woodwork, and instrument crafting',
      ],
      history:
          'Standardized in Kautilya’s Arthashastra (~4th century BCE) and echoed in later medieval manuals. Because human proportions scale naturally, the angula served as the atomic anchor for larger units like the hasta and dhanusha.',
      examples: [
        '1 Hasta (cubit) = 24 Angulas ≈ 45.7 cm',
        'A typical smartphone width is roughly 4 Angulas',
        'Door frames in classical texts are proportioned using Angula modules',
      ],
    ),
    IndianUnit(
      name: 'Hasta',
      localName: 'हस्त · Cubit',
      category: IndianUnitCategory.length,
      equivalent: '≈ 45.7 cm (18 in)',
      region: 'Pan-Indian',
      summary: 'Distance from the elbow to the tip of the middle finger.',
      origin:
          'From Sanskrit "hasta" (hand/forearm), known as "muzham" in Tamil and "haath" in Hindi. Defined as exactly 24 angulas in classical schedules.',
      uses: [
        'Measuring handloom textiles, sarees, and ropes',
        'Sizing timber beams and household furniture',
        'Constructing shrines, courtyards, and agricultural tools',
      ],
      history:
          'As a portable body-based unit, the hasta made market trade fast and transparent without needing metal rulers. Royal standards cast in copper or carved in temple pillars helped keep local variations aligned.',
      examples: [
        '1 Dhanusha = 4 Hastas ≈ 1.83 m',
        'A flower garland in South India is still commonly sold by the muzham',
        'A standard bath towel measures roughly 3 Hastas long',
      ],
    ),
    IndianUnit(
      name: 'Dhanusha',
      localName: 'धनुष · Bow-length',
      category: IndianUnitCategory.length,
      equivalent: '≈ 1.83 m (6 ft)',
      region: 'North & Central India',
      summary: 'Traditional surveying unit equal to 4 hastas.',
      origin:
          'Named after the Sanskrit word "dhanusha" meaning a classical archer’s bow, representing a human arm-span or standard longbow height.',
      uses: [
        'Urban grid layout and street width planning',
        'Measuring fortification walls and moat dimensions',
        'Surveying farmland plots and canal alignments',
      ],
      history:
          'The Arthashastra specifies road widths and village boundaries in dhanushas, enabling disciplined civic engineering across ancient Mauryan and Gupta cities.',
      examples: [
        '1 Krosa ≈ 1,000 – 2,000 Dhanushas depending on era',
        'An adult doorway height is just over 1 Dhanusha',
        'A king-size bed length is roughly 1.1 Dhanushas',
      ],
    ),
    IndianUnit(
      name: 'Krosa',
      localName: 'क्रोश · Kos',
      category: IndianUnitCategory.length,
      equivalent: '≈ 3.2 – 3.7 km',
      region: 'North & East India',
      summary: 'Travel distance marker historically marked by kos minars.',
      origin:
          'Literally meaning "cry" or "call" in Sanskrit — historically linked to the distance over which a loud call or horn could be heard across open land.',
      uses: [
        'Estimating walking or horse-cart travel stages',
        'Marking imperial highways and resting serais',
        'Recording inter-village distances in revenue surveys',
      ],
      history:
          'Under Sher Shah Suri and Mughal emperors, masonry towers called kos minars were erected at intervals of roughly one kos along the Grand Trunk Road from Agra to Lahore and beyond.',
      examples: [
        '1 Yojana = 4 Krosas ≈ 12.8 – 15 km',
        'A brisk 40-minute walk covers about 1 Kos',
        'Historic milestones near Agra still display preserved Kos Minars',
      ],
    ),
    IndianUnit(
      name: 'Yojana',
      localName: 'योजन',
      category: IndianUnitCategory.length,
      equivalent: '≈ 12 – 15 km',
      region: 'Classical India',
      summary: 'Long-distance unit used in astronomy and historical travelogues.',
      origin:
          'From Sanskrit "yuj" (to yoke/join), referring to the distance a yoked ox-cart or carriage could travel in one steady stage.',
      uses: [
        'Expressing planetary and astronomical distances in Siddhantas',
        'Documenting pilgrimage routes and merchant caravans',
        'Measuring kingdom borders and river spans in chronicles',
      ],
      history:
          'Astronomers like Aryabhata and Varahamihira expressed Earth’s circumference and lunar distances in yojanas, while regional scholars varied its exact factor between 4 and 8 krosas.',
      examples: [
        '4 Krosas = 1 Yojana ≈ 12.8 – 15 km',
        'A 30 km regional commute equals roughly 2 to 2.5 Yojanas',
        'Ancient sea and mountain itineraries frequently quote distances in Yojanas',
      ],
    ),

    // Area & Land
    IndianUnit(
      name: 'Cent',
      localName: 'சென்ட் · One-hundredth acre',
      category: IndianUnitCategory.area,
      equivalent: '≈ 40.47 m² (435.6 sq ft)',
      region: 'Tamil Nadu, Kerala & Karnataka',
      summary: 'Widely used residential plot measurement in South India.',
      origin:
          'Derived from the Latin-origin term "cent" (hundredth), integrated into South Indian land survey registers during colonial cadastral mapping to divide the acre cleanly into 100 parts.',
      uses: [
        'Residential house plot sales and registration',
        'Small orchard and kitchen-garden valuation',
        'Municipal zoning and setback calculations',
      ],
      history:
          'Even after India’s metrication in 1956, the cent stayed deeply embedded in South Indian property deeds alongside square feet and square meters.',
      examples: [
        '100 Cents = 1 Acre ≈ 4,046.86 m²',
        'A compact 3-cent home plot equals ≈ 1,306.8 sq ft',
        '1 Ground (2,400 sq ft) ≈ 5.51 Cents',
      ],
    ),
    IndianUnit(
      name: 'Ground',
      localName: 'கிரவுண்ட் · Urban plot',
      category: IndianUnitCategory.area,
      equivalent: '≈ 222.97 m² (2,400 sq ft)',
      region: 'Tamil Nadu',
      summary: 'Standard urban residential plot unit in Chennai and nearby cities.',
      origin:
          'Adopted as a practical urban parcel standard during the early civic layout of Madras (now Chennai), representing a rectangular 40 ft × 60 ft city lot.',
      uses: [
        'Valuing independent homes and apartment land shares',
        'Calculating floor-space index (FSI) estimates',
        'Comparing urban neighborhood plot prices',
      ],
      history:
          'Because 2,400 sq ft divides neatly by 24, 40, and 60, builders and families in Chennai continue to speak of half-ground and two-ground plots in everyday real estate conversations.',
      examples: [
        '1 Ground = 2,400 sq ft ≈ 5.51 Cents',
        'A 40 ft × 60 ft rectangular site equals exactly 1 Ground',
        '2 Grounds = 4,800 sq ft ≈ 445.93 m²',
      ],
    ),
    IndianUnit(
      name: 'Guntha',
      localName: 'गुंठा · Gunta',
      category: IndianUnitCategory.area,
      equivalent: '≈ 101.17 m² (1,089 sq ft)',
      region: 'Maharashtra, Karnataka & Gujarat',
      summary: 'Traditional land parcel equal to 1/40th of an acre.',
      origin:
          'Rooted in the regional revenue survey system of western and Deccan India, defined as a square measuring 33 ft × 33 ft (1,089 sq ft).',
      uses: [
        'Agricultural plot deeds and crop yield estimates',
        'Suburban farmhouse and layout plotting',
        'Land tax and irrigation assessment',
      ],
      history:
          'Standardized during the Bombay Revenue Survey of the 19th century, 40 gunthas equal exactly 1 acre, offering a clean decimal-free division for rural record books.',
      examples: [
        '40 Gunthas = 1 Acre ≈ 4,046.86 m²',
        '10 Gunthas = 10,890 sq ft (¼ Acre)',
        '1 Guntha ≈ 2.5 Cents',
      ],
    ),
    IndianUnit(
      name: 'Bigha',
      localName: 'बीघा',
      category: IndianUnitCategory.area,
      equivalent: '≈ 1,337 – 2,529 m² (varies)',
      region: 'North & East India',
      summary: 'Major agricultural land unit with regional standardizations.',
      origin:
          'From Sanskrit "vigraha" (division/allotment), historically representing the area a pair of bullocks could comfortably plow in a single day.',
      uses: [
        'Agricultural land ownership and lease agreements',
        'Estimating seed, fertilizer, and harvest output',
        'Village land consolidation records (khatauni)',
      ],
      history:
          'Unlike metric units, the bigha evolved differently across states: a pucca bigha in Uttar Pradesh is ~2,529 m², whereas West Bengal standardized it at 1,337.8 m² (1/3 acre).',
      examples: [
        'West Bengal: 1 Bigha = 20 Kathas ≈ 1,337.8 m²',
        'Uttar Pradesh (Pucca): 1 Bigha ≈ 2,529 m² (≈ 0.625 Acre)',
        'Always verify the state-specific factor before converting Bighas',
      ],
    ),

    // Volume & Grain
    IndianUnit(
      name: 'Padi / Nali',
      localName: 'படி · நாழி',
      category: IndianUnitCategory.volume,
      equivalent: '≈ 1.3 – 1.8 L',
      region: 'Tamil Nadu & Kerala',
      summary: 'Traditional brass vessel measure for rice, pulses, and milk.',
      origin:
          'Named in Sangam-era Tamil literature as "naazhi" and later "padi," crafted as cylindrical brass or bronze vessels flared slightly at the rim for leveling grain.',
      uses: [
        'Daily household measurement of raw rice and lentils',
        'Temple prasadam and ritual grain offerings',
        'Local village market dry-goods trade',
      ],
      history:
          'Graduated brass measuring sets (ullakku, aazhaakku, padi) were treasured family heirlooms across South India and calibrated regularly against temple standards.',
      examples: [
        '1 Padi ≈ 8 Aazhaakku (small scoops)',
        '1 Padi of uncooked rice weighs roughly 1.2 – 1.4 kg',
        '8 Padis typically equal 1 Marakkal in several districts',
      ],
    ),
    IndianUnit(
      name: 'Marakkal',
      localName: 'மரக்கால்',
      category: IndianUnitCategory.volume,
      equivalent: '≈ 5.5 – 6.5 L (varies)',
      region: 'Tamil Nadu',
      summary: 'Larger wooden or metal grain measure for harvest trade.',
      origin:
          'Literally derived from Tamil "maram" (wood) + "kaal" (vessel/measure), originally carved from sturdy hardwood before brass versions became widespread.',
      uses: [
        'Measuring paddy, millets, and pulses at harvest',
        'Calculating sharecropper wages and grain loans',
        'Granary inventory bookkeeping',
      ],
      history:
          'Inscriptions from the Chola period document standardized marakkals kept inside temple treasuries so merchants and farmers shared a trustworthy reference volume.',
      examples: [
        '12 Marakkals = 1 Kalam in traditional Thanjavur schedules',
        'A full Marakkal of dry paddy weighs roughly 3.5 – 4.5 kg',
        '4 to 8 Padis make 1 Marakkal depending on local custom',
      ],
    ),
    IndianUnit(
      name: 'Kalam',
      localName: 'கலம்',
      category: IndianUnitCategory.volume,
      equivalent: '≈ 60 – 90 L (varies)',
      region: 'Tamil Nadu',
      summary: 'Bulk harvest measurement recorded in Chola temple inscriptions.',
      origin:
          'An ancient Tamil bulk capacity unit referenced widely in temple land-grant epigraphs and royal revenue ledgers of South India.',
      uses: [
        'Wholesale paddy and grain yield reporting',
        'Recording temple endowment disbursements',
        'Comparing seasonal agricultural productivity',
      ],
      history:
          'The Brihadeeswarar temple inscriptions at Thanjavur explicitly mention grain endowments counted in kalams, demonstrating sophisticated medieval fiscal administration.',
      examples: [
        '1 Kalam = 12 Marakkals (traditional delta measure)',
        '1 Kalam of paddy historically fed a family for several weeks',
        'Still cited in traditional agricultural folklore across the Kaveri delta',
      ],
    ),

    // Weight & Mass
    IndianUnit(
      name: 'Ratti',
      localName: 'रत्ती · Gunja seed',
      category: IndianUnitCategory.weight,
      equivalent: '≈ 0.121 g',
      region: 'Pan-Indian',
      summary: 'Jeweler’s precision mass unit based on the red Abrus seed.',
      origin:
          'Derived from the naturally uniform red-and-black seed of the Abrus precatorius (gunja) vine, long prized for its remarkably consistent dried weight.',
      uses: [
        'Weighing gemstones, pearls, and fine gold dust',
        'Preparing classical Ayurvedic mineral formulations',
        'Calibrating miniature brass balance scales',
      ],
      history:
          'Before electronic micro-scales, dried gunja seeds gave goldsmiths across India a dependable, widely available precision mass standard.',
      examples: [
        '8 Rattis = 1 Masha ≈ 0.97 g',
        '96 Rattis = 1 Tola ≈ 11.664 g',
        'A 5-ratti gemstone weighs roughly 0.605 g (≈ 3 carats)',
      ],
    ),
    IndianUnit(
      name: 'Tola',
      localName: 'तोला',
      category: IndianUnitCategory.weight,
      equivalent: '≈ 11.664 g',
      region: 'South Asia',
      summary: 'Precious metal weight equal to 12 mashas (96 rattis).',
      origin:
          'From Sanskrit "tulā" (balance scale). Standardized in 1833 to equal exactly 180 troy grains — the weight of one East India Company silver rupee coin.',
      uses: [
        'Trading gold and silver bullion and jewelry',
        'Measuring rare attars, saffron, and aromatics',
        'Reference weight for traditional apothecaries',
      ],
      history:
          'Though India formally adopted grams in 1956, customers and jewelers across South Asia still quote gold chain weights and bullion bars in tolas.',
      examples: [
        '1 Tola = 12 Mashas = 96 Rattis ≈ 11.664 g',
        '10 Tolas ≈ 116.64 g of gold',
        '80 Tolas = 1 Seer ≈ 933.1 g',
      ],
    ),
    IndianUnit(
      name: 'Seer',
      localName: 'सेर · Sher',
      category: IndianUnitCategory.weight,
      equivalent: '≈ 933.1 g',
      region: 'North, West & Central India',
      summary: 'Historical market weight close to one kilogram.',
      origin:
          'From Sanskrit "setaka," formalized in British India as 80 standard tolas (~2.057 avoirdupois pounds), making it nearly interchangeable with the modern kilogram.',
      uses: [
        'Retail sale of wheat, rice, pulses, and sugar',
        'Weighing milk, ghee, and cooking oils in bazaars',
        'Household recipe portions in older cookbooks',
      ],
      history:
          'Because 1 seer ≈ 0.933 kg, India’s smooth transition to the metric kilogram in the late 1950s felt very natural to everyday shoppers.',
      examples: [
        '1 Seer = 80 Tolas ≈ 933.1 g',
        '40 Seers = 1 Maund ≈ 37.324 kg',
        'Older Indian cookbooks listing "1 seer milk" mean just under 1 liter',
      ],
    ),
    IndianUnit(
      name: 'Maund',
      localName: 'मन · Mann',
      category: IndianUnitCategory.weight,
      equivalent: '≈ 37.324 kg',
      region: 'North & East India',
      summary: 'Bulk trade weight equal to 40 seers.',
      origin:
          'Derived via Persian "man" from ancient West Asian and Indian wholesale standards, standardized at 40 seers (82.28 lb) during the 19th century.',
      uses: [
        'Wholesale grain, cotton, tea, and salt freight',
        'Assessing agricultural harvest output per acre',
        'Tax and warehouse ledger accounting',
      ],
      history:
          'Maund values once differed sharply between Calcutta, Bombay, and Madras; unifying the "Imperial Maund" at 37.324 kg greatly eased inter-regional rail and river trade.',
      examples: [
        '1 Maund = 40 Seers ≈ 37.324 kg',
        'A harvest of 20 Maunds weighs roughly 746.5 kg',
        '1 Metric Tonne ≈ 26.79 Maunds',
      ],
    ),

    // Time
    IndianUnit(
      name: 'Ghati',
      localName: 'घटी · Danda / Nadi',
      category: IndianUnitCategory.time,
      equivalent: '24 minutes',
      region: 'Classical India',
      summary: 'One-sixtieth of a full solar day (60 ghatis = 24 hours).',
      origin:
          'Named after the "ghati" or "ghatika-yantra," a perforated copper bowl placed on water that filled and sank once every 24 minutes.',
      uses: [
        'Traditional panchang almanac timekeeping',
        'Astronomical transit and eclipse tables',
        'Scheduling temple rituals and daily duties',
      ],
      history:
          'Dividing the day cleanly by 60 mirrored India’s sexagesimal astronomical system, allowing exact alignment with degrees of arc and planetary motion.',
      examples: [
        '60 Ghatis = 1 full day (24 hours)',
        '2.5 Ghatis = 1 hour (60 minutes)',
        '1 Ghati = 60 Vighatis (each Vighati = 24 seconds)',
      ],
    ),
    IndianUnit(
      name: 'Muhurta',
      localName: 'मुहूर्त',
      category: IndianUnitCategory.time,
      equivalent: '48 minutes',
      region: 'Pan-Indian',
      summary: 'One-thirtieth of a day, equal to 2 ghatis.',
      origin:
          'First attested in Vedic texts (Shatapatha Brahmana), dividing a complete sunrise-to-sunrise cycle into 30 named intervals of 48 minutes each.',
      uses: [
        'Selecting auspicious timings for ceremonies and travel',
        'Classical wellness schedules (e.g., Brahma Muhurta before dawn)',
        'Traditional calendar and festival calculations',
      ],
      history:
          'Each muhurta carried its own poetic name in ancient treatises, offering an intuitive narrative clock linked to daylight changes and the seasons.',
      examples: [
        '30 Muhurtas = 1 full day (24 hours)',
        '1 Muhurta = 2 Ghatis = 48 minutes',
        'Brahma Muhurta occurs roughly 2 muhurtas (96 min) before sunrise',
      ],
    ),
    IndianUnit(
      name: 'Prahara',
      localName: 'प्रहर · Yaama',
      category: IndianUnitCategory.time,
      equivalent: '≈ 3 hours',
      region: 'Pan-Indian',
      summary: 'One-eighth of a day, dividing day and night into 4 watches each.',
      origin:
          'From Sanskrit "prahara" (strike/beat), referring to the striking of a brass gong or drum by guards marking each three-hour watch.',
      uses: [
        'Organizing Hindustani classical music ragas by time of day',
        'Marking sentinel watch shifts in palaces and towns',
        'Structuring traditional daily and monastic routines',
      ],
      history:
          'Even today, concerts and classical musicians reference the eight praharas — dawn, morning, midday, afternoon, dusk, evening, midnight, and pre-dawn — to choose fitting ragas.',
      examples: [
        '8 Praharas = 1 full day (24 hours)',
        '4 daytime Praharas + 4 nighttime Praharas',
        '1 Prahara = 7.5 Ghatis ≈ 3 hours',
      ],
    ),
  ];
}
