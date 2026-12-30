class Artefact {
  final int? id; // null until SQLite assigns one
  final String name;
  final String origin;
  final String category;
  final String description;

  const Artefact({
    this.id,
    required this.name,
    required this.origin,
    required this.category,
    required this.description,
  });

  Map<String, Object?> toMap() => {
        'id': id,
        'name': name,
        'origin': origin,
        'category': category,
        'description': description,
      };

  factory Artefact.fromMap(Map<String, Object?> map) => Artefact(
        id: map['id'] as int?,
        name: map['name'] as String,
        origin: map['origin'] as String,
        category: map['category'] as String,
        description: map['description'] as String,
      );
}
