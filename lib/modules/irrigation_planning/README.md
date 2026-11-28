# 💧 Module 6: Irrigation & Planning (Irrigation et planning agricole)

**Membre responsable:** Membre 6  
**Fonctionnalité matérielle principale:** GPS + Notifications locales

## Responsabilités

- Créer un planning d'irrigation pour chaque parcelle
- Définir dates, heures et fréquence des opérations
- Programmer des rappels locaux sur le smartphone
- Enregistrer les opérations d'irrigation réellement effectuées
- Saisir la durée d'irrigation et la quantité d'eau estimée
- Ajouter des observations sur les conditions du terrain
- Consulter l'historique d'irrigation par parcelle et culture
- Recevoir des notifications locales

## Structure du module

```
irrigation_planning/
├── models/
│   ├── irrigation_schedule_model.dart
│   ├── irrigation_record_model.dart
│   ├── irrigation_plan_model.dart
│   ├── watering_frequency_model.dart
│   └── water_estimate_model.dart
├── services/
│   ├── irrigation_scheduler_service.dart
│   ├── notification_service.dart
│   ├── gps_location_service.dart
│   ├── water_calculator.dart
│   └── irrigation_repository.dart
├── repositories/
│   └── irrigation_repository.dart
├── providers/
│   ├── irrigation_provider.dart
│   ├── schedule_provider.dart
│   └── notification_provider.dart
├── screens/
│   ├── irrigation_dashboard_screen.dart
│   ├── schedule_list_screen.dart
│   ├── schedule_form_screen.dart
│   ├── irrigation_record_screen.dart
│   ├── history_screen.dart
│   ├── plan_visualization_screen.dart
│   └── location_verification_screen.dart
├── widgets/
│   ├── schedule_card.dart
│   ├── irrigation_record_card.dart
│   ├── frequency_selector.dart
│   ├── time_picker_widget.dart
│   ├── water_estimate_card.dart
│   └── notification_badge.dart
└── irrigation_planning_module.dart
```

## Modèles de données

### IrrigationSchedule
- `id`: UUID
- `plotId`: Parcelle
- `cropId`: Culture
- `name`: Nom du planning
- `frequency`: Fréquence (daily, weekly, custom)
- `startTime`: Heure de début
- `estimatedDuration`: Durée estimée (minutes)
- `estimatedWaterQuantity`: Quantité d'eau estimée (litres)
- `isActive`: Planning actif
- `createdAt`: Date de création

### IrrigationRecord
- `id`: UUID
- `scheduleId`: Planning associé
- `plotId`: Parcelle
- `cropId`: Culture
- `date`: Date de l'irrigation
- `startTime`: Heure de début
- `endTime`: Heure de fin
- `actualDuration`: Durée réelle (minutes)
- `estimatedWaterUsed`: Eau utilisée estimée (litres)
- `gpsLocation`: Localisation GPS
- `soilCondition`: Condition du sol (dry, moist, wet)
- `weatherCondition`: Condition météo
- `notes`: Observations
- `photoPath`: Photo (optionnel)
- `completed`: Marquée comme complète

### IrrigationPlan
- `id`: UUID
- `plotId`: Parcelle
- `cropId`: Culture
- `season`: Saison
- `totalSchedules`: Nombre de plannings
- `totalWaterBudget`: Budget eau total estimé
- `createdAt`: Date de création

### WateringFrequency
- `type`: Type (daily, weekly, bi-weekly, monthly, custom)
- `daysInterval`: Intervalle en jours
- `times`: Nombre de fois par intervalle
- `customDays`: Jours personnalisés (si custom)

## Services principaux

### IrrigationSchedulerService
- CRUD pour plannings
- Gérer les récurrences
- Calculer les prochaines irrigations
- Activer/désactiver les plannings

### NotificationService
- Programmer les rappels
- Envoyer notifications locales
- Annuler les notifications
- Gérer les permissions

### GPSLocationService
- Enregistrer localisation GPS
- Vérifier que l'utilisateur est à la bonne parcelle
- Calculer distance à la parcelle

### WaterCalculator
- Estimer quantité d'eau nécessaire
- Calculer consommation réelle
- Projeter consommation saisonnière
- Comparaison avec budget

### IrrigationRepository
- Accès aux données irrigation
- Requêtes par parcelle, culture, saison
- Historique et statistiques

## Intégrations

- **Database (Drift)**: Stockage plannings et enregistrements
- **Notifications**: Rappels locaux d'irrigation
- **GPS**: Vérification localisation
- **Background Tasks**: Gestion des rappels en arrière-plan
- **Shared Models**: Plot, Crop

## Spécifications des notifications

- Notification avant irrigation (15 min d'alerte)
- Notification à l'heure prévue
- Notification de rappel (si non complétée après 2h)
- Support du silence et des paramètres système
