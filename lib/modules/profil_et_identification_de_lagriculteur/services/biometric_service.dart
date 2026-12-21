// Service biométrique (empreinte digitale) - Module 3

import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

/// Interface pour l'authentification biométrique (remplaçable dans les tests).
abstract class BiometricAuthenticator {
  /// Le téléphone possède un capteur ET au moins une empreinte enregistrée.
  Future<bool> isAvailable();

  /// Affiche la boîte de dialogue système. Retourne vrai si reconnu.
  Future<bool> authenticate({required String reason});
}

/// Utilise le mécanisme biométrique sécurisé du système (local_auth).
/// L'application ne reçoit qu'un résultat oui/non : aucune image ou
/// donnée d'empreinte n'est lue ni stockée.
class BiometricService implements BiometricAuthenticator {
  BiometricService({LocalAuthentication? auth})
      : _auth = auth ?? LocalAuthentication();

  final LocalAuthentication _auth;

  @override
  Future<bool> isAvailable() async {
    try {
      final supported = await _auth.isDeviceSupported();
      if (!supported) return false;
      final canCheck = await _auth.canCheckBiometrics;
      if (!canCheck) return false;
      final enrolled = await _auth.getAvailableBiometrics();
      return enrolled.isNotEmpty;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  @override
  Future<bool> authenticate({required String reason}) async {
    try {
      return await _auth.authenticate(
        localizedReason: reason,
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }
}
