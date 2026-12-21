// Provider - Module 3 : profil de l'agriculteur et de l'exploitation

import 'package:flutter/foundation.dart';

import '../../../shared/models/farmer_reference_model.dart';
import '../models/farmer_models.dart';
import '../repositories/farmer_repository.dart';

class FarmerProvider with ChangeNotifier {
  FarmerProvider(this._repository);

  final FarmerRepository _repository;

  Farmer? _farmer;
  Farm? _farm;
  bool _isLoaded = false;
  String? _error;

  Farmer? get farmer => _farmer;
  Farm? get farm => _farm;
  bool get isLoaded => _isLoaded;
  bool get hasProfile => _farmer != null;
  String? get error => _error;

  /// Référence partagée pour les autres modules (null si pas de profil).
  FarmerReference? get reference => _farmer?.toReference(farmName: _farm?.name);

  Future<void> load() async {
    try {
      _farmer = await _repository.getFarmer();
      _farm = await _repository.getFarm();
      _error = null;
    } on Exception catch (e) {
      _error = 'Erreur lors du chargement du profil : $e';
    }
    _isLoaded = true;
    notifyListeners();
  }

  /// Crée ou met à jour le profil et l'exploitation.
  Future<bool> saveProfile({
    required String firstName,
    required String lastName,
    String? email,
    String? phone,
    required String farmName,
    String? farmLocation,
    double? farmArea,
    String? farmType,
    String? farmNotes,
  }) async {
    final now = DateTime.now();
    final base = _farmer ?? Farmer.empty();
    final farmer = Farmer(
      id: base.id,
      firstName: firstName.trim(),
      lastName: lastName.trim(),
      email: _nullIfBlank(email),
      phone: _nullIfBlank(phone),
      createdAt: _farmer?.createdAt ?? now,
      updatedAt: now,
    );
    final baseFarm = _farm ?? Farm.empty();
    final farm = Farm(
      id: baseFarm.id,
      farmerId: farmer.id,
      name: farmName.trim(),
      location: _nullIfBlank(farmLocation),
      totalArea: farmArea,
      type: _nullIfBlank(farmType),
      notes: _nullIfBlank(farmNotes),
      createdAt: _farm?.createdAt ?? now,
    );
    try {
      await _repository.saveFarmer(farmer);
      await _repository.saveFarm(farm);
      _farmer = farmer;
      _farm = farm;
      _error = null;
      notifyListeners();
      return true;
    } on Exception catch (e) {
      _error = "Erreur lors de l'enregistrement : $e";
      notifyListeners();
      return false;
    }
  }

  /// Oublie le profil en mémoire (après réinitialisation).
  void clear() {
    _farmer = null;
    _farm = null;
    notifyListeners();
  }

  static String? _nullIfBlank(String? value) {
    final v = value?.trim();
    return (v == null || v.isEmpty) ? null : v;
  }
}
