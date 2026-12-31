/// Artwork style paired with each illustrated cultural story.
enum StoryIllustrationType {
  templeGranary,
  kosMinar,
  goldsmithScale,
  waterClock,
}

/// Immutable cultural story explaining traditional measurement practices.
class CulturalStory {
  const CulturalStory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.era,
    required this.region,
    required this.readTime,
    required this.illustration,
    required this.paragraphs,
    required this.keyTakeaway,
  });

  final String id;
  final String title;
  final String subtitle;
  final String era;
  final String region;
  final String readTime;
  final StoryIllustrationType illustration;
  final List<String> paragraphs;
  final String keyTakeaway;
}

/// Offline anthology of illustrated cultural stories on Indian measurement traditions.
abstract final class CulturalStoryCatalog {
  static const List<CulturalStory> stories = [
    CulturalStory(
      id: 'temple_granary',
      title: 'The Temple Granary of Thanjavur',
      subtitle: 'How brass vessels kept Chola harvests honest and exact',
      era: '11th Century CE',
      region: 'Tamil Nadu',
      readTime: '3 min read',
      illustration: StoryIllustrationType.templeGranary,
      paragraphs: [
        'At sunrise in the fertile Kaveri delta, farmers brought freshly harvested paddy to the towering Brihadeeswarar temple courtyard. Long before printed ledgers or digital scales, trust between cultivators, merchants, and temple stewards depended on carefully calibrated brass and hardwood vessels.',
        'Inscriptions carved directly into the granite walls record endowments measured in kalams, marakkals, and padis. Each vessel was shaped so grain could be filled to the brim and swept flat with a wooden rod, preventing under-measurement or guesswork.',
        'Because temple standards remained publicly visible and verified by village assemblies, the same measure held true across bustling weekly markets and royal treasuries alike.',
      ],
      keyTakeaway:
          'Standardized vessel volumes (Padi → Marakkal → Kalam) anchored transparent grain trade and public record-keeping across South India.',
    ),
    CulturalStory(
      id: 'kos_minars',
      title: 'Milestones of the Grand Trunk Road',
      subtitle: 'Towering kos minars guided travelers across northern plains',
      era: '16th – 17th Century CE',
      region: 'North & Central India',
      readTime: '3 min read',
      illustration: StoryIllustrationType.kosMinar,
      paragraphs: [
        'Imagine traveling on foot or by bullock cart along the ancient Grand Trunk Road stretching from Agra toward Lahore and Bengal. Every time a traveler spotted a tapered brick pillar rising above the trees, they knew they had covered roughly one kos — about 3.2 kilometers.',
        'Built along imperial routes under Sher Shah Suri and Mughal emperors, hundreds of kos minars turned an abstract distance unit into a reassuring physical landmark. Nearby resting inns (serais) offered shade, water, and fresh horses for royal couriers.',
        'Dozens of these historic pillars still stand quietly beside modern highways today, reminding passersby how distance once unfolded at the pace of human footsteps.',
      ],
      keyTakeaway:
          'The Kos (Krosa) transformed travel planning along South Asia’s great trade corridors into predictable daily stages.',
    ),
    CulturalStory(
      id: 'seeds_that_weighed',
      title: 'The Seeds That Weighed Empires',
      subtitle: 'Why jewelers trusted the crimson ratti seed for centuries',
      era: 'Ancient – Present',
      region: 'Pan-Indian',
      readTime: '2 min read',
      illustration: StoryIllustrationType.goldsmithScale,
      paragraphs: [
        'Inside a sunlit goldsmith’s workshop, a tiny brass balance trembled softly until its pointer rested dead center. On one pan sat a sliver of bright gold; on the other rested a handful of glossy crimson-and-black seeds gathered from the gunja vine.',
        'Nature had gifted craftsmen an astonishingly consistent standard: dried ratti seeds vary very little in mass from one harvest to the next. Eight rattis formed a masha, twelve mashas formed a tola, and eighty tolas balanced a seer.',
        'Even after metric grams arrived in 1956, families visiting heritage jewelry shops still spoke warmly of gold chains weighed in tolas and gemstones graded in rattis.',
      ],
      keyTakeaway:
          'Naturally uniform ratti seeds enabled remarkably repeatable precision weighing long before electronic micro-balances.',
    ),
    CulturalStory(
      id: 'copper_bowl_clock',
      title: 'The Copper Bowl That Told Time',
      subtitle: 'Listening for the quiet sink of the ghatika-yantra',
      era: 'Classical Era',
      region: 'Pan-Indian',
      readTime: '2 min read',
      illustration: StoryIllustrationType.waterClock,
      paragraphs: [
        'In quiet astronomical observatories and temple halls, time moved without gears or ticking springs. Instead, a slender copper bowl pierced with a hair-fine pinhole floated calmly inside a wide basin of still water.',
        'Minute by minute, water crept upward through the pinhole until the bowl tipped and sank with a soft ripple. An attendant immediately rang a brass bell, reset the bowl, and marked one completed ghati — twenty-four minutes of the solar day.',
        'Sixty gentle sinkings completed a full sunrise-to-sunrise cycle, seamlessly uniting astronomy, daily music ragas, and community life around one rhythmic pulse.',
      ],
      keyTakeaway:
          'The Ghatika-Yantra divided the 24-hour day into 60 equal Ghatis (24 minutes each), forming the backbone of classical Indian timekeeping.',
    ),
  ];
}
