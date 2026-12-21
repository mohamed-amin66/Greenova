# Module 3 — Profil et identification de l'agriculteur

Objectif (cahier des charges §4, Gestion 3) : personnaliser l'application et
protéger l'accès aux informations de l'exploitation, **sans Internet**.

## Fonctionnalités

| Exigence du cahier des charges | Implémentation |
|---|---|
| Créer un profil local (nom, prénom, exploitation) | `ProfileSetupScreen` (1er lancement) + `ProfileForm` |
| Configurer l'authentification biométrique | Étape « empreinte » de la création + `SecuritySettingsScreen` |
| Déverrouiller avec l'empreinte si compatible | `LockScreen` → `AuthProvider.unlockWithBiometric()` (`local_auth`) |
| Code PIN de secours | PIN à 4 chiffres, haché PBKDF2-HMAC-SHA256 + sel (`PinService`) |
| Verrouillage automatique après inactivité | `InactivityDetector` + minuteur dans `AuthProvider` (1 à 15 min, 5 min par défaut) ; verrouillage aussi au retour d'arrière-plan |
| Modifier les informations du profil | `ProfileScreen` → `EditProfileScreen` |
| Conserver le profil dans le stockage local | `FarmerRepository` sur `flutter_secure_storage` (chiffré, Android Keystore) |

Sécurité supplémentaire : blocage de 30 s après 5 PIN erronés (compteur
conservé même si l'app est fermée), changement de PIN avec vérification de
l'ancien, réinitialisation complète du profil.

Aucune donnée biométrique n'est stockée : l'application reçoit seulement un
résultat oui/non du système Android.

## Structure

```
models/        Farmer, Farm, AuthConfig (+ toMap/fromMap)
services/      SecureStorageService, BiometricService, PinService
repositories/  FarmerRepository
providers/     FarmerProvider (profil), AuthProvider (verrouillage)
screens/       ProfileSetup, Lock, Profile, EditProfile, SecuritySettings, ChangePin
widgets/       PinPad, ProfileForm, InactivityDetector, AuthGate, LockOverlay
```

## Intégration avec les autres modules

- `context.watch<FarmerProvider>().reference` renvoie un `FarmerReference`
  (modèle partagé) avec l'id de l'agriculteur et le nom de l'exploitation.
- `context.read<AuthProvider>().lock()` verrouille l'application.
- `main.dart` : `AuthGate` (accueil) et `LockOverlay` (dans `MaterialApp.builder`)
  protègent toute l'application, y compris les pages ouvertes.

## Android

- `MainActivity` hérite de `FlutterFragmentActivity` (requis par `local_auth`).
- Permission `USE_BIOMETRIC` dans `AndroidManifest.xml`.

## Tests

```
flutter test test/modules/profil_et_identification_de_lagriculteur/
```

Couvre : hachage du PIN, persistance après redémarrage, blocage après 5
erreurs, changement de PIN, activation de l'empreinte, verrouillage
automatique, parcours complet de création du profil et modification.
