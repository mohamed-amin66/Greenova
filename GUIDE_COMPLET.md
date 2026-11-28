# 🌱 Greenova - Guide Complet de Démarrage

## 📱 Vue d'ensemble du Projet

**Greenova** est une application mobile Flutter pour la gestion agricole hors ligne, organisée en **6 modules indépendants** correspondant aux 6 membres de l'équipe.

---

## 📊 Attribution des Modules

| # | Membre | Module | Dossier | Matériel |
|---|--------|--------|---------|----------|
| 1 | Membre 1 | **Santé et croissance des plantes** | `lib/modules/sante_et_croissance_des_plantes/` | Caméra + IA |
| 2 | Membre 2 | **Parcelles et caractéristiques** | `lib/modules/parcelles_et_caracteristiques/` | GPS + Capteurs |
| 3 | Membre 3 | **Profil et identification** | `lib/modules/profil_et_identification/` | Biométrie |
| 4 | Membre 4 | **Récoltes et rentabilité** | `lib/modules/recoltes_et_rentabilite/` | Caméra |
| 5 | Membre 5 | **Stock agricole** | `lib/modules/stock_agricole/` | Caméra + QR |
| 6 | Membre 6 | **Irrigation et planning** | `lib/modules/irrigation_et_planning/` | GPS + Notifications |

---

## 🏗️ Structure du Projet

```
Greenova/
├── lib/
│   ├── main.dart                              # Point d'entrée
│   │
│   ├── core/                                  # Services globaux
│   │   ├── models/
│   │   │   └── base_model.dart               # Modèle de base
│   │   ├── repositories/
│   │   │   └── base_repository.dart          # Repository de base
│   │   ├── providers/
│   │   │   └── base_provider.dart            # Provider de base
│   │   ├── services/
│   │   │   └── base_service.dart             # Service de base
│   │   ├── constants/                         # Constantes globales
│   │   ├── utils/                             # Utilitaires
│   │   └── theme/
│   │       └── app_theme.dart                # Thème global
│   │
│   ├── shared/                                # Code partagé
│   │   ├── models/
│   │   │   ├── crop_model.dart               # Culture (partagée)
│   │   │   ├── plot_reference_model.dart     # Référence parcelle
│   │   │   └── farmer_reference_model.dart   # Référence agriculteur
│   │   ├── widgets/                           # Widgets réutilisables
│   │   └── repositories/                      # Repositories génériques
│   │
│   └── modules/                               # 6 modules indépendants
│       │
│       ├── sante_et_croissance_des_plantes/  # MODULE 1 - Membre 1
│       │   ├── models/
│       │   │   └── plant_models.dart         # Plant, Observation, Disease
│       │   ├── services/
│       │   │   ├── camera_service.dart       # Service caméra
│       │   │   ├── ai_service.dart           # Service IA
│       │   │   └── plant_repository.dart     # Repository
│       │   ├── repositories/
│       │   ├── providers/
│       │   │   └── plant_provider.dart       # Provider
│       │   ├── screens/
│       │   │   └── plant_screens.dart        # Écrans
│       │   ├── widgets/
│       │   └── README.md                     # Documentation
│       │
│       ├── parcelles_et_caracteristiques/    # MODULE 2 - Membre 2
│       │   ├── models/
│       │   │   └── plot_models.dart          # Plot, GPSPoint, TerrainData
│       │   ├── services/
│       │   │   ├── gps_service.dart
│       │   │   ├── sensor_service.dart
│       │   │   └── plot_repository.dart
│       │   ├── providers/
│       │   ├── screens/
│       │   ├── widgets/
│       │   └── README.md
│       │
│       ├── profil_et_identification/        # MODULE 3 - Membre 3
│       │   ├── models/
│       │   │   └── farmer_models.dart        # Farmer, Farm, AuthConfig
│       │   ├── services/
│       │   │   ├── biometric_service.dart
│       │   │   ├── secure_storage_service.dart
│       │   │   └── farmer_repository.dart
│       │   ├── providers/
│       │   ├── screens/
│       │   ├── widgets/
│       │   └── README.md
│       │
│       ├── recoltes_et_rentabilite/         # MODULE 4 - Membre 4
│       │   ├── models/
│       │   │   └── harvest_models.dart       # Harvest, Revenue, Expense, Profitability
│       │   ├── services/
│       │   │   ├── harvest_service.dart
│       │   │   ├── profitability_calculator.dart
│       │   │   └── harvest_repository.dart
│       │   ├── providers/
│       │   ├── screens/
│       │   ├── widgets/
│       │   └── README.md
│       │
│       ├── stock_agricole/                  # MODULE 5 - Membre 5
│       │   ├── models/
│       │   │   └── stock_models.dart         # Product, StockMovement, StockLevel, StockAlert
│       │   ├── services/
│       │   │   ├── qr_scanner_service.dart
│       │   │   ├── stock_service.dart
│       │   │   └── stock_repository.dart
│       │   ├── providers/
│       │   ├── screens/
│       │   ├── widgets/
│       │   └── README.md
│       │
│       └── irrigation_et_planning/          # MODULE 6 - Membre 6
│           ├── models/
│           │   └── irrigation_models.dart    # IrrigationSchedule, IrrigationRecord, IrrigationPlan
│           ├── services/
│           │   ├── irrigation_scheduler_service.dart
│           │   ├── notification_service.dart
│           │   └── irrigation_repository.dart
│           ├── providers/
│           ├── screens/
│           ├── widgets/
│           └── README.md
│
├── pubspec.yaml                              # Dépendances
├── analysis_options.yaml                     # Linting
├── ARCHITECTURE.md                           # Guide d'architecture
├── CONTRIBUTING.md                           # Guide de contribution
├── QUICKSTART.md                             # Démarrage rapide
└── README.md                                 # Description générale
```

