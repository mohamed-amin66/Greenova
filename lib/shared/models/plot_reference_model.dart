/// Plot Reference Model - Référence aux parcelles utilisée par tous les modules
class PlotReference {
  final String id;
  final String name;
  final double latitude;
  final double longitude;
  final double areaInHectares;
  final String? cropId;
  final DateTime createdAt;

  PlotReference({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.areaInHectares,
    this.cropId,
    required this.createdAt,
  });

  factory PlotReference.empty() {
    return PlotReference(
      id: '',
      name: '',
      latitude: 0,
      longitude: 0,
      areaInHectares: 0,
      createdAt: DateTime.now(),
    );
  }
}
