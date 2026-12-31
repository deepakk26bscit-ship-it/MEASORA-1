import 'package:material_ui/material_ui.dart';

import '../models/discovery_item.dart';
import '../services/learning_reminder_service.dart';
import '../theme/brand_identity.dart';
import '../widgets/section_card.dart';

/// Hub for daily discoveries, interesting facts, and optional learning reminders.
class DailyDiscoveriesScreen extends StatefulWidget {
  const DailyDiscoveriesScreen({super.key, this.reminderService});

  final LearningReminderService? reminderService;

  @override
  State<DailyDiscoveriesScreen> createState() => _DailyDiscoveriesScreenState();
}

class _DailyDiscoveriesScreenState extends State<DailyDiscoveriesScreen> {
  late final LearningReminderService _service;
  LearningReminderPrefs _prefs = const LearningReminderPrefs(
    enabled: false,
    hour: 19,
    minute: 30,
    topicFocus: 'Mixed',
  );

  @override
  void initState() {
    super.initState();
    _service = widget.reminderService ?? LearningReminderService();
    _loadPrefs();
  }

  Future<void> _loadPrefs() async {
    final loaded = await _service.load();
    if (!mounted) return;
    setState(() => _prefs = loaded);
  }

  Future<void> _updatePrefs(LearningReminderPrefs updated) async {
    setState(() => _prefs = updated);
    await _service.save(updated);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: _prefs.hour, minute: _prefs.minute),
    );
    if (picked == null) return;
    await _updatePrefs(
      _prefs.copyWith(hour: picked.hour, minute: picked.minute),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final todayFact = DiscoveryCatalog.dailyFactForDate(DateTime.now());

    return Scaffold(
      appBar: AppBar(title: const Text('Daily Discoveries')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          // Fact of the Day Hero Banner
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: BrandIdentity.heroGradient,
              borderRadius: BorderRadius.circular(26),
              border: Border.all(
                color: BrandIdentity.burnishedGold.withValues(alpha: 0.5),
                width: 1.2,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: BrandIdentity.burnishedGold.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'FACT OF THE DAY · ${todayFact.category.toUpperCase()}',
                    style: textTheme.labelMedium?.copyWith(
                      color: BrandIdentity.champagneGold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  todayFact.headline,
                  style: textTheme.titleLarge?.copyWith(
                    color: BrandIdentity.warmCream,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  todayFact.body,
                  style: textTheme.bodyMedium?.copyWith(
                    color: BrandIdentity.softCream.withValues(alpha: 0.85),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Optional Learning Reminders Card
          SectionCard(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: colors.secondary.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.notifications_active_outlined,
                        color: colors.secondary,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Learning Reminders',
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            _prefs.enabled
                                ? 'Scheduled daily at ${_prefs.formattedTime}'
                                : 'Optional gentle daily nudge',
                            style: textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: _prefs.enabled,
                      onChanged: (val) =>
                          _updatePrefs(_prefs.copyWith(enabled: val)),
                    ),
                  ],
                ),
                if (_prefs.enabled) ...[
                  const SizedBox(height: 14),
                  OutlinedButton.icon(
                    onPressed: _pickTime,
                    icon: const Icon(Icons.schedule_rounded, size: 18),
                    label: Text('Change time (${_prefs.formattedTime})'),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'FOCUS TOPIC',
                    style: textTheme.labelMedium?.copyWith(
                      fontSize: 10.5,
                      letterSpacing: 1.1,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: LearningReminderService.topics.map((topic) {
                      final selected = _prefs.topicFocus == topic;
                      return ChoiceChip(
                        label: Text(topic),
                        selected: selected,
                        onSelected: (_) =>
                            _updatePrefs(_prefs.copyWith(topicFocus: topic)),
                      );
                    }).toList(),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Interesting Facts List
          Text(
            'INTERESTING FACTS',
            style: textTheme.labelMedium?.copyWith(
              color: colors.secondary,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 10),
          ...DiscoveryCatalog.interestingFacts.map(
            (fact) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SectionCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      fact.category.toUpperCase(),
                      style: textTheme.labelMedium?.copyWith(
                        fontSize: 10,
                        color: colors.secondary,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      fact.headline,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      fact.body,
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Daily Discoveries List
          Text(
            'FEATURED DISCOVERIES',
            style: textTheme.labelMedium?.copyWith(
              color: colors.secondary,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 10),
          ...DiscoveryCatalog.dailyDiscoveries.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SectionCard(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: BrandIdentity.heroGradient,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Icon(
                        item.icon,
                        color: BrandIdentity.champagneGold,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${item.title} · ${item.value}',
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.detail,
                            style: textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