---

## 🚀 Installation et Configuration

### Prérequis
- Flutter SDK 3.0+
- Dart SDK 3.0+
- Android Studio / VS Code
- Git

### Étapes d'installation

```bash
# 1. Cloner le repository
git clone https://github.com/mohamed-amin66/Greenova.git
cd Greenova

# 2. Installer les dépendances Flutter
flutter pub get

# 3. Générer le code Drift (ORM SQLite)
dart run build_runner build

# 4. Vérifier l'environnement
flutter doctor

# 5. Lancer l'application
flutter run
```

---

## 📋 Structure de Chaque Module

Chaque module contient :

### 1. **Models** (`models/`)
Définissent les structures de données du module.

Exemple pour Module 1 :
```dart
// sante_et_croissance_des_plantes/models/plant_models.dart
class Plant {
  final String id;
  final String cropId;
  final String plotId;
  final DateTime plantedDate;
  final String healthStatus;
  // ...
}

class Observation {
  final String id;
  final String plantId;
  final DateTime date;
  // ...
}

class Disease {
  final String id;
  final String name;
  final String severity;
  // ...
}
```

### 2. **Services** (`services/`)
Contiennent la logique métier et les services matériels.

```dart
// Exemple de structure
abstract class PlantRepository {
  Future<List<Plant>> getAll();
  Future<Plant?> getById(String id);
  Future<String> create(Plant plant);
  Future<void> update(Plant plant);
  Future<void> delete(String id);
}
```

### 3. **Repositories** (`repositories/`)
Accès aux données et à la base de données.

```dart
class PlantRepository implements BaseRepository<Plant> {
  // Implémentation CRUD
  // Accès à Drift (SQLite)
  // Requêtes filtrées
}
```

### 4. **Providers** (`providers/`)
Gestion d'état avec Provider.

```dart
class PlantProvider with ChangeNotifier {
  List<Plant> _plants = [];
  Plant? _selectedPlant;
  bool _isLoading = false;
  String? _error;

  Future<void> loadAllPlants() async { /* ... */ }
  Future<bool> createPlant(Plant plant) async { /* ... */ }
  // ...
}
```

### 5. **Screens** (`screens/`)
Écrans de l'interface utilisateur.

```dart
class PlantListScreen extends StatefulWidget { /* ... */ }
class PlantDetailScreen extends StatefulWidget { /* ... */ }
class PlantCameraScreen extends StatefulWidget { /* ... */ }
```

### 6. **Widgets** (`widgets/`)
Composants réutilisables du module.

```dart
class PlantCard extends StatelessWidget { /* ... */ }
class DiseaseBadge extends StatelessWidget { /* ... */ }
class ObservationHistory extends StatelessWidget { /* ... */ }
```

---

## 🔄 Flux de Travail de Développement

### Pour Chaque Membre

#### Étape 1: Lire la Documentation
1. Lire `ARCHITECTURE.md` - Vue d'ensemble
2. Lire le `README.md` de votre module - Détails spécifiques
3. Consulter `CONTRIBUTING.md` - Workflow Git

