import 'package:flutter/material.dart';
import 'package:greenova/core/storage/local_json_store.dart';
import 'package:greenova/main.dart';
import 'package:greenova/modules/irrigation_et_planning_agricole/providers/irrigation_provider.dart';
import 'package:greenova/modules/irrigation_et_planning_agricole/repositories/irrigation_repository.dart';
import 'package:greenova/modules/irrigation_et_planning_agricole/services/location_service.dart';
import 'package:greenova/modules/irrigation_et_planning_agricole/services/reminder_service.dart';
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

/// Faux GPS : renvoie toujours la même position (ou une erreur).
class FakeLocation implements LocationService {
  FakeLocation({this.point = const GeoPoint(36.8065, 10.1815), this.error});

  GeoPoint point;
  String? error;
  int calls = 0;

  @override
  Future<LocationResult> currentPosition() async {
    calls++;
    final e = error;
    return e == null ? LocationResult.success(point) : LocationResult.failure(e);
  }
}

class TestEnv {
  TestEnv({bool biometricAvailable = false, DateTime Function()? clock})
      : clock = clock ?? DateTime.now,
        store = InMemoryKeyValueStore(),
        biometric = FakeBiometric(available: biometricAvailable) {
    repository = FarmerRepository(store);
    farmer = FarmerProvider(repository);
    auth = AuthProvider(
      repository: repository,
      biometric: biometric,
      pinService: PinService(iterations: 50),
    );
    irrigation = IrrigationProvider(
      repository: IrrigationRepository(irrigationStore),
      reminders: reminders,
      clock: clock,
    );
  }

  final InMemoryKeyValueStore store;
  final FakeBiometric biometric;
  late final FarmerRepository repository;
  late final FarmerProvider farmer;
  late final AuthProvider auth;

  final DateTime Function() clock;
  final MemoryJsonStore irrigationStore = MemoryJsonStore();
  final NoopReminders reminders = NoopReminders(supported: true);
  final FakeLocation location = FakeLocation();
  late final IrrigationProvider irrigation;

  Future<void> load() => Future.wait([farmer.load(), auth.load(), irrigation.load()]);

  Widget app() => MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: farmer),
          ChangeNotifierProvider.value(value: auth),
          ChangeNotifierProvider.value(value: irrigation),
          Provider<LocationService>.value(value: location),
        ],
        child: const GreenovaApp(),
      );
}
