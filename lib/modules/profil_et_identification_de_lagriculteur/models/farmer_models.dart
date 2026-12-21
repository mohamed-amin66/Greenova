// Modèles - Module 3 : Profil et identification de l'agriculteur

import 'package:uuid/uuid.dart';

import '../../../shared/models/farmer_reference_model.dart';

/// Agriculteur propriétaire de l'exploitation (profil local unique).
class Farmer {
  final String id;
  final String firstName;
  final String lastName;
  final String? email;
  final String? phone;
  final DateTime createdAt;
  final DateTime updatedAt;

  Farmer({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.email,
    this.phone,
    required this.createdAt,
    required this.updatedAt,
  });

  String get fullName => '$firstName $lastName'.trim();

  /// Initiales affichées dans l'avatar (ex. « MA »).
  String get initials {
    final f = firstName.trim();
    final l = lastName.trim();
    final buffer = StringBuffer();
    if (f.isNotEmpty) buffer.write(f[0]);
    if (l.isNotEmpty) buffer.write(l[0]);
    final value = buffer.toString().toUpperCase();
    return value.isEmpty ? '?' : value;
  }

  factory Farmer.empty() {
    final now = DateTime.now();
    return Farmer(
      id: const Uuid().v4(),
      firstName: '',
      lastName: '',
      createdAt: now,
      updatedAt: now,
    );
  }

  Farmer copyWith({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Farmer(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
        'phone': phone,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory Farmer.fromMap(Map<String, dynamic> map) {
    return Farmer(
      id: map['id'] as String,
      firstName: map['firstName'] as String? ?? '',
      lastName: map['lastName'] as String? ?? '',
      email: map['email'] as String?,
      phone: map['phone'] as String?,
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
    );
  }

  /// Référence partagée utilisée par les autres modules.
  FarmerReference toReference({String? farmName}) => FarmerReference(
        id: id,
        firstName: firstName,
        lastName: lastName,
        email: email,
        phone: phone,
        farmName: farmName,
        createdAt: createdAt,
      );
}

/// Informations de l'exploitation agricole.
class Farm {
  final String id;
  final String farmerId;
  final String name;
  final String? location;
  final double? totalArea; // en hectares
  final String? type;
  final String? notes;
  final DateTime createdAt;

  Farm({
    required this.id,
    required this.farmerId,
    required this.name,
    this.location,
    this.totalArea,
    this.type,
    this.notes,
    required this.createdAt,
  });

  factory Farm.empty() {
    return Farm(
      id: const Uuid().v4(),
      farmerId: '',
      name: '',
      createdAt: DateTime.now(),
    );
  }

  Farm copyWith({
    String? id,
    String? farmerId,
    String? name,
    String? location,
    double? totalArea,
    String? type,
    String? notes,
    DateTime? createdAt,
  }) {
    return Farm(
      id: id ?? this.id,
      farmerId: farmerId ?? this.farmerId,
      name: name ?? this.name,
      location: location ?? this.location,
      totalArea: totalArea ?? this.totalArea,
      type: type ?? this.type,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'farmerId': farmerId,
        'name': name,
        'location': location,
        'totalArea': totalArea,
        'type': type,
        'notes': notes,
        'createdAt': createdAt.toIso8601String(),
      };

  factory Farm.fromMap(Map<String, dynamic> map) {
    return Farm(
      id: map['id'] as String,
      farmerId: map['farmerId'] as String? ?? '',
      name: map['name'] as String? ?? '',
      location: map['location'] as String?,
      totalArea: (map['totalArea'] as num?)?.toDouble(),
      type: map['type'] as String?,
      notes: map['notes'] as String?,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }
}

/// Configuration de sécurité de l'application.
///
/// [pinHash] contient « sel$empreinte » (PBKDF2-HMAC-SHA256) : le code PIN
/// n'est jamais stocké en clair. Aucune donnée biométrique n'est stockée :
/// l'empreinte est vérifiée par le système Android.
class AuthConfig {
  final String id;
  final String farmerId;
  final bool biometricEnabled;
  final bool pinEnabled;
  final String? pinHash;
  final int autoLockTimeoutSeconds;
  final DateTime updatedAt;

  AuthConfig({
    required this.id,
    required this.farmerId,
    required this.biometricEnabled,
    required this.pinEnabled,
    this.pinHash,
    required this.autoLockTimeoutSeconds,
    required this.updatedAt,
  });

  static const int defaultAutoLockSeconds = 300;

  factory AuthConfig.empty() {
    return AuthConfig(
      id: const Uuid().v4(),
      farmerId: '',
      biometricEnabled: false,
      pinEnabled: false,
      autoLockTimeoutSeconds: defaultAutoLockSeconds,
      updatedAt: DateTime.now(),
    );
  }

  AuthConfig copyWith({
    String? id,
    String? farmerId,
    bool? biometricEnabled,
    bool? pinEnabled,
    String? pinHash,
    int? autoLockTimeoutSeconds,
    DateTime? updatedAt,
  }) {
    return AuthConfig(
      id: id ?? this.id,
      farmerId: farmerId ?? this.farmerId,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      pinEnabled: pinEnabled ?? this.pinEnabled,
      pinHash: pinHash ?? this.pinHash,
      autoLockTimeoutSeconds:
          autoLockTimeoutSeconds ?? this.autoLockTimeoutSeconds,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'farmerId': farmerId,
        'biometricEnabled': biometricEnabled,
        'pinEnabled': pinEnabled,
        'pinHash': pinHash,
        'autoLockTimeoutSeconds': autoLockTimeoutSeconds,
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory AuthConfig.fromMap(Map<String, dynamic> map) {
    return AuthConfig(
      id: map['id'] as String,
      farmerId: map['farmerId'] as String? ?? '',
      biometricEnabled: map['biometricEnabled'] as bool? ?? false,
      pinEnabled: map['pinEnabled'] as bool? ?? false,
      pinHash: map['pinHash'] as String?,
      autoLockTimeoutSeconds:
          map['autoLockTimeoutSeconds'] as int? ?? defaultAutoLockSeconds,
      updatedAt: DateTime.parse(map['updatedAt'] as String),
    );
  }
}
