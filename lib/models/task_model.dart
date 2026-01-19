class Task {
  final String id;
  final String name;
  final String description;
  final int priority; // 1-10
  final DateTime createdAt;

  Task({
    required this.id,
    required this.name,
    required this.description,
    required this.priority,
    required this.createdAt,
  });

  Task copyWith({
    String? id,
    String? name,
    String? description,
    int? priority,
    DateTime? createdAt,
  }) {
    return Task(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Task && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
