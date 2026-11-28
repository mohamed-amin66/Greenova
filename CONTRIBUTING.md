# Greenova Contribution Guide

## 🎯 Pour chaque membre de l'équipe

Chaque membre est responsable d'un module complet. Voici le workflow recommandé :

### Phase 1: Setup Initial
```bash
# 1. Cloner le repo (déjà fait)
git clone https://github.com/mohamed-amin66/Greenova.git
cd Greenova

# 2. Installer les dépendances
flutter pub get

# 3. Générer le code Drift
dart run build_runner build

# 4. Vérifier que tout fonctionne
flutter run
```

### Phase 2: Développement du Module

#### Étape 1: Créer les modèles
- Localisation: `lib/modules/{votre_module}/models/`
- Incluez tous les champs pertinents
- Exemple: `PlantModel`, `DiseaseModel`, `ObservationModel`

#### Étape 2: Implémenter les services
- Localisation: `lib/modules/{votre_module}/services/`
- Services métier (calculs, logique)
- Services matériels (caméra, GPS, etc.)
- Repository pour accès BD

#### Étape 3: Créer le provider (état)
- Localisation: `lib/modules/{votre_module}/providers/`
- Gestion d'état avec `Provider`
- Interaction avec les services
- Exemple: `PlantProvider`

#### Étape 4: Créer les écrans (UI)
- Localisation: `lib/modules/{votre_module}/screens/`
- Lister, créer, modifier, afficher les données
- Consommer le provider pour l'état

#### Étape 5: Créer les widgets réutilisables
- Localisation: `lib/modules/{votre_module}/widgets/`
- Composants visuels réutilisables
- Cartes, badges, indicateurs, etc.

#### Étape 6: Tester
- Écrire des tests unitaires pour les services
- Écrire des tests de widget pour les écrans
- Vérifier l'intégration avec les autres modules

### Phase 3: Intégration
- Partager les identifiants (IDs) entre modules
- Utiliser les modèles partagés depuis `lib/shared/models/`
- Tester les flux entre modules

---

## 📋 Checklist par Module

### Module 1: Santé des plantes (Membre 1)
- [ ] Modèles: Plant, Disease, Observation, Crop
- [ ] Services: CameraService, AIService, PlantRepository
- [ ] Provider: PlantProvider
- [ ] Screens: PlantListScreen, PlantDetailScreen, CameraScreen, DiseaseAnalysisScreen
- [ ] Widgets: PlantCard, DiseaseBadge, ObservationHistory
- [ ] Tests unitaires et de widgets
- [ ] Intégration avec Plot (Module 2) et Crop partagé

### Module 2: Parcelles (Membre 2)
- [ ] Modèles: Plot, GPSPoint, TerrainData
- [ ] Services: GPSService, SensorService, PlotCalculationService, PlotRepository
- [ ] Provider: PlotProvider, GPSProvider
- [ ] Screens: PlotListScreen, PlotDetailScreen, MapScreen, GPSTrackingScreen
- [ ] Widgets: PlotCard, MapWidget, GPSStatusIndicator, SlopeMeasurementWidget
- [ ] Tests unitaires et de widgets
- [ ] Intégration avec Plant (Module 1)

### Module 3: Profil (Membre 3)
- [ ] Modèles: Farmer, Farm, AuthConfig
- [ ] Services: BiometricService, SecureStorageService, AuthService, FarmerRepository
- [ ] Provider: FarmerProvider, AuthProvider, SessionProvider
- [ ] Screens: ProfileScreen, EditProfileScreen, AuthSetupScreen, BiometricLoginScreen, PINLoginScreen
- [ ] Widgets: ProfileCard, BiometricButton, PINInputWidget, SecurityStatusBadge
- [ ] Tests unitaires
- [ ] Vérouillage automatique après inactivité

### Module 4: Récoltes (Membre 4)
- [ ] Modèles: Harvest, Revenue, Expense, Profitability
- [ ] Services: HarvestService, ProfitabilityCalculator, HarvestRepository
- [ ] Provider: HarvestProvider, ProfitabilityProvider, SeasonProvider
- [ ] Screens: HarvestListScreen, HarvestFormScreen, RevenueExpenseScreen, ProfitabilityDashboard
- [ ] Widgets: HarvestCard, RevenueCard, ExpenseCard, ProfitabilityChart
- [ ] Tests unitaires et de widgets
- [ ] Intégration avec Plot (Module 2)

