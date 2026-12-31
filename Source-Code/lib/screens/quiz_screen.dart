import 'package:material_ui/material_ui.dart';

import '../models/quiz_question.dart';
import '../theme/brand_identity.dart';
import '../widgets/section_card.dart';

/// Interactive educational quiz with difficulty levels, live score, and instant feedback.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  QuizLevel? _activeLevel;
  int _questionIndex = 0;
  int _score = 0;
  int? _selectedOption;
  bool _finished = false;

  List<QuizQuestion> get _questions =>
      _activeLevel == null ? const [] : QuizBank.forLevel(_activeLevel!);

  void _startLevel(QuizLevel level) {
    setState(() {
      _activeLevel = level;
      _questionIndex = 0;
      _score = 0;
      _selectedOption = null;
      _finished = false;
    });
  }

  void _answer(int optionIndex) {
    if (_selectedOption != null) return;
    final current = _questions[_questionIndex];
    setState(() {
      _selectedOption = optionIndex;
      if (optionIndex == current.correctIndex) {
        _score += 1;
      }
    });
  }

  void _nextQuestion() {
    if (_questionIndex + 1 >= _questions.length) {
      setState(() => _finished = true);
      return;
    }
    setState(() {
      _questionIndex += 1;
      _selectedOption = null;
    });
  }

  void _backToLevels() {
    setState(() {
      _activeLevel = null;
      _questionIndex = 0;
      _score = 0;
      _selectedOption = null;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _activeLevel == null ? 'Knowledge Quiz' : _activeLevel!.label,
        ),
        actions: [
          if (_activeLevel != null)
            TextButton(
              onPressed: _backToLevels,
              child: const Text('Levels'),
            ),
        ],
      ),
      body: _activeLevel == null
          ? _buildLevelPicker(context)
          : _finished
              ? _buildResults(context)
              : _buildQuestionView(context),
    );
  }

  Widget _buildLevelPicker(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return ListView(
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
                'INTERACTIVE QUIZ',
                style: textTheme.labelMedium?.copyWith(
                  color: BrandIdentity.champagneGold,
                  letterSpacing: 1.4,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Test Your Measurement Mastery',
                style: textTheme.titleLarge?.copyWith(
                  color: BrandIdentity.warmCream,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Choose a difficulty tier, earn points, and get instant explanations for every answer.',
                style: textTheme.bodySmall?.copyWith(
                  color: BrandIdentity.softCream.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        ...QuizLevel.values.map((level) {
          final icon = switch (level) {
            QuizLevel.beginner => Icons.spa_outlined,
            QuizLevel.intermediate => Icons.workspace_premium_outlined,
            QuizLevel.master => Icons.auto_awesome_outlined,
          };
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SectionCard(
              onTap: () => _startLevel(level),
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: level == QuizLevel.master
                          ? BrandIdentity.goldGradient
                          : BrandIdentity.heroGradient,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      icon,
                      color: level == QuizLevel.master
                          ? BrandIdentity.midnightIndigo
                          : BrandIdentity.champagneGold,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          level.label,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          '${level.subtitle} · ${QuizBank.forLevel(level).length} questions',
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildQuestionView(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final question = _questions[_questionIndex];
    final answered = _selectedOption != null;
    final isCorrect = answered && _selectedOption == question.correctIndex;
    final progress = (_questionIndex + 1) / _questions.length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      children: [
        // Progress & live score row
        Row(
          children: [
            Text(
              'Question ${_questionIndex + 1} of ${_questions.length}',
              style: textTheme.labelMedium?.copyWith(letterSpacing: 0.8),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: colors.secondary.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                'Score: $_score',
                style: textTheme.labelMedium?.copyWith(
                  color: colors.secondary,
                  letterSpacing: 0.4,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: colors.surfaceContainerHighest,
            valueColor: const AlwaysStoppedAnimation(
              BrandIdentity.burnishedGold,
            ),
          ),
        ),
        const SizedBox(height: 18),

        // Question card
        SectionCard(
          padding: const EdgeInsets.all(20),
          child: Text(
            question.prompt,
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              height: 1.3,
            ),
          ),
        ),
        const SizedBox(height: 14),

        // Options
        ...List.generate(question.options.length, (i) {
          final isSelected = _selectedOption == i;
          final isRightOption = i == question.correctIndex;

          Color? borderColor;
          Color? fillColor;
          IconData? trailingIcon;

          if (answered) {
            if (isRightOption) {
              borderColor = const Color(0xFF15803D);
              fillColor = const Color(0xFF15803D).withValues(alpha: 0.12);
              trailingIcon = Icons.check_circle_rounded;
            } else if (isSelected) {
              borderColor = const Color(0xFFB91C1C);
              fillColor = const Color(0xFFB91C1C).withValues(alpha: 0.10);
              trailingIcon = Icons.cancel_rounded;
            }
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: answered ? null : () => _answer(i),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 15,
                ),
                decoration: BoxDecoration(
                  color: fillColor ?? Theme.of(context).cardTheme.color,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: borderColor ??
                        BrandIdentity.burnishedGold.withValues(alpha: 0.28),
                    width: answered && (isRightOption || isSelected) ? 1.8 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        question.options[i],
                        style: textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    if (trailingIcon != null)
                      Icon(
                        trailingIcon,
                        color: isRightOption
                            ? const Color(0xFF15803D)
                            : const Color(0xFFB91C1C),
                        size: 22,
                      ),
                  ],
                ),
              ),
            ),
          );
        }),

        // Instant feedback banner
        if (answered) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: (isCorrect
                      ? const Color(0xFF15803D)
                      : BrandIdentity.royalPurple)
                  .withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: (isCorrect
                        ? const Color(0xFF15803D)
                        : BrandIdentity.royalPurple)
                    .withValues(alpha: 0.35),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isCorrect ? 'Correct!' : 'Not quite — here is why:',
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: isCorrect
                        ? const Color(0xFF15803D)
                        : colors.primary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  question.explanation,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _nextQuestion,
            icon: Icon(
              _questionIndex + 1 >= _questions.length
                  ? Icons.emoji_events_outlined
                  : Icons.arrow_forward_rounded,
              size: 18,
            ),
            label: Text(
              _questionIndex + 1 >= _questions.length
                  ? 'View Score'
                  : 'Next Question',
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildResults(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final total = _questions.length;
    final percent = total == 0 ? 0 : ((_score / total) * 100).round();
    final rank = percent >= 100
        ? 'Grand Measurer'
        : percent >= 75
            ? 'Precision Scholar'
            : percent >= 50
                ? 'Apprentice Surveyor'
                : 'Curious Explorer';

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            gradient: BrandIdentity.heroGradient,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: BrandIdentity.burnishedGold.withValues(alpha: 0.5),
              width: 1.2,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.emoji_events_rounded,
                size: 54,
                color: BrandIdentity.champagneGold,
              ),
              const SizedBox(height: 12),
              Text(
                rank.toUpperCase(),
                style: textTheme.labelMedium?.copyWith(
                  color: BrandIdentity.champagneGold,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '$_score / $total',
                style: textTheme.displaySmall?.copyWith(
                  color: BrandIdentity.warmCream,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '$percent% accuracy in ${_activeLevel!.label} level',
                style: textTheme.bodyMedium?.copyWith(
                  color: BrandIdentity.softCream.withValues(alpha: 0.82),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => _startLevel(_activeLevel!),
                  style: FilledButton.styleFrom(
                    backgroundColor: BrandIdentity.burnishedGold,
                    foregroundColor: BrandIdentity.midnightIndigo,
                  ),
                  icon: const Icon(Icons.replay_rounded, size: 18),
                  label: const Text('Play Again'),
                ),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: _backToLevels,
                style: TextButton.styleFrom(
                  foregroundColor: BrandIdentity.champagneGold,
                ),
                child: const Text('Choose Another Level'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
