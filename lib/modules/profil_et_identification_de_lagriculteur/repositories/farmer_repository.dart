// Repository - Module 3 : Profil et identification de l'agriculteur
//
// Les données sont conservées localement (stockage chiffré du téléphone),
// sans compte en ligne ni serveur distant.

import 'dart:convert';

import '../models/farmer_models.dart';
import '../services/secure_storage_service.dart';

class FarmerRepository {
  FarmerRepository(this._store);

  static const String farmerKey = 'greenova.profile.farmer';
  static const String farmKey = 'greenova.profile.farm';
  static const String authConfigKey = 'greenova.profile.auth_config';
  static const String failedAttemptsKey = 'greenova.profile.failed_attempts';
  static const String lockoutUntilKey = 'greenova.profile.lockout_until';

  final KeyValueStore _store;

  // ---------------- Profil ----------------

  Future<Farmer?> getFarmer() async {
    final map = await _readJson(farmerKey);
    return map == null ? null : Farmer.fromMap(map);
  }

  Future<void> saveFarmer(Farmer farmer) =>
      _store.write(farmerKey, jsonEncode(farmer.toMap()));

  Future<Farm?> getFarm() async {
    final map = await _readJson(farmKey);
    return map == null ? null : Farm.fromMap(map);
  }

  Future<void> saveFarm(Farm farm) =>
      _store.write(farmKey, jsonEncode(farm.toMap()));

  // ---------------- Sécurité ----------------

  Future<AuthConfig?> getAuthConfig() async {
    final map = await _readJson(authConfigKey);
    return map == null ? null : AuthConfig.fromMap(map);
  }

  Future<void> saveAuthConfig(AuthConfig config) =>
      _store.write(authConfigKey, jsonEncode(config.toMap()));

  Future<int> getFailedAttempts() async =>
      int.tryParse(await _store.read(failedAttemptsKey) ?? '') ?? 0;

  Future<void> saveFailedAttempts(int value) =>
      _store.write(failedAttemptsKey, value.toString());

  Future<DateTime?> getLockoutUntil() async {
    final raw = await _store.read(lockoutUntilKey);
    return raw == null ? null : DateTime.tryParse(raw);
  }

  Future<void> saveLockoutUntil(DateTime? value) => value == null
      ? _store.delete(lockoutUntilKey)
      : _store.write(lockoutUntilKey, value.toIso8601String());

  /// Supprime toutes les données du module (réinitialisation).
  Future<void> clearAll() async {
    for (final key in [
      farmerKey,
      farmKey,
      authConfigKey,
      failedAttemptsKey,
      lockoutUntilKey,
    ]) {
      await _store.delete(key);
    }
  }

  Future<Map<String, dynamic>?> _readJson(String key) async {
    final raw = await _store.read(key);
    if (raw == null) return null;
    try {
      return jsonDecode(raw) as Map<String, dynamic>;
    } on FormatException {
      return null;
    }
  }
}
