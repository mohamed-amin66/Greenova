// Provider - Module 3 : authentification, verrouillage et inactivité

import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/farmer_models.dart';
import '../repositories/farmer_repository.dart';
import '../services/biometric_service.dart';
import '../services/pin_service.dart';

/// Résultat d'une tentative de déverrouillage par PIN.
enum PinUnlockResult { success, wrongPin, lockedOut }

class AuthProvider with ChangeNotifier {
  AuthProvider({
    required FarmerRepository repository,
    required BiometricAuthenticator biometric,
    PinService? pinService,
    DateTime Function()? clock,
  })  : _repository = repository,
        _biometric = biometric,
        _pinService = pinService ?? PinService(),
        _now = clock ?? DateTime.now;

  /// Nombre d'essais avant blocage temporaire.
  static const int maxAttempts = 5;

  /// Durée du blocage après [maxAttempts] erreurs.
  static const Duration lockoutDuration = Duration(seconds: 30);

  /// Délais proposés pour le verrouillage automatique (secondes).
  static const List<int> autoLockChoices = [60, 120, 300, 600, 900];

  final FarmerRepository _repository;
  final BiometricAuthenticator _biometric;
  final PinService _pinService;
  final DateTime Function() _now;

  AuthConfig? _config;
  bool _isLoaded = false;
  bool _isLocked = true;
  bool _biometricAvailable = false;
  bool _authInProgress = false;
  int _failedAttempts = 0;
  DateTime? _lockoutUntil;
  DateTime? _pausedAt;
  Timer? _inactivityTimer;

  // ---------------- Getters ----------------

  bool get isLoaded => _isLoaded;

  /// Un code PIN a été configuré (profil sécurisé).
  bool get isConfigured => _config?.pinHash != null;

  bool get isLocked => isConfigured && _isLocked;
  bool get biometricAvailable => _biometricAvailable;
  bool get biometricEnabled =>
      (_config?.biometricEnabled ?? false) && _biometricAvailable;
  int get autoLockTimeoutSeconds =>
      _config?.autoLockTimeoutSeconds ?? AuthConfig.defaultAutoLockSeconds;
  int get failedAttempts => _failedAttempts;
  int get remainingAttempts => maxAttempts - _failedAttempts;
  DateTime? get lockoutUntil => _lockoutUntil;

  bool get isLockedOut =>
      _lockoutUntil != null && _now().isBefore(_lockoutUntil!);

  // ---------------- Chargement ----------------

