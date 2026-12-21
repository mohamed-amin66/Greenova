import 'package:flutter/material.dart';
import 'package:greenova/main.dart';
import 'package:greenova/modules/profil_et_identification_de_lagriculteur/providers/auth_provider.dart';
import 'package:greenova/modules/profil_et_identification_de_lagriculteur/providers/farmer_provider.dart';
import 'package:greenova/modules/profil_et_identification_de_lagriculteur/repositories/farmer_repository.dart';
import 'package:greenova/modules/profil_et_identification_de_lagriculteur/services/biometric_service.dart';
import 'package:greenova/modules/profil_et_identification_de_lagriculteur/services/pin_service.dart';
import 'package:greenova/modules/profil_et_identification_de_lagriculteur/services/secure_storage_service.dart';
import 'package:provider/provider.dart';

/// Faux capteur biométrique contrôlable depuis les tests.
class FakeBiometric implements BiometricAuthenticator {
  FakeBiometric({this.available = false, this.succeed = true});

  bool available;
  bool succeed;
  int calls = 0;

  @override
  Future<bool> isAvailable() async => available;

  @override
  Future<bool> authenticate({required String reason}) async {
    calls++;
    return succeed;
  }
}

class TestEnv {
  TestEnv({bool biometricAvailable = false})
      : store = InMemoryKeyValueStore(),
        biometric = FakeBiometric(available: biometricAvailable) {
    repository = FarmerRepository(store);
    farmer = FarmerProvider(repository);
    auth = AuthProvider(
      repository: repository,
      biometric: biometric,
      pinService: PinService(iterations: 50),
    );
  }

  final InMemoryKeyValueStore store;
  final FakeBiometric biometric;
  late final FarmerRepository repository;
  late final FarmerProvider farmer;
  late final AuthProvider auth;

  Future<void> load() => Future.wait([farmer.load(), auth.load()]);

  Widget app() => MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: farmer),
          ChangeNotifierProvider.value(value: auth),
        ],
        child: const GreenovaApp(),
      );
}
