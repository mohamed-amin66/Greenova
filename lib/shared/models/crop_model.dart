/// Crop Model partagé entre tous les modules
class Crop {
  final String id;
  final String name;
  final String scientificName;
  final String description;
  final String season;
  final int plantingDaysToMaturity;
  final String category; // legume, grain, fruit, etc.
  final DateTime createdAt;

  Crop({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.description,
    required this.season,
    required this.plantingDaysToMaturity,
    required this.category,
    required this.createdAt,
  });

  factory Crop.empty() {
    return Crop(
      id: '',
      name: '',
      scientificName: '',
      description: '',
      season: '',
      plantingDaysToMaturity: 0,
      category: '',
      createdAt: DateTime.now(),
    );
  }

  Crop copyWith({
    String? id,
    String? name,
    String? scientificName,
    String? description,
    String? season,
    int? plantingDaysToMaturity,
    String? category,
    DateTime? createdAt,
  }) {
    return Crop(
      id: id ?? this.id,
      name: name ?? this.name,
      scientificName: scientificName ?? this.scientificName,
      description: description ?? this.description,
      season: season ?? this.season,
      plantingDaysToMaturity: plantingDaysToMaturity ?? this.plantingDaysToMaturity,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
