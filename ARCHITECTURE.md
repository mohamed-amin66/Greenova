# 🏗️ Architecture Greenova - Guide Complet

## 📋 Vue d'ensemble

Greenova est organisée en **6 modules indépendants** correspondant aux 6 membres de l'équipe. Chaque module est responsable de sa fonctionnalité complète (UI, logique métier, données, services matériels).

### Les 6 Modules

| # | Membre | Module | Matériel | Dossier |
|---|--------|--------|----------|---------|
| 1 | Membre 1 | Santé et croissance des plantes | Caméra + IA | `lib/modules/plant_health/` |
| 2 | Membre 2 | Parcelles et caractéristiques | GPS + Capteurs | `lib/modules/plot_management/` |
| 3 | Membre 3 | Profil et identification | Biométrie | `lib/modules/farmer_profile/` |
| 4 | Membre 4 | Récoltes et rentabilité | Caméra | `lib/modules/harvest_profitability/` |
| 5 | Membre 5 | Stock agricole | Caméra + QR | `lib/modules/stock_management/` |
| 6 | Membre 6 | Irrigation et planning | GPS + Notifications | `lib/modules/irrigation_planning/` |

---

## 🗂️ Structure des Dossiers

```
Greenova/
├── lib/
│   ├── main.dart                          # Point d'entrée
│   │
│   ├── core/
│   │   ├── constants/                     # Constantes globales
│   │   ├── utils/                         # Utilitaires partagés
│   │   ├── services/                      # Services globaux (DB, Notifications, etc.)
│   │   └── theme/
│   │       └── app_theme.dart             # Thème global
│   │
│   ├── shared/
│   │   ├── models/
│   │   │   ├── crop_model.dart            # Culture (partagée)
│   │   │   ├── plot_reference_model.dart  # Référence parcelle (partagée)
│   │   │   └── farmer_reference_model.dart # Référence agriculteur (partagée)
│   │   ├── widgets/                       # Widgets réutilisables
│   │   └── repositories/                  # Repositories génériques
│   │
│   └── modules/
│       ├── plant_health/                  # Module 1
│       │   ├── models/
│       │   ├── services/
│       │   ├── repositories/
│       │   ├── providers/
│       │   ├── screens/
│       │   ├── widgets/
│       │   └── README.md
│       │
│       ├── plot_management/               # Module 2
│       │   └── [même structure]
│       │
│       ├── farmer_profile/                # Module 3
│       │   └── [même structure]
│       │
│       ├── harvest_profitability/         # Module 4
│       │   └── [même structure]
│       │
│       ├── stock_management/              # Module 5
│       │   └── [même structure]
│       │
│       └── irrigation_planning/           # Module 6
│           └── [même structure]
│
├── android/                               # Configuration Android native
├── ios/                                   # Configuration iOS native
├── pubspec.yaml                           # Dépendances
├── analysis_options.yaml                  # Linting rules
├── ARCHITECTURE.md                        # Ce fichier
└── README.md                              # Description du projet
```

---

## 🏛️ Architecture en Couches

Chaque module suit une architecture en 3 couches :

### 1️⃣ **Présentation (UI Layer)**
- **Location:** `screens/` et `widgets/`
- **Responsable:** Affichage des données, interactions utilisateur
- **Technologies:** Flutter Widgets, Provider (état)
- **Exemple:** `PlantListScreen`, `PlantCard`

### 2️⃣ **Logique Métier (Business Logic Layer)**
- **Location:** `providers/` et `services/`
- **Responsable:** Calculs, règles métier, gestion d'état
- **Technologies:** Provider, GetIt (Service Locator)
- **Exemple:** `PlantProvider`, `PlantHealthRepository`

### 3️⃣ **Données & Services (Data Layer)**
- **Location:** `repositories/`, `models/`, `services/`
- **Responsable:** Accès aux données, services matériels, intégrations externes
- **Technologies:** Drift (DB), Services natifs (Camera, GPS, etc.)
- **Exemple:** `PlantRepository`, `CameraService`, `GPSService`

