// Template de modèle pour chaque module
// À copier et adapter pour chaque modèle spécifique

class BaseModel {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;

  BaseModel({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BaseModel.empty() {
    final now = DateTime.now();
    return BaseModel(
      id: '',
      createdAt: now,
      updatedAt: now,
    );
  }

  BaseModel copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return BaseModel(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() => 'BaseModel(id: $id, createdAt: $createdAt, updatedAt: $updatedAt)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BaseModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          createdAt == other.createdAt &&
          updatedAt == other.updatedAt;

  @override
  int get hashCode => id.hashCode ^ createdAt.hashCode ^ updatedAt.hashCode;
}
