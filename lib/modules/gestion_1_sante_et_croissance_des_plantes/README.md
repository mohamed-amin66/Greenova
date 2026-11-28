# 🌱 Module 1: Santé et croissance des plantes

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
sante_et_croissance_des_plantes/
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
└── README.md
```

## Modèles de données

### Plant
- `id`: UUID unique
- `cropId`: Référence à la culture
- `plotId`: Référence à la parcelle
- `plantedDate`: Date de plantation
- `healthStatus`: État de santé
- `notes`: Notes générales
- `createdAt`: Date de création
- `updatedAt`: Dernière mise à jour

### Disease
- `id`: UUID unique
- `name`: Nom de la maladie
- `severity`: Niveau de sévérité (low/medium/high)
- `confidence`: Confiance de l'IA (0-100%)
- `treatment`: Traitement recommandé

### Observation
- `id`: UUID unique
- `plantId`: Référence à la plante
- `date`: Date de l'observation
- `photoPath`: Chemin de la photo
- `symptoms`: Symptômes observés
- `treatment`: Traitement appliqué
- `diseases`: Liste des maladies détectées
- `notes`: Notes additionnelles

## Services à implémenter

1. **CameraService** - Capture et gestion des photos
2. **AIService** - Analyse IA locale des images
3. **PlantRepository** - Accès aux données plantes
4. **PlantProvider** - Gestion d'état avec Provider

## Intégrations

- **Database (Drift)**: Stockage des plantes et observations
- **Storage**: Sauvegarde des photos localement
- **Shared Models**: Crop, Plot (depuis d'autres modules)

## Checklist d'implémentation

- [ ] Modèles Dart créés et testés
- [ ] Service caméra implémenté
- [ ] Service IA intégré
- [ ] Repository fonctionnel
- [ ] Provider créé et testé
- [ ] Écran liste implémenté
- [ ] Écran détail implémenté
- [ ] Écran caméra implémenté
- [ ] Tests unitaires écrits
- [ ] Documentation complétée