### Module 5: Stock (Membre 5)
- [ ] Modèles: Product, StockMovement, StockLevel, StockAlert
- [ ] Services: QRScannerService, StockService, AlertService, StockRepository
- [ ] Provider: StockProvider, ProductProvider, AlertProvider
- [ ] Screens: StockDashboard, ProductList, ProductForm, StockMovement, QRScanner, Alerts
- [ ] Widgets: ProductCard, StockLevelIndicator, MovementCard, AlertBadge, QRScannerWidget
- [ ] Tests unitaires et de widgets
- [ ] Intégration notifications avec Module 6

### Module 6: Irrigation (Membre 6)
- [ ] Modèles: IrrigationSchedule, IrrigationRecord, IrrigationPlan
- [ ] Services: IrrigationSchedulerService, NotificationService, GPSLocationService, WaterCalculator, IrrigationRepository
- [ ] Provider: IrrigationProvider, ScheduleProvider, NotificationProvider
- [ ] Screens: IrrigationDashboard, ScheduleList, ScheduleForm, IrrigationRecord, History
- [ ] Widgets: ScheduleCard, IrrigationRecordCard, FrequencySelector, TimePickerWidget
- [ ] Tests unitaires et de widgets
- [ ] Notifications locales fonctionnelles
- [ ] Intégration avec Plot (Module 2)

---

## 🔄 Workflow Git

### Pour développer votre module:

```bash
# 1. Se positionner dans le repo
cd Greenova

# 2. Créer une branche locale pour votre module
git checkout -b feat/module-{votre-module}
# Exemple: git checkout -b feat/module-plant-health

# 3. Faire les modifications dans votre dossier de module
# Exemple: lib/modules/plant_health/

# 4. Tester votre module
flutter test

# 5. Formatter le code
dart format lib/modules/{votre-module}/

# 6. Committer les changements
git add lib/modules/{votre-module}/
git commit -m "feat(module): {description courte}"
# Exemple: git commit -m "feat(plant_health): add camera service and models"

# 7. Pousser votre branche
git push origin feat/module-{votre-module}

# 8. Créer une Pull Request sur GitHub
# (sera fait manuellement par l'équipe)
```

### Notes importantes:
- **NE PAS modifier** les autres modules directement
- **NE PAS modifier** `lib/shared/` ou `lib/core/` sans coordination
- **Toujours** tester votre code avant de committer
- **Respecter** les conventions de nommage
- **Documenter** votre code

---

## 🧪 Testing

Chaque module doit avoir des tests:

```bash
# Lancer les tests
flutter test

# Ou spécifiquement pour un module
flutter test test/modules/plant_health/

# Avec coverage
flutter test --coverage
```

Structure des tests:
```
test/
└── modules/
    └── plant_health/
        ├── plant_provider_test.dart
        ├── plant_repository_test.dart
        ├── camera_service_test.dart
        └── screens/
            └── plant_list_screen_test.dart
```

---

## 📚 Ressources Utiles

### Documentation
- [Flutter](https://flutter.dev/docs)
- [Provider Package](https://pub.dev/packages/provider)
- [Drift (SQLite)](https://drift.simonbinder.eu/)
- [Camera Plugin](https://pub.dev/packages/camera)
- [Geolocator](https://pub.dev/packages/geolocator)
- [Local Auth](https://pub.dev/packages/local_auth)

### Conventions
- Lire `ARCHITECTURE.md` pour comprendre la structure globale
- Lire le `README.md` de votre module pour les détails spécifiques
- Consulter le `pubspec.yaml` pour les dépendances disponibles

---

## 🆘 Problèmes Courants

### Build Drift échoue
```bash
# Nettoyer et régénérer
flutter clean
dart run build_runner build --delete-conflicting-outputs
```

### Dépendances manquantes
```bash
# Réinstaller
flutter pub get
flutter pub upgrade
```

### Emulateur ne démarre pas
```bash
flutter emulators --launch emulator_id
```

---

## 📞 Communication

- Utilisez GitHub Issues pour les problèmes
- Utilisez GitHub Discussions pour les questions
- Mettez à jour le `README.md` de votre module régulièrement
- Coordonnez avec les autres modules pour les intégrations

---

*Bon courage et bienvenue dans Greenova! 🌱*