#### Étape 2: Développer le Module

**Phase 1: Modèles**
```dart
// lib/modules/{votre_module}/models/{model_name}.dart
class MonModele {
  final String id;
  final String nom;
  // ... propriétés
  
  factory MonModele.empty() { /* ... */ }
  MonModele copyWith({ /* ... */ }) { /* ... */ }
}
```

**Phase 2: Repository**
```dart
// lib/modules/{votre_module}/repositories/{repository_name}.dart
class MonRepository implements BaseRepository<MonModele> {
  @override
  Future<List<MonModele>> getAll() async { /* TODO */ }
  @override
  Future<MonModele?> getById(String id) async { /* TODO */ }
  // ...
}
```

**Phase 3: Provider**
```dart
// lib/modules/{votre_module}/providers/{provider_name}.dart
class MonProvider with ChangeNotifier {
  final MonRepository _repository;
  
  List<MonModele> _items = [];
  bool _isLoading = false;
  
  Future<void> loadAll() async { /* TODO */ }
  Future<bool> create(MonModele item) async { /* TODO */ }
  // ...
}
```

**Phase 4: Écrans**
```dart
// lib/modules/{votre_module}/screens/{screen_name}.dart
class MonListScreen extends StatefulWidget { /* ... */ }
class MonDetailScreen extends StatefulWidget { /* ... */ }
class MonFormScreen extends StatefulWidget { /* ... */ }
```

**Phase 5: Widgets**
```dart
// lib/modules/{votre_module}/widgets/{widget_name}.dart
class MonCard extends StatelessWidget { /* ... */ }
class MonBadge extends StatelessWidget { /* ... */ }
```

#### Étape 3: Tests
```bash
# Tests unitaires
flutter test test/modules/{votre_module}/

# Tests du widget
flutter test test/modules/{votre_module}/screens/
```

#### Étape 4: Commit et Push
```bash
# Créer une branche locale
git checkout -b feat/module-{nom}

# Faire les modifications
# ...

# Formatter le code
dart format lib/modules/{votre_module}/

# Vérifier les erreurs
flutter analyze

# Committer
git add lib/modules/{votre_module}/
git commit -m "feat({module}): {description courte}"

# Pousser
git push origin feat/module-{nom}
```

---

## 📚 Modèles Partagés

Les modèles suivants sont utilisés par **tous les modules** :

### Crop (Culture)
```dart
class Crop {
  final String id;
  final String name;           // "Tomate", "Blé", etc.
  final String scientificName; // "Solanum lycopersicum"
  final String season;         // "Printemps", "Été", etc.
  final int plantingDaysToMaturity; // Jours jusqu'à maturité
  // ...
}
```

**Utilisé par:**
- Module 1: Associer des plantes à une culture
- Module 2: Associer une culture à une parcelle
- Module 4: Enregistrer récoltes par culture
- Module 5: Associer produits à des cultures
- Module 6: Planning d'irrigation par culture

### PlotReference (Référence Parcelle)
```dart
class PlotReference {
  final String id;
  final String name;        // "Parcelle Nord"
  final double latitude;
  final double longitude;
  final double areaInHectares;
  final String? cropId;     // Référence à Crop
  // ...
}
```

**Utilisé par:**
- Module 1: Associer plantes à une parcelle
- Module 4: Enregistrer récoltes par parcelle
- Module 5: Associer mouvements de stock à une parcelle
- Module 6: Planning d'irrigation par parcelle

### FarmerReference (Référence Agriculteur)
```dart
class FarmerReference {
  final String id;
  final String firstName;
  final String lastName;
  final String? email;
  final String? phone;
  final String? farmName;
  // ...
}
```

**Utilisé par:** Tous les modules pour connaître le propriétaire

---

## 🗄️ Base de Données (Drift/SQLite)

### Configuration Drift

```dart
// À implémenter: lib/core/database/app_database.dart
import 'package:drift/drift.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  PlantsTable,
  ObservationsTable,
  PlotsTable,
  GPSPointsTable,
  // ... autres tables
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());
  
  @override
  int get schemaVersion => 1;
}
```

### Tables par Module

| Module | Tables |
|--------|--------|
| **Module 1** | plants, observations, diseases |
| **Module 2** | plots, gps_points, terrain_data |
| **Module 3** | farmers, farms, auth_config |
| **Module 4** | harvests, revenues, expenses, profitability |
| **Module 5** | products, stock_movements, stock_levels, stock_alerts |
| **Module 6** | irrigation_schedules, irrigation_records, irrigation_plans |

