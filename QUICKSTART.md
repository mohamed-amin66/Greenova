# Greenova - Guide de Démarrage Rapide

## 🚀 Installation Rapide

```bash
# 1. Cloner le repository
git clone https://github.com/mohamed-amin66/Greenova.git
cd Greenova

# 2. Installer les dépendances Flutter
flutter pub get

# 3. Générer le code Drift (ORM)
dart run build_runner build

# 4. Lancer l'application
flutter run
```

## 📱 Prérequis

- Flutter SDK (3.0+)
- Dart SDK (3.0+)
- Android Studio / VS Code
- Emulateur Android ou appareil physique
- Git

## 🏗️ Architecture

L'application est organisée en **6 modules indépendants**:

1. **🌱 Santé des plantes** - Caméra + IA
2. **📍 Parcelles** - GPS + Capteurs
3. **🔐 Profil agriculteur** - Biométrie
4. **🌾 Récoltes & Rentabilité** - Caméra
5. **📦 Stock agricole** - Caméra + QR
6. **💧 Irrigation & Planning** - GPS + Notifications

👉 Lire `ARCHITECTURE.md` pour les détails complets.

## 📂 Structure des Dossiers

```
Greenova/
├── lib/
│   ├── core/              # Services globaux et thème
│   ├── shared/            # Modèles et widgets partagés
│   ├── modules/           # 6 modules indépendants
│   │   ├── plant_health/
│   │   ├── plot_management/
│   │   ├── farmer_profile/
│   │   ├── harvest_profitability/
│   │   ├── stock_management/
│   │   └── irrigation_planning/
│   └── main.dart
├── test/                  # Tests unitaires
├── pubspec.yaml           # Dépendances
├── ARCHITECTURE.md        # Guide d'architecture
├── CONTRIBUTING.md        # Guide de contribution
└── README.md              # Vous êtes ici
```

## 👥 Attribution des Modules

| Membre | Module | Dossier |
|--------|--------|---------|
| Membre 1 | Santé des plantes | `lib/modules/plant_health/` |
| Membre 2 | Parcelles | `lib/modules/plot_management/` |
| Membre 3 | Profil agriculteur | `lib/modules/farmer_profile/` |
| Membre 4 | Récoltes & Rentabilité | `lib/modules/harvest_profitability/` |
| Membre 5 | Stock agricole | `lib/modules/stock_management/` |
| Membre 6 | Irrigation & Planning | `lib/modules/irrigation_planning/` |

## 📖 Pour Démarrer Votre Module

1. Lire `CONTRIBUTING.md` pour le workflow
2. Lire le `README.md` de votre module dans `lib/modules/{votre_module}/`
3. Commencer par les modèles de données
4. Implémenter les services
5. Créer le provider (état)
6. Développer les écrans (UI)
7. Ajouter les tests

## 🧪 Tests

```bash
# Lancer tous les tests
flutter test

# Ou pour un module spécifique
flutter test test/modules/plant_health/

# Avec coverage
flutter test --coverage
```

## 📋 Commandes Utiles

```bash
# Nettoyer et reconstruire
flutter clean
dart run build_runner build --delete-conflicting-outputs

# Formatter le code
dart format lib/

# Vérifier les erreurs d'analyse
flutter analyze

# Construire pour Android
flutter build apk

# Lancer en mode debug
flutter run -d emulator-5554
```

## 🛠️ Technologies

- **Flutter** - Framework mobile
- **Dart** - Langage de programmation
- **SQLite + Drift** - Base de données locale
- **Provider** - Gestion d'état
- **Camera** - Capture de photos
- **Geolocator** - Localisation GPS
- **Sensors Plus** - Capteurs de mouvement
- **Local Auth** - Authentification biométrique
- **Flutter Local Notifications** - Notifications
- **TensorFlow Lite** - IA locale (optionnel)

## 📴 Offline-First

Toutes les données principales sont stockées localement dans SQLite. L'application fonctionne à 100% sans connexion Internet.

## 🔐 Sécurité

- Authentification biométrique (Module 3)
- Stockage sécurisé des données sensibles
- PIN de secours
- Verrouillage automatique après inactivité

## 📚 Documentation

- **ARCHITECTURE.md** - Structure complète du projet
- **CONTRIBUTING.md** - Guide de contribution
- **lib/modules/{module}/README.md** - Documentation par module

## 🤝 Collaboration

- Chaque module a ses propres branches
- Communication via GitHub Issues
- Coordination des intégrations dans `lib/shared/`

## ❓ Questions Fréquentes

**Q: Puis-je modifier d'autres modules?**  
A: Non, travaillez uniquement sur votre module. Coordonnez via GitHub Issues pour les modifications partagées.

**Q: Comment partager des données entre modules?**  
A: Utilisez les IDs uniques et les modèles partagés dans `lib/shared/models/`.

**Q: Qu'est-ce que Drift?**  
A: C'est un ORM pour SQLite qui génère du code type-safe. Lisez la doc: https://drift.simonbinder.eu/

**Q: Comment ajouter une nouvelle dépendance?**  
A: Modifiez `pubspec.yaml` et lancez `flutter pub get`. Coordonnez avec l'équipe pour les changements majeurs.

## 🚀 Prochaines Étapes

1. Cloner le repo
2. Configurer votre environnement Flutter
3. Lancer `flutter pub get` et `dart run build_runner build`
4. Lire la documentation de votre module
5. Commencer le développement
6. Créer une PR quand le module est prêt

## 📞 Support

- Consultez `ARCHITECTURE.md` pour les détails techniques
- Lisez le `README.md` de votre module
- Utilisez GitHub Issues pour poser des questions
- Contactez l'équipe pour les blocages

---

**Bonne chance avec Greenova! 🌱**

*Dernière mise à jour: 2026-11-28*  
*Version: 1.0*
