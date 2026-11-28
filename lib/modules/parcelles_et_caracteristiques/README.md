# 📍 Module 2: Parcelles et caractéristiques du terrain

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
parcelles_et_caracteristiques/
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
└── README.md
```

## Modèles de données

### Plot
- `id`: UUID unique
- `name`: Nom de la parcelle
- `cropId`: Culture associée
- `area`: Superficie (m² ou hectares)
- `points`: Liste des points GPS
- `terrain`: Données de terrain (pente, etc.)
- `createdAt`: Date de création
- `updatedAt`: Dernière mise à jour

### GPSPoint
- `id`: UUID unique
- `plotId`: Référence à la parcelle
- `latitude`: Latitude
- `longitude`: Longitude
- `altitude`: Altitude
- `accuracy`: Précision (en mètres)
- `timestamp`: Moment de la mesure

### TerrainData
- `id`: UUID unique
- `plotId`: Référence à la parcelle
- `slope`: Inclinaison (en degrés)
- `direction`: Direction de la pente
- `measurements`: Liste des mesures

## Services à implémenter

1. **GPSService** - Récupération et gestion de la localisation
2. **SensorService** - Lecture des capteurs de mouvement
3. **PlotCalculationService** - Calculs géométriques
4. **PlotRepository** - Accès aux données parcelles

## Intégrations

- **Database (Drift)**: Stockage des parcelles et points GPS
- **Maps**: Affichage cartographique
- **Shared Models**: Crop (depuis d'autres modules)

## Checklist d'implémentation

- [ ] Modèles Dart créés et testés
- [ ] Service GPS implémenté
- [ ] Service capteurs implémenté
- [ ] Service calculs géométriques
- [ ] Repository fonctionnel
- [ ] Provider créé et testé
- [ ] Écran liste implémenté
- [ ] Écran détail implémenté
- [ ] Écran carte implémenté
- [ ] Tests unitaires écrits
- [ ] Documentation complétée