  Future<void> load() async {
    _config = await _repository.getAuthConfig();
    _failedAttempts = await _repository.getFailedAttempts();
    _lockoutUntil = await _repository.getLockoutUntil();
    _biometricAvailable = await _biometric.isAvailable();
    _isLocked = true;
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> refreshBiometricAvailability() async {
    _biometricAvailable = await _biometric.isAvailable();
    notifyListeners();
  }

  // ---------------- Configuration ----------------

  /// Définit le PIN initial (création du profil). Déverrouille l'application.
  Future<void> setupPin(
    String pin, {
    required String farmerId,
    bool enableBiometric = false,
  }) async {
    _assertPinFormat(pin);
    final base = _config ?? AuthConfig.empty();
    _config = base.copyWith(
      farmerId: farmerId,
      pinEnabled: true,
      pinHash: _pinService.hash(pin),
      biometricEnabled: enableBiometric && _biometricAvailable,
      updatedAt: _now(),
    );
    await _repository.saveAuthConfig(_config!);
    await _resetFailures();
    _unlock();
  }

  /// Change le PIN après vérification de l'ancien.
  Future<bool> changePin({
    required String currentPin,
    required String newPin,
  }) async {
    _assertPinFormat(newPin);
    if (!verifyPin(currentPin)) return false;
    _config = _config!.copyWith(
      pinHash: _pinService.hash(newPin),
      updatedAt: _now(),
    );
    await _repository.saveAuthConfig(_config!);
    notifyListeners();
    return true;
  }

  bool verifyPin(String pin) => _pinService.verify(pin, _config?.pinHash);

  /// Demande une empreinte sans rien enregistrer (étape de configuration).
  Future<bool> confirmBiometric() async {
    if (!_biometricAvailable) return false;
    return _runAuth(
      () => _biometric.authenticate(
        reason: "Posez votre doigt pour activer l'empreinte dans Greenova",
      ),
    );
  }

  /// Active l'empreinte après une authentification réussie, ou la désactive.
  Future<bool> setBiometricEnabled({required bool enabled}) async {
    if (_config == null) return false;
    if (enabled) {
      if (!_biometricAvailable) return false;
      final ok = await _runAuth(
        () => _biometric.authenticate(
          reason: "Confirmez votre empreinte pour l'activer dans Greenova",
        ),
      );
      if (!ok) return false;
    }
    _config = _config!.copyWith(biometricEnabled: enabled, updatedAt: _now());
    await _repository.saveAuthConfig(_config!);
    notifyListeners();
    return true;
  }

  Future<void> setAutoLockTimeout(int seconds) async {
    if (_config == null) return;
    _config =
        _config!.copyWith(autoLockTimeoutSeconds: seconds, updatedAt: _now());
    await _repository.saveAuthConfig(_config!);
    _restartInactivityTimer();
    notifyListeners();
  }

  // ---------------- Déverrouillage ----------------

  Future<PinUnlockResult> unlockWithPin(String pin) async {
    if (isLockedOut) return PinUnlockResult.lockedOut;
    if (verifyPin(pin)) {
      await _resetFailures();
      _unlock();
      return PinUnlockResult.success;
    }
    _failedAttempts++;
    if (_failedAttempts >= maxAttempts) {
      _failedAttempts = 0;
      _lockoutUntil = _now().add(lockoutDuration);
      await _repository.saveLockoutUntil(_lockoutUntil);
    }
    await _repository.saveFailedAttempts(_failedAttempts);
    notifyListeners();
    return isLockedOut ? PinUnlockResult.lockedOut : PinUnlockResult.wrongPin;
  }

  Future<bool> unlockWithBiometric() async {
    if (!biometricEnabled) return false;
    final ok = await _runAuth(
      () => _biometric.authenticate(
        reason: 'Déverrouillez Greenova avec votre empreinte',
      ),
    );
    if (ok) {
      await _resetFailures();
      _unlock();
    }
    return ok;
  }

  /// Verrouille immédiatement l'application.
  void lock() {
    if (!isConfigured) return;
    _inactivityTimer?.cancel();
    _isLocked = true;
    notifyListeners();
  }

  // ---------------- Inactivité ----------------

  /// À appeler à chaque interaction de l'utilisateur.
  void registerActivity() {
    if (!isLocked) _restartInactivityTimer();
  }

  void onAppPaused() {
    if (_authInProgress) return;
    _pausedAt = _now();
    _inactivityTimer?.cancel();
  }

  void onAppResumed() {
    if (_authInProgress) return;
    final pausedAt = _pausedAt;
    _pausedAt = null;
    if (pausedAt == null || isLocked) return;
    final away = _now().difference(pausedAt);
    if (away.inSeconds >= autoLockTimeoutSeconds) {
      lock();
    } else {
      _restartInactivityTimer();
    }
  }

  /// Efface le profil de sécurité (réinitialisation complète).
  Future<void> reset() async {
    _inactivityTimer?.cancel();
    await _repository.clearAll();
    _config = null;
    _failedAttempts = 0;
    _lockoutUntil = null;
    _isLocked = true;
    notifyListeners();
  }

  // ---------------- Interne ----------------

  void _unlock() {
    _isLocked = false;
    _restartInactivityTimer();
    notifyListeners();
  }

  void _restartInactivityTimer() {
    _inactivityTimer?.cancel();
    if (!isConfigured || _isLocked) return;
    _inactivityTimer =
        Timer(Duration(seconds: autoLockTimeoutSeconds), lock);
  }

  Future<void> _resetFailures() async {
    _failedAttempts = 0;
    _lockoutUntil = null;
    await _repository.saveFailedAttempts(0);
    await _repository.saveLockoutUntil(null);
  }

  /// La boîte de dialogue biométrique met l'app en pause : on l'ignore.
  Future<bool> _runAuth(Future<bool> Function() action) async {
    _authInProgress = true;
    try {
      return await action();
    } finally {
      _authInProgress = false;
    }
  }

  void _assertPinFormat(String pin) {
    if (!PinService.isValidFormat(pin)) {
      throw ArgumentError(
        'Le PIN doit contenir ${PinService.pinLength} chiffres',
      );
    }
  }

  @override
  void dispose() {
    _inactivityTimer?.cancel();
    super.dispose();
  }
}
