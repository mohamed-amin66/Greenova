// Template de Modèles - Module 3: Profil et identification de l'agriculteur

import 'package:uuid/uuid.dart';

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

  String get fullName => '$firstName $lastName';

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
}

class Farm {
  final String id;
  final String farmerId;
  final String name;
  final String? location;
  final double? totalArea;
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
}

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

  factory AuthConfig.empty() {
    return AuthConfig(
      id: const Uuid().v4(),
      farmerId: '',
      biometricEnabled: false,
      pinEnabled: false,
      autoLockTimeoutSeconds: 300,
      updatedAt: DateTime.now(),
    );
  }
}
