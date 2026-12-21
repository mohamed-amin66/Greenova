import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/modules/profil_et_identification_de_lagriculteur/providers/auth_provider.dart';
import 'package:greenova/modules/profil_et_identification_de_lagriculteur/repositories/farmer_repository.dart';

import 'test_helpers.dart';

void main() {
  test('profil et configuration conservés après redémarrage', () async {
    final env = TestEnv();
    await env.load();
    expect(env.farmer.hasProfile, isFalse);
    expect(env.auth.isConfigured, isFalse);

    await env.farmer.saveProfile(
      firstName: 'Salma',
      lastName: 'Ben Ali',
      farmName: 'Ferme des Oliviers',
      farmArea: 12.5,
    );
    await env.auth.setupPin('2580', farmerId: env.farmer.farmer!.id);
    expect(env.auth.isLocked, isFalse);

    // « Redémarrage » : nouveaux providers sur le même stockage.
    final repo = FarmerRepository(env.store);
    final restarted = TestEnv()..store.values.addAll(env.store.values);
    await restarted.load();
    expect(await repo.getFarmer(), isNotNull);
    expect(restarted.farmer.farmer!.fullName, 'Salma Ben Ali');
    expect(restarted.farmer.farm!.totalArea, 12.5);
    expect(restarted.auth.isConfigured, isTrue);
    expect(restarted.auth.isLocked, isTrue);
    expect(
      await restarted.auth.unlockWithPin('2580'),
      PinUnlockResult.success,
    );
    expect(restarted.auth.isLocked, isFalse);
  });

  test('blocage temporaire après 5 erreurs de PIN', () async {
    final env = TestEnv();
    await env.load();
    await env.auth.setupPin('1111', farmerId: 'f1');
    env.auth.lock();

    for (var i = 0; i < AuthProvider.maxAttempts - 1; i++) {
      expect(await env.auth.unlockWithPin('0000'), PinUnlockResult.wrongPin);
    }
    expect(await env.auth.unlockWithPin('0000'), PinUnlockResult.lockedOut);
    expect(env.auth.isLockedOut, isTrue);
    // Même le bon code est refusé pendant le blocage.
    expect(await env.auth.unlockWithPin('1111'), PinUnlockResult.lockedOut);
    expect(env.auth.isLocked, isTrue);
  });

  test('changement du PIN', () async {
    final env = TestEnv();
    await env.load();
    await env.auth.setupPin('1111', farmerId: 'f1');
    expect(
      await env.auth.changePin(currentPin: '9999', newPin: '2222'),
      isFalse,
    );
    expect(
      await env.auth.changePin(currentPin: '1111', newPin: '2222'),
      isTrue,
    );
    expect(env.auth.verifyPin('2222'), isTrue);
    expect(env.auth.verifyPin('1111'), isFalse);
  });

  test("empreinte : activée seulement si disponible et confirmée", () async {
    final env = TestEnv(biometricAvailable: true);
    await env.load();
    await env.auth.setupPin('1111', farmerId: 'f1');

    env.biometric.succeed = false;
    expect(await env.auth.setBiometricEnabled(enabled: true), isFalse);
    expect(env.auth.biometricEnabled, isFalse);

    env.biometric.succeed = true;
    expect(await env.auth.setBiometricEnabled(enabled: true), isTrue);
    expect(env.auth.biometricEnabled, isTrue);

    env.auth.lock();
    expect(await env.auth.unlockWithBiometric(), isTrue);
    expect(env.auth.isLocked, isFalse);
  });

  test('empreinte indisponible : PIN uniquement', () async {
    final env = TestEnv();
    await env.load();
    await env.auth.setupPin('1111', farmerId: 'f1', enableBiometric: true);
    expect(env.auth.biometricEnabled, isFalse);
    env.auth.lock();
    expect(await env.auth.unlockWithBiometric(), isFalse);
    expect(env.auth.isLocked, isTrue);
  });

  test('verrouillage au retour si absence plus longue que le délai', () async {
    var now = DateTime(2026, 1, 1, 8);
    final env = TestEnv();
    final auth = AuthProvider(
      repository: env.repository,
      biometric: env.biometric,
      clock: () => now,
    );
    await auth.load();
    await auth.setupPin('1111', farmerId: 'f1');
    await auth.setAutoLockTimeout(60);

    auth.onAppPaused();
    now = now.add(const Duration(seconds: 30));
    auth.onAppResumed();
    expect(auth.isLocked, isFalse);

    auth.onAppPaused();
    now = now.add(const Duration(seconds: 61));
    auth.onAppResumed();
    expect(auth.isLocked, isTrue);
    auth.dispose();
  });
}
