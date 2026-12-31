import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/l10n/app_strings.dart';
import '../models/measurement_record.dart';
import '../providers/measora_controller.dart';
import '../theme/app_theme.dart';
import '../theme/brand_identity.dart';
import '../widgets/section_card.dart';
import 'content_manager_screen.dart';
import 'daily_discoveries_screen.dart';
import 'offline_library_screen.dart';

/// Profile and customizable preferences hub for MEASORA.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.controller});

  final MeasoraController controller;

  Future<void> _showEditProfileDialog(BuildContext context) async {
    final nameController = TextEditingController(text: controller.displayName);
    final roleController = TextEditingController(text: controller.learnerRole);

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Display name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: roleController,
              decoration: const InputDecoration(labelText: 'Bio / Focus'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (saved == true) {
      await controller.setDisplayName(nameController.text);
      await controller.setLearnerRole(roleController.text);
    }
    nameController.dispose();
    roleController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.of(controller.languageCode).profileSettingsTitle),
      ),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final s = AppStrings.of(controller.languageCode);
          final initials = controller.displayName.isNotEmpty
              ? controller.displayName.trim()[0].toUpperCase()
              : 'M';

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            children: [
              // Profile Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: BrandIdentity.heroGradient,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: BrandIdentity.burnishedGold.withValues(alpha: 0.45),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: BrandIdentity.burnishedGold,
                          foregroundColor: BrandIdentity.midnightIndigo,
                          child: Text(
                            initials,
                            style: textTheme.headlineSmall?.copyWith(
                              color: BrandIdentity.midnightIndigo,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                controller.displayName,
                                style: textTheme.titleLarge?.copyWith(
                                  color: BrandIdentity.warmCream,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                controller.learnerRole,
                                style: textTheme.bodySmall?.copyWith(
                                  color: BrandIdentity.softCream
                                      .withValues(alpha: 0.8),
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'Edit profile',
                          onPressed: () => _showEditProfileDialog(context),
                          icon: const Icon(
                            Icons.edit_outlined,
                            color: BrandIdentity.champagneGold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _ProfileStat(
                          value: '${controller.bookmarks.length}',
                          label: 'Bookmarks',
                        ),
                        _ProfileStat(
                          value: '${controller.collections.length}',
                          label: 'Collections',
                        ),
                        _ProfileStat(
                          value: '${controller.records.length}',
                          label: 'Records',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Language Selector (English / Tamil)
              SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.languageTitle,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SegmentedButton<String>(
                      segments: AppLanguage.values
                          .map(
                            (lang) => ButtonSegment<String>(
                              value: lang.code,
                              label: Text(lang.nativeName),
                            ),
                          )
                          .toList(),
                      selected: {controller.languageCode},
                      onSelectionChanged: (selected) {
                        controller.setLanguageCode(selected.first);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // Accent Theme Palette Picker
              SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.accentTheme,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: AppAccentPalette.values.map((palette) {
                        final selected = controller.accentThemeId == palette.id;
                        return ChoiceChip(
                          avatar: CircleAvatar(
                            backgroundColor: palette.swatch,
                            radius: 9,
                          ),
                          label: Text(palette.label),
                          selected: selected,
                          onSelected: (_) =>
                              controller.setAccentTheme(palette.id),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // Appearance Mode
              SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Appearance',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SegmentedButton<ThemeMode>(
                      segments: const [
                        ButtonSegment(
                          value: ThemeMode.system,
                          label: Text('System'),
                        ),
                        ButtonSegment(
                          value: ThemeMode.light,
                          label: Text('Light'),
                        ),
                        ButtonSegment(
                          value: ThemeMode.dark,
                          label: Text('Dark'),
                        ),
                      ],
                      selected: {controller.themeMode},
                      onSelectionChanged: (selected) {
                        controller.setThemeMode(selected.first);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // Unit System
              SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Unit System',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SegmentedButton<UnitSystem>(
                      segments: UnitSystem.values
                          .map(
                            (system) => ButtonSegment<UnitSystem>(
                              value: system,
                              label: Text(system.label),
                            ),
                          )
                          .toList(),
                      selected: {controller.unitSystem},
                      onSelectionChanged: (selected) {
                        controller.setUnitSystem(selected.first);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // Daily facts & reminders
              SectionCard(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const DailyDiscoveriesScreen(),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.notifications_active_outlined,
                      color: colors.secondary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Daily facts & learning reminders',
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'Set an optional daily study nudge',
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
              const SizedBox(height: 14),

              // Content Manager
              SectionCard(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ContentManagerScreen(),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.edit_note_rounded, color: colors.secondary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Content manager (CMS)',
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'Add, update, version & export educational entries',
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
              const SizedBox(height: 14),

              // Offline library
              SectionCard(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const OfflineLibraryScreen(),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.offline_pin_outlined, color: colors.secondary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Offline library & illustrations',
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'Manage cached packs & local vector artwork',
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
              const SizedBox(height: 14),

              // Replay onboarding
              SectionCard(
                onTap: () async {
                  await controller.resetOnboarding();
                  if (context.mounted) {
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  }
                },
                child: Row(
                  children: [
                    Icon(Icons.auto_awesome_outlined, color: colors.secondary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Replay onboarding',
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'Revisit the illustrated welcome tour',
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
              const SizedBox(height: 14),

              // About
              SectionCard(
                child: Row(
                  children: [
                    Icon(Icons.info_outline, color: colors.primary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${AppConstants.appName} v${AppConstants.appVersion}',
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'Offline-first Flutter architecture',
                            style: textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: BrandIdentity.champagneGold,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: BrandIdentity.softCream.withValues(alpha: 0.78),
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
