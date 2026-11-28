# 📍 Module 2: Plot Management (Parcelles et caractéristiques du terrain)

**Membre responsable:** Membre 2  
**Fonctionnalité matérielle principale:** GPS + Capteurs de mouvement (Accéléromètre/Gyroscope)

## Responsabilités

- Ajouter, modifier, consulter et supprimer une parcelle
- Enregistrer nom, localisation, superficie et culture associée
- Récupérer les coordonnées GPS
- Enregistrer plusieurs points pour les limites de la parcelle
- Calculer la superficie approximative
- Mesurer l'inclinaison avec les capteurs de mouvement
- Enregistrer les mesures de pente

## Structure du module

```
plot_management/
├── models/
│   ├── plot_model.dart
│   ├── gps_point_model.dart
│   ├── terrain_data_model.dart
│   └── location_model.dart
├── services/
│   ├── gps_service.dart
│   ├── sensor_service.dart
│   ├── plot_calculation_service.dart
│   └── plot_repository.dart
├── repositories/
│   └── plot_repository.dart
├── providers/
│   ├── plot_provider.dart
│   └── gps_provider.dart
├── screens/
│   ├── plot_list_screen.dart
│   ├── plot_detail_screen.dart
│   ├── map_screen.dart
│   ├── gps_tracking_screen.dart
│   └── terrain_analysis_screen.dart
├── widgets/
│   ├── plot_card.dart
│   ├── map_widget.dart
│   ├── gps_status_indicator.dart
│   └── slope_measurement_widget.dart
└── plot_management_module.dart
```

## Modèles de données

### Plot
- `id`: UUID
- `name`: Nom de la parcelle
- `cropId`: Culture associée
- `area`: Superficie (m² ou hectares)
- `points`: Liste des points GPS
- `terrain`: Données de terrain (pente, etc.)
- `createdAt`: Date de création

### GPSPoint
- `id`: UUID
- `latitude`: Latitude
- `longitude`: Longitude
- `altitude`: Altitude
- `accuracy`: Précision (en mètres)
- `timestamp`: Moment de la mesure

### TerrainData
- `id`: UUID
- `plotId`: Référence à la parcelle
- `slope`: Inclinaison (en degrés)
- `direction`: Direction de la pente
- `measurements`: Liste des mesures

## Services principaux

### GPSService
- Récupérer localisation actuelle
- Enregistrer un point GPS
- Calculer la distance entre points
- Gérer les autorisations

### SensorService
- Lire l'accéléromètre
- Lire le gyroscope
- Calculer l'inclinaison
- Filtrer les bruits

### PlotCalculationService
- Calculer la superficie d'un polygone
- Estimer la superficie approximative
- Valider les coordonnées

## Intégrations

- **Database (Drift)**: Stockage des parcelles et points GPS
- **Maps**: Affichage cartographique
- **Shared Models**: Crop (depuis Plant Health ou autres modules)
