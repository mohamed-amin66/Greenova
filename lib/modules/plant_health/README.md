# 🌱 Module 1: Plant Health & Growth (Santé et croissance des plantes)

**Membre responsable:** Membre 1  
**Fonctionnalité matérielle principale:** Caméra + IA locale

## Responsabilités

- Enregistrer les cultures et les associer aux parcelles
- Prendre des photos des plantes avec la caméra
- Analyser les images avec IA locale (TensorFlow Lite)
- Identifier les maladies de manière indicative
- Enregistrer les symptômes, traitements et remarques
- Consulter l'historique des observations

## Structure du module

```
plant_health/
├── models/
│   ├── plant_model.dart
│   ├── disease_model.dart
│   ├── observation_model.dart
│   └── crop_model.dart
├── services/
│   ├── camera_service.dart
│   ├── ai_service.dart
│   └── plant_health_repository.dart
├── repositories/
│   └── plant_repository.dart
├── providers/
│   ├── plant_provider.dart
│   └── camera_provider.dart
├── screens/
│   ├── plant_list_screen.dart
│   ├── plant_detail_screen.dart
│   ├── camera_screen.dart
│   └── disease_analysis_screen.dart
├── widgets/
│   ├── plant_card.dart
│   ├── disease_badge.dart
│   └── observation_history.dart
└── plant_health_module.dart
```

## Modèles de données

### Plant
- `id`: UUID
- `cropId`: Référence à la culture
- `plotId`: Référence à la parcelle
- `plantedDate`: Date de plantation
- `healthStatus`: État de santé
- `notes`: Notes générales

### Disease
- `id`: UUID
- `name`: Nom de la maladie
- `severity`: Niveau de sévérité (low/medium/high)
- `confidence`: Confiance de l'IA (0-100%)
- `treatment`: Traitement recommandé

### Observation
- `id`: UUID
- `plantId`: Référence à la plante
- `date`: Date de l'observation
- `photoPath`: Chemin de la photo
- `symptoms`: Symptômes observés
- `treatment`: Traitement appliqué
- `diseases`: Liste des maladies détectées

## Services principaux

### CameraService
- Capturer les photos
- Redimensionner les images
- Sauvegarder les photos localement

### AIService
- Charger le modèle TensorFlow Lite
- Analyser les images
- Retourner les maladies détectées

### PlantHealthRepository
- CRUD pour les plantes
- CRUD pour les observations
- Requêtes par parcelle/culture

## Intégrations

- **Database (Drift)**: Stockage des plantes et observations
- **Storage**: Sauvegarde des photos
- **Shared Models**: Crop, Plot (depuis d'autres modules)