---

## 🛠️ Commandes Utiles

```bash
# Installer les dépendances
flutter pub get

# Générer le code Drift
dart run build_runner build

# Nettoyer et régénérer
flutter clean && dart run build_runner build --delete-conflicting-outputs

# Formatter le code
dart format lib/

# Analyser les erreurs
flutter analyze

# Lancer les tests
flutter test

# Lancer l'app
flutter run

# Build APK
flutter build apk

# Build App Bundle
flutter build appbundle
```

---

## 📞 Communication Entre Modules

### Via IDs Partagés
```dart
// Module 1 crée une plante pour une parcelle
final plant = Plant(
  id: 'plant-001',
  cropId: 'crop-123',  // ID partagé
  plotId: 'plot-456',  // ID partagé
  // ...
);

// Module 2 retrouve la parcelle
final plot = await plotRepository.getById('plot-456');

// Module 4 retrouve les récoltes de cette parcelle
final harvests = await harvestRepository.getByPlotId('plot-456');
```

### Via Services Globaux
```dart
// Module 6 déclenche une notification
final notificationService = getIt<NotificationService>();
await notificationService.showNotification(
  title: 'Irrigation',
  body: 'Rappel: irrigation parcelle Nord',
);

// Tous les modules reçoivent la notification
```

---

## ✅ Checklist d'Implémentation

### Pour Chaque Module

- [ ] **Modèles** créés et documentés
- [ ] **Repository** implémenté avec CRUD complet
- [ ] **Provider** créé avec gestion d'état
- [ ] **Écrans** principaux implémentés
  - [ ] Liste
  - [ ] Détail
  - [ ] Création/Édition
  - [ ] Suppression
- [ ] **Widgets** réutilisables créés
- [ ] **Tests unitaires** écrits (services)
- [ ] **Tests de widgets** écrits (écrans)
- [ ] **Tests d'intégration** écrits
- [ ] **Documentation** complétée
- [ ] **Code formaté** (dart format)
- [ ] **Analyse** vérifiée (flutter analyze)
- [ ] **PR créée** sur GitHub

---

## 🤝 Collaboration et Intégration

### Partager des Données

1. **Via IDs Partagés:**
   - Chaque entité a un `id` UUID unique
   - Les autres modules peuvent retrouver l'entité via cet `id`

2. **Via Services Globaux:**
   - `AppDatabase` - Base de données partagée
   - `NotificationService` - Notifications
   - `AuthService` - Authentification

3. **Via Modèles Partagés:**
   - `Crop` - Culture
   - `PlotReference` - Référence parcelle
   - `FarmerReference` - Référence agriculteur

### Éviter les Conflits

- **Ne modifiez PAS** les autres modules directement
- **Coordonnez** les changements aux modèles partagés
- **Utilisez** les IDs pour les références croisées
- **Testez** l'intégration avec les autres modules

---

## 📖 Documentation

Chaque module a un `README.md` avec:
- Responsabilités complètes
- Structure interne détaillée
- Modèles de données
- Services à implémenter
- Intégrations avec autres modules
- Checklist d'implémentation

**Lire le README.md de votre module AVANT de commencer!**

---

## 🆘 Dépannage

### Build Drift échoue
```bash
flutter clean
dart run build_runner build --delete-conflicting-outputs
```

### Dépendances manquantes
```bash
flutter pub get
flutter pub upgrade
```

### Erreurs d'analyse
```bash
flutter analyze
dart format lib/
```

### Emulateur ne démarre pas
```bash
flutter emulators --launch emulator_id
```

---

## 🎯 Prochaines Étapes

1. ✅ Cloner le repository
2. ✅ Installer les dépendances
3. ✅ Générer le code Drift
4. 👉 **Lire le README.md de votre module**
5. 👉 **Commencer le développement**
6. 👉 **Créer une PR quand le module est prêt**

---

## 📞 Support

- Consultez `ARCHITECTURE.md` pour les détails techniques
- Lisez le `README.md` de votre module
- Utilisez GitHub Issues pour les questions
- Contactez l'équipe pour les blocages

---

**Bienvenue dans Greenova! 🌱**

*Dernière mise à jour: 2026-11-28*  
*Version: 1.1*
