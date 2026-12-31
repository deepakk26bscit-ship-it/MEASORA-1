/// Difficulty levels available in the MEASORA educational quiz.
enum QuizLevel {
  beginner('Beginner', 'Foundations of Indian units'),
  intermediate('Intermediate', 'Regional systems & conversions'),
  master('Master', 'Historical astronomy & temple records');

  const QuizLevel(this.label, this.subtitle);

  final String label;
  final String subtitle;
}

/// A single multiple-choice quiz question with instant explanation feedback.
class QuizQuestion {
  const QuizQuestion({
    required this.level,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final QuizLevel level;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

/// Offline curated question bank for MEASORA (4 questions per level).
abstract final class QuizBank {
  static const List<QuizQuestion> questions = [
    // Beginner
    QuizQuestion(
      level: QuizLevel.beginner,
      prompt: 'Which traditional unit is derived from the width of a finger or thumb?',
      options: ['Hasta', 'Angula', 'Krosa', 'Yojana'],
      correctIndex: 1,
      explanation:
          'Angula comes from the Sanskrit word for finger (≈ 1.76 – 1.9 cm) and anchors classical Indian proportions.',
    ),
    QuizQuestion(
      level: QuizLevel.beginner,
      prompt: 'How many Cents make 1 full Acre in South India?',
      options: ['10 Cents', '40 Cents', '100 Cents', '120 Cents'],
      correctIndex: 2,
      explanation:
          'A Cent is literally one-hundredth of an acre (≈ 435.6 sq ft or 40.47 m²), so 100 Cents = 1 Acre.',
    ),
    QuizQuestion(
      level: QuizLevel.beginner,
      prompt: 'Approximately how many minutes equal 1 traditional Ghati?',
      options: ['12 minutes', '24 minutes', '48 minutes', '60 minutes'],
      correctIndex: 1,
      explanation:
          'A full 24-hour day is divided into 60 Ghatis, making each Ghati exactly 24 minutes long.',
    ),
    QuizQuestion(
      level: QuizLevel.beginner,
      prompt: '1 Hasta (Muzham / Cubit) is equal to how many Angulas?',
      options: ['12 Angulas', '16 Angulas', '24 Angulas', '32 Angulas'],
      correctIndex: 2,
      explanation:
          'Classical treatises define 1 Hasta as 24 Angulas (≈ 45.7 cm or 18 inches).',
    ),

    // Intermediate
    QuizQuestion(
      level: QuizLevel.intermediate,
      prompt: 'In Chennai and Tamil Nadu, how many square feet equal 1 Ground?',
      options: ['1,089 sq ft', '1,800 sq ft', '2,400 sq ft', '4,356 sq ft'],
      correctIndex: 2,
      explanation:
          '1 Ground measures 2,400 sq ft (often a 40 ft × 60 ft urban plot), which is roughly 5.51 Cents.',
    ),
    QuizQuestion(
      level: QuizLevel.intermediate,
      prompt: 'How many Gunthas make 1 Acre in Maharashtra and Karnataka?',
      options: ['20 Gunthas', '40 Gunthas', '60 Gunthas', '100 Gunthas'],
      correctIndex: 1,
      explanation:
          'Each square Guntha measures 33 ft × 33 ft (1,089 sq ft); 40 Gunthas equal exactly 1 Acre.',
    ),
    QuizQuestion(
      level: QuizLevel.intermediate,
      prompt: '1 Tola (traditional gold weight) is closest to how many grams?',
      options: ['5.83 g', '11.66 g', '15.50 g', '28.35 g'],
      correctIndex: 1,
      explanation:
          'Standardized at 96 Rattis (180 troy grains), 1 Tola equals approximately 11.664 grams.',
    ),
    QuizQuestion(
      level: QuizLevel.intermediate,
      prompt: 'A full 24-hour day is divided into how many Praharas (watches)?',
      options: ['4 Praharas', '6 Praharas', '8 Praharas', '12 Praharas'],
      correctIndex: 2,
      explanation:
          'There are 8 Praharas in a day — 4 daytime watches and 4 nighttime watches of roughly 3 hours each.',
    ),

    // Master
    QuizQuestion(
      level: QuizLevel.master,
      prompt: 'What historical instrument measured 1 Ghati by sinking in a water basin?',
      options: ['Tulā', 'Ghatika-Yantra', 'Kos Minar', 'Dhanusha'],
      correctIndex: 1,
      explanation:
          'The Ghatika-Yantra was a perforated copper bowl that filled slowly and sank once every 24 minutes.',
    ),
    QuizQuestion(
      level: QuizLevel.master,
      prompt: 'Which bulk grain unit is extensively recorded in Chola inscriptions at Thanjavur?',
      options: ['Maund', 'Kalam', 'Bigha', 'Seer'],
      correctIndex: 1,
      explanation:
          'Chola-era inscriptions at the Brihadeeswarar temple quantify paddy endowments in Kalams and Marakkals.',
    ),
    QuizQuestion(
      level: QuizLevel.master,
      prompt: 'How many Tolas equal 1 traditional Seer (Sher)?',
      options: ['40 Tolas', '60 Tolas', '80 Tolas', '96 Tolas'],
      correctIndex: 2,
      explanation:
          'Standardized at 80 Tolas (≈ 933.1 g), the Seer was nearly equal to one modern kilogram.',
    ),
    QuizQuestion(
      level: QuizLevel.master,
      prompt: '1 Muhurta equals how many Ghatis and minutes?',
      options: [
        '1 Ghati (24 min)',
        '2 Ghatis (48 min)',
        '3 Ghatis (72 min)',
        '5 Ghatis (120 min)',
      ],
      correctIndex: 1,
      explanation:
          'One solar day has 30 Muhurtas, each equal to 2 Ghatis or exactly 48 minutes.',
    ),
  ];

  static List<QuizQuestion> forLevel(QuizLevel level) {
    return questions.where((q) => q.level == level).toList(growable: false);
  }
}
