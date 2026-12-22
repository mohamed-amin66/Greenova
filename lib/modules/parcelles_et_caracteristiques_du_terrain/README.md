# Module 2 — Parcelles et caractéristiques du terrain

**Membre responsable :** Membre 2  
**Fonctionnalités principales :** Gestion des parcelles, GPS, calcul de superficie et capteurs de mouvement.

## 1. Objectifs du module

Ce module permet à l'utilisateur de gérer ses parcelles agricoles et de consulter leurs caractéristiques géographiques et topographiques.

Fonctionnalités :
- Ajouter, modifier, consulter et supprimer une parcelle.
- Enregistrer le nom, la culture associée et la superficie.
- Récupérer la position GPS.
- Enregistrer plusieurs points GPS pour définir les limites d'une parcelle.
- Calculer une superficie approximative à partir des points GPS.
- Mesurer l'inclinaison du terrain avec l'accéléromètre.
- Utiliser le gyroscope pour filtrer les mouvements du téléphone.
- Enregistrer les mesures de terrain.
- Consulter les données enregistrées hors connexion.

## 2. Architecture du module

```text
parcelles_et_caracteristiques_du_terrain/
├── models/
│   └── plot_models.dart
├── providers/
│   └── plot_provider.dart
├── repositories/
│   └── plot_repository.dart
├── screens/
│   └── plot_screens.dart
├── services/
│   ├── plot_calculation_service.dart
│   └── terrain_sensor_service.dart
└── README.md
```

### Fichiers partagés avec d'autres modules

- `lib/core/database/app_database.dart` : base de données locale avec Drift.
- `lib/modules/irrigation_et_planning_agricole/services/location_service.dart` : récupération de la position GPS.

## 3. Modèles de données

### Plot
Représente une parcelle agricole.

Attributs principaux :
- `id` : identifiant unique.
- `name` : nom de la parcelle.
- `cropId` : identifiant de la culture associée.
- `areaInHectares` : superficie en hectares.
- `latitude` et `longitude` : coordonnées principales.
- `points` : liste des points GPS.
- `terrain` : données de pente.
- `createdAt` et `updatedAt` : dates de création et de modification.

### GPSPoint
Représente un point GPS associé à une parcelle.

- `id`
- `plotId`
- `latitude`
- `longitude`
- `altitude`
- `accuracy`
- `timestamp`

### TerrainData
Représente les informations de mesure du terrain.

- `id`
- `plotId`
- `slope` : inclinaison en degrés.
- `direction` : direction relative aux axes du téléphone.
- `measurements` : liste des mesures enregistrées.
- `timestamp`

## 4. Services

### PlotCalculationService
- Calcule une superficie approximative à partir d'au moins trois points GPS.
- Utilise une projection locale et la formule du polygone (Shoelace).
- Retourne la superficie en hectares.

### TerrainSensorService
- Récupère les données de l'accéléromètre.
- Utilise le gyroscope pour filtrer les mouvements pendant la mesure.
- Calcule une inclinaison indicative en degrés.
- Estime la direction de la pente relativement à l'orientation du téléphone.

**Limitation :** ces mesures sont indicatives et ne remplacent pas un relevé topographique professionnel. La précision sur un appareil physique reste à valider.

### LocationService
Service partagé permettant de récupérer la position GPS et de gérer les permissions de localisation.

## 5. Stockage des données

Le module utilise Drift avec SQLite pour le stockage local.

Tables utilisées :
- `Plots` : informations des parcelles.
- `PlotPoints` : points GPS associés aux parcelles.
- `TerrainMeasurements` : mesures de pente.

Les données sont conservées localement, ce qui permet leur consultation hors connexion.

Les relations entre les parcelles et leurs données associées sont gérées par le repository.

## 6. État d'avancement

- [x] Modèles Dart créés.
- [x] Service de calcul géométrique implémenté.
- [x] Service de mesure par capteurs implémenté.
- [x] Repository connecté à SQLite avec Drift.
- [x] Provider créé.
- [x] Gestion CRUD des parcelles.
- [x] Enregistrement des points GPS.
- [x] Calcul approximatif de superficie.
- [x] Enregistrement des mesures de terrain.
- [x] Persistance des données après red