```
┌─────────────────────────────────────┐
│      UI LAYER (Présentation)        │
│  screens/ + widgets/ + providers/   │
└────────────┬────────────────────────┘
             │
┌────────────▼────────────────────────┐
│   BUSINESS LOGIC LAYER (Métier)     │
│  providers/ + services/             │
└────────────┬────────────────────────┘
             │
┌────────────▼────────────────────────┐
│      DATA LAYER (Données)           │
│  repositories/ + models/ + services/│
│         Database (SQLite/Drift)     │
└─────────────────────────────────────┘
```

---

## 🔄 Flux de Données

### Exemple: Afficher une liste de plantes

```
User Interface (PlantListScreen)
           ↓
Provider (PlantProvider.getPlants())
           ↓
Repository (PlantRepository.getAllPlants())
           ↓
Database (Drift) / Services
           ↓
Data returned ← PlantRepository ← PlantProvider ← UI Update
```

---

## 🤝 Partage de Données Entre Modules

### Modèles Partagés
Situés dans `lib/shared/models/`:
- `Crop` - Culture
- `PlotReference` - Référence à une parcelle
- `FarmerReference` - Référence à l'agriculteur

### Exemple d'Intégration
```dart
// Module 1 (Plant Health) utilise une Crop
final crop = Crop(
  id: 'crop-001',
  name: 'Tomate',
  scientificName: 'Solanum lycopersicum',
  // ...
);

// Module 2 (Plot Management) utilise aussi Crop
final plot = Plot(
  id: 'plot-001',
  cropId: crop.id,  // Référence partagée
  // ...
);

// Module 4 (Harvest) peut également utiliser la même Crop
final harvest = Harvest(
  cropId: crop.id,  // Même ID partagé
  // ...
);
```

---

## 🗄️ Base de Données (Drift/SQLite)

### Structure Générale

**Drift** est utilisé pour gérer SQLite de manière type-safe. Les tables seront définies dans une classe `AppDatabase`.

### Tables par Module

| Module | Tables Principales |
|--------|-------------------|
| **Plant Health** | plants, observations, diseases |
| **Plot Management** | plots, gps_points, terrain_data |
| **Farmer Profile** | farmers, farms, auth_config |
| **Harvest** | harvests, revenues, expenses |
| **Stock** | products, stock_movements, stock_levels |
| **Irrigation** | irrigation_schedules, irrigation_records |

### Clés Étrangères Partagées

```sql
-- Exemple de partage entre modules
CREATE TABLE plants (
  id TEXT PRIMARY KEY,
  crop_id TEXT,  -- Référence partagée
  plot_id TEXT,  -- Référence à une parcelle
  FOREIGN KEY (crop_id) REFERENCES crops(id),
  FOREIGN KEY (plot_id) REFERENCES plots(id)
);
```

---

## 🔌 Services et Dépendances

### Service Locator (GetIt)

Tous les services sont enregistrés dans GetIt pour une injection de dépendances facile :

```dart
// Dans setupServiceLocator()
// Services globaux
final getIt = GetIt.instance;

getIt.registerSingleton<AppDatabase>(AppDatabase());
getIt.registerSingleton<NotificationService>(NotificationService());

// Services Module 1
getIt.registerSingleton<CameraService>(CameraService());
getIt.registerSingleton<PlantRepository>(PlantRepository(getIt()));
getIt.registerSingleton<PlantProvider>(PlantProvider(getIt()));

// Services Module 2
getIt.registerSingleton<GPSService>(GPSService());
getIt.registerSingleton<PlotRepository>(PlotRepository(getIt()));
// ... etc
```

---

## 🚀 Flux de Développement

### Pour chaque membre :

