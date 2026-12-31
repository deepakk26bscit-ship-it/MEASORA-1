/// Personalized user collection grouping saved measurement discoveries.
class SavedCollection {
  const SavedCollection({
    required this.id,
    required this.name,
    required this.description,
    required this.itemIds,
    required this.createdAt,
  });

  final String id;
  final String name;
  final String description;
  final List<String> itemIds;
  final DateTime createdAt;

  SavedCollection copyWith({
    String? id,
    String? name,
    String? description,
    List<String>? itemIds,
    DateTime? createdAt,
  }) {
    return SavedCollection(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      itemIds: itemIds ?? this.itemIds,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'itemIds': itemIds,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory SavedCollection.fromJson(Map<String, dynamic> json) {
    final rawItems = json['itemIds'] as List<dynamic>? ?? const [];
    return SavedCollection(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? 'Collection',
      description: json['description'] as String? ?? '',
      itemIds: rawItems.whereType<String>().toList(growable: false),
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}
