# 🔐 Module 3: Farmer Profile & Security (Profil et identification de l'agriculteur)

**Membre responsable:** Membre 3  
**Fonctionnalité matérielle principale:** Capteur d'empreintes digitales (Biométrie)

## Responsabilités

- Créer un profil local avec informations agriculteur et exploitation
- Configurer l'authentification biométrique
- Déverrouiller l'application avec l'empreinte digitale
- Prévoir un code PIN de secours
- Verrouiller automatiquement après inactivité
- Modifier les informations du profil
- Conserver les données localement

## Structure du module

```
farmer_profile/
├── models/
│   ├── farmer_model.dart
│   ├── farm_model.dart
│   ├── auth_config_model.dart
│   └── security_settings_model.dart
├── services/
│   ├── biometric_service.dart
│   ├── secure_storage_service.dart
│   ├── auth_service.dart
│   └── farmer_repository.dart
├── repositories/
│   └── farmer_repository.dart
├── providers/
│   ├── farmer_provider.dart
│   ├── auth_provider.dart
│   └── session_provider.dart
├── screens/
│   ├── profile_screen.dart
│   ├── edit_profile_screen.dart
│   ├── auth_setup_screen.dart
│   ├── biometric_login_screen.dart
│   ├── pin_login_screen.dart
│   └── security_settings_screen.dart
├── widgets/
│   ├── profile_card.dart
│   ├── biometric_button.dart
│   ├── pin_input_widget.dart
│   └── security_status_badge.dart
└── farmer_profile_module.dart
```

## Modèles de données

### Farmer
- `id`: UUID
- `firstName`: Prénom
- `lastName`: Nom
- `email`: Email (optionnel)
- `phone`: Téléphone (optionnel)
- `createdAt`: Date de création

### Farm
- `id`: UUID
- `farmerId`: Référence à l'agriculteur
- `name`: Nom de l'exploitation
- `location`: Localisation
- `totalArea`: Superficie totale
- `type`: Type de culture principale
- `notes`: Notes générales

### AuthConfig
- `id`: UUID
- `farmerId`: Référence à l'agriculteur
- `biometricEnabled`: Biométrie activée
- `pinEnabled`: PIN activé
- `pinHash`: Hash du PIN (sécurisé)
- `autoLockTimeout`: Délai avant verrouillage (en secondes)

## Services principaux

### BiometricService
- Vérifier disponibilité biométrie
- Authentifier avec empreinte
- Gérer les erreurs biométriques
- Gérer les autorisations

### SecureStorageService
- Stocker PIN chiffré
- Récupérer données sécurisées
- Supprimer données sensibles
- Utiliser flutter_secure_storage

### AuthService
- Vérifier authentification
- Gérer la session
- Mettre à jour inactivité
- Forcer déverrouillage

## Intégrations

- **Database (Drift)**: Stockage du profil et paramètres
- **Secure Storage**: PIN et données sensibles
- **Local Authentication**: Biométrie système
- **Session Management**: Gestion de l'inactivité