1. **Créer les modèles** dans `models/`
2. **Implémenter les services** dans `services/`
   - Services métier (logique)
   - Services matériels (caméra, GPS, etc.)
3. **Créer le repository** pour accès aux données
4. **Implémenter le provider** pour gestion d'état
5. **Créer les screens** (UI)
6. **Créer les widgets** réutilisables
7. **Écrire les tests unitaires**
8. **Documenter** le module

---

## 📝 Conventions de Nommage

### Fichiers
- `snake_case` pour tous les fichiers
- Exemple: `plant_health_module.dart`, `camera_service.dart`

### Classes
- `PascalCase` pour les classes
- Exemple: `PlantProvider`, `CameraService`

### Variables & Fonctions
- `camelCase` pour les variables et fonctions
- Exemple: `plantRepository`, `getCameraPermission()`

### Dossiers
- `snake_case` minuscules
- Exemple: `lib/modules/plant_health/`

---

## 🔐 Sécurité & Performance

### Best Practices

1. **Authentification**
   - Module 3 gère toute l'authentification
   - Vérifier les permissions avant chaque utilisation de matériel
   - Utiliser `flutter_secure_storage` pour les données sensibles

2. **Performances**
   - Utiliser `const` pour les widgets immuables
   - Implémenter la pagination pour les listes longues
   - Mettre en cache les données fréquemment utilisées
   - Utiliser `Drift` pour les requêtes optimisées

3. **Offline-First**
   - Toutes les données principales doivent être dans SQLite
   - Les API externes sont optionnelles
   - Gérer les erreurs réseau gracieusement

---

## 🧪 Tests

Chaque module doit inclure :
- Tests unitaires pour les services et providers
- Tests de widget pour les écrans principaux
- Tests d'intégration pour les flux critiques

```
Greenova/
└── test/
    ├── modules/
    │   ├── plant_health/
    │   │   ├── plant_provider_test.dart
    │   │   ├── plant_repository_test.dart
    │   │   └── camera_service_test.dart
    │   ├── plot_management/
    │   │   └── ...
    │   └── ...
    └── shared/
        └── ...
```

---

## 📚 Documentation

Chaque module doit avoir un `README.md` incluant :
- Description du module
- Responsabilités
- Structure interne
- Modèles de données
- Services principaux
- Intégrations avec autres modules

---

## 🔄 Intégration Continue

- **Linting:** `flutter analyze`
- **Tests:** `flutter test`
- **Build:** `flutter build apk`
- **Formatting:** `dart format lib/`

---

## 📞 Communication Entre Modules

### Via Shared Services (AppDatabase, NotificationService)

```dart
// Module 1 déclenche une notification
final notificationService = getIt<NotificationService>();
await notificationService.showNotification(
  title: 'Plante malade détectée',
  body: 'La tomate a besoin d\'un traitement',
);

// Module 6 lit les notifications de rappel d'irrigation
final notifications = await notificationService.getScheduledNotifications();
```

### Via IDs Partagés

```dart
// Module 4 enregistre une récolte pour une parcelle
final harvest = Harvest(
  cropId: 'crop-123',  // ID partagé
  plotId: 'plot-456',  // ID partagé
);

// Module 2 peut afficher les récoltes associées à sa parcelle
final harvests = await harvestRepository.getByPlotId('plot-456');
```

---

## ✅ Checklist de Configuration Initiale

- [ ] Cloner le repository
- [ ] Installer les dépendances: `flutter pub get`
- [ ] Générer le code Drift: `dart run build_runner build`
- [ ] Configurer Android/iOS
- [ ] Vérifier l'environnement avec `flutter doctor`
- [ ] Lancer l'application: `flutter run`

---

## 🆘 Support & Questions

Consultez les `README.md` spécifiques de chaque module pour des détails techniques.

**Contact:** Référez-vous au cahier des charges complet pour plus d'informations.

---

*Dernière mise à jour: 2026-11-28*
*Version: 1.1*
