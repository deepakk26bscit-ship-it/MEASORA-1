import 'package:shared_preferences/shared_preferences.dart';

/// User configuration for optional daily learning reminders.
class LearningReminderPrefs {
  const LearningReminderPrefs({
    required this.enabled,
    required this.hour,
    required this.minute,
    required this.topicFocus,
  });

  final bool enabled;
  final int hour;
  final int minute;
  final String topicFocus;

  String get formattedTime {
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
    final displayMin = minute.toString().padLeft(2, '0');
    return '$displayHour:$displayMin $period';
  }

  LearningReminderPrefs copyWith({
    bool? enabled,
    int? hour,
    int? minute,
    String? topicFocus,
  }) {
    return LearningReminderPrefs(
      enabled: enabled ?? this.enabled,
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      topicFocus: topicFocus ?? this.topicFocus,
    );
  }
}

/// Offline persistence for optional daily learning reminders.
class LearningReminderService {
  LearningReminderService({SharedPreferences? prefs}) : _prefs = prefs;

  SharedPreferences? _prefs;

  static const String _enabledKey = 'measora_reminder_enabled_v1';
  static const String _hourKey = 'measora_reminder_hour_v1';
  static const String _minuteKey = 'measora_reminder_minute_v1';
  static const String _topicKey = 'measora_reminder_topic_v1';

  static const List<String> topics = [
    'Mixed',
    'Tamil Nadu',
    'Conversions',
    'History',
  ];

  Future<SharedPreferences> _instance() async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  Future<LearningReminderPrefs> load() async {
    final prefs = await _instance();
    return LearningReminderPrefs(
      enabled: prefs.getBool(_enabledKey) ?? false,
      hour: prefs.getInt(_hourKey) ?? 19,
      minute: prefs.getInt(_minuteKey) ?? 30,
      topicFocus: prefs.getString(_topicKey) ?? 'Mixed',
    );
  }

  Future<void> save(LearningReminderPrefs value) async {
    final prefs = await _instance();
    await prefs.setBool(_enabledKey, value.enabled);
    await prefs.setInt(_hourKey, value.hour);
    await prefs.setInt(_minuteKey, value.minute);
    await prefs.setString(_topicKey, value.topicFocus);
  }
}
