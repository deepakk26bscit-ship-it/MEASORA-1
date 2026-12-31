/// Supported measurement unit systems.
enum UnitSystem {
  metric('Metric'),
  imperial('Imperial');

  const UnitSystem(this.label);
  final String label;
}

/// Immutable data model representing a saved measurement record.
class MeasurementRecord {
  const MeasurementRecord({
    required this.id,
    required this.title,
    required this.category,
    required this.primaryValue,
    required this.primaryUnit,
    required this.createdAt,
    this.notes = '',
  });

  final String id;
  final String title;
  final String category;
  final double primaryValue;
  final String primaryUnit;
  final DateTime createdAt;
  final String notes;

  MeasurementRecord copyWith({
    String? id,
    String? title,
    String? category,
    double? primaryValue,
    String? primaryUnit,
    DateTime? createdAt,
    String? notes,
  }) {
    return MeasurementRecord(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      primaryValue: primaryValue ?? this.primaryValue,
      primaryUnit: primaryUnit ?? this.primaryUnit,
      createdAt: createdAt ?? this.createdAt,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'primaryValue': primaryValue,
      'primaryUnit': primaryUnit,
      'createdAt': createdAt.toIso8601String(),
      'notes': notes,
    };
  }

  factory MeasurementRecord.fromJson(Map<String, dynamic> json) {
    return MeasurementRecord(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? 'Untitled',
      category: json['category'] as String? ?? 'General',
      primaryValue: (json['primaryValue'] as num?)?.toDouble() ?? 0.0,
      primaryUnit: json['primaryUnit'] as String? ?? 'm',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
      notes: json['notes'] as String? ?? '',
    );
  }
}
