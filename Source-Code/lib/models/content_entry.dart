/// Educational content types managed by the MEASORA CMS layer.
enum ContentType {
  unit('Unit'),
  story('Story'),
  fact('Fact');

  const ContentType(this.label);
  final String label;
}

/// Publication workflow status for an educational content entry.
enum ContentStatus {
  published('Published'),
  draft('Draft'),
  archived('Archived');

  const ContentStatus(this.label);
  final String label;
}

/// Structured, versioned record representing an educational item in MEASORA.
class ContentEntry {
  const ContentEntry({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.body,
    required this.status,
    required this.version,
    required this.updatedAt,
    this.isCustom = false,
  });

  final String id;
  final ContentType type;
  final String title;
  final String subtitle;
  final String category;
  final String body;
  final ContentStatus status;
  final int version;
  final DateTime updatedAt;
  final bool isCustom;

  ContentEntry copyWith({
    String? id,
    ContentType? type,
    String? title,
    String? subtitle,
    String? category,
    String? body,
    ContentStatus? status,
    int? version,
    DateTime? updatedAt,
    bool? isCustom,
  }) {
    return ContentEntry(
      id: id ?? this.id,
      type: type ?? this.type,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      category: category ?? this.category,
      body: body ?? this.body,
      status: status ?? this.status,
      version: version ?? this.version,
      updatedAt: updatedAt ?? this.updatedAt,
      isCustom: isCustom ?? this.isCustom,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'title': title,
      'subtitle': subtitle,
      'category': category,
      'body': body,
      'status': status.name,
      'version': version,
      'updatedAt': updatedAt.toIso8601String(),
      'isCustom': isCustom,
    };
  }

  factory ContentEntry.fromJson(Map<String, dynamic> json) {
    final typeName = json['type'] as String? ?? 'unit';
    final statusName = json['status'] as String? ?? 'published';
    return ContentEntry(
      id: json['id'] as String? ?? '',
      type: ContentType.values.firstWhere(
        (t) => t.name == typeName,
        orElse: () => ContentType.unit,
      ),
      title: json['title'] as String? ?? 'Untitled',
      subtitle: json['subtitle'] as String? ?? '',
      category: json['category'] as String? ?? 'General',
      body: json['body'] as String? ?? '',
      status: ContentStatus.values.firstWhere(
        (s) => s.name == statusName,
        orElse: () => ContentStatus.published,
      ),
      version: (json['version'] as num?)?.toInt() ?? 1,
      updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
          DateTime.now(),
      isCustom: json['isCustom'] as bool? ?? false,
    );
  }
}
