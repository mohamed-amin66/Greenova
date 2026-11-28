/// Farmer Reference Model - Référence à l'agriculteur utilisée par tous les modules
class FarmerReference {
  final String id;
  final String firstName;
  final String lastName;
  final String? email;
  final String? phone;
  final String? farmName;
  final DateTime createdAt;

  FarmerReference({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.email,
    this.phone,
    this.farmName,
    required this.createdAt,
  });

  String get fullName => '$firstName $lastName';

  factory FarmerReference.empty() {
    return FarmerReference(
      id: '',
      firstName: '',
      lastName: '',
      createdAt: DateTime.now(),
    );
  }
}
