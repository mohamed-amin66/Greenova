# Module 6 — Irrigation et planning agricole

Organiser les arrosages de chaque parcelle, être prévenu à l'heure, même sans
Internet, et garder l'historique de ce qui a vraiment été fait.

## Fonctionnalités (cahier des charges)

| Exigence | Où |
|---|---|
| Créer un planning d'irrigation pour chaque parcelle | `screens/schedule_form_screen.dart` |
| Définir les dates, les heures et la fréquence | Chaque jour / tous les N jours / jours fixes, début, fin, heure |
| Programmer des rappels locaux | `services/reminder_service.dart` (`flutter_local_notifications`) |
| Enregistrer les opérations réellement effectuées | `screens/record_form_screen.dart` (bouton « Fait ? » du planning ou « Noter un arrosage ») |
| Saisir la durée et la quantité d'eau estimée | Durée + eau, estimée automatiquement d'après le débit du programme |
| Ajouter des observations sur le terrain | État du sol, météo, notes libres |
| Historique par parcelle et par culture | Onglet « Historique » (filtres, totaux, eau par parcelle) |
| Notifications sans connexion Internet | Rappels programmés sur le téléphone (AlarmManager) |
| **GPS** | Position de la parcelle + position de la saisie, distance entre les deux |

## Architecture

```
irrigation_et_planning_agricole/
├── models/irrigation_models.dart        # IrrigationSchedule, IrrigationRecord, PlannedIrrigation (+ toMap/fromMap)
├── services/
│   ├── recurrence.dart                  # Moteur de récurrence (fonctions pures)
│   ├── reminder_service.dart            # planReminders() + rappels locaux
│   └── location_service.dart            # GPS (geolocator) + distance haversine
├── repositories/irrigation_repository.dart   # 2 fichiers JSON hors ligne
├── providers/irrigation_provider.dart        # Agenda, statuts, historique, statistiques
├── screens/
│   ├── irrigation_home_screen.dart      # Onglets Planning / Programmes / Historique
│   ├── schedule_form_screen.dart
│   └── record_form_screen.dart
└── widgets/irrigation_widgets.dart      # Dates en français, cartes, chips
```

Le stockage utilise `lib/core/storage/local_json_store.dart`, réutilisable par
les autres modules : un fichier JSON par document dans le dossier privé de
l'application (écriture atomique). Sur le web (aperçu), les données restent en mémoire.

## Points techniques

- **Récurrence** : `occursOn`, `occurrencesBetween`, `nextOccurrence`. Les écarts
  entre dates sont calculés en jours calendaires (UTC) pour ne pas être faussés
  par le passage à l'heure d'été.
- **Rappels** : Android ne sait pas répéter « tous les 3 jours ». Chaque occurrence
  est donc programmée une par une sur une **fenêtre glissante de 30 jours**
  (60 rappels maximum, identifiants 6000–6999), recalculée à l'ouverture de
  l'app, au retour au premier plan et à chaque modification.
  Les rappels sont reprogrammés après un redémarrage du téléphone (`ScheduledNotificationBootReceiver`).
- **Statuts de l'agenda** : *Fait* (arrosage noté ce jour-là), *Maintenant*
  (jusqu'à 2 h après la fin prévue), *Oublié* (au-delà, affiché 3 jours), *Prévu*.
- **Permissions Android** (`AndroidManifest.xml`) : `POST_NOTIFICATIONS` (demandée à la
  création du premier programme), `SCHEDULE_EXACT_ALARM` (sinon le rappel peut
  être décalé de quelques minutes), `RECEIVE_BOOT_COMPLETED`, `ACCESS_FINE_LOCATION`.
- Les services sont derrière des interfaces (`IrrigationReminders`, `LocationService`)
  pour être remplacés par des faux dans les tests.

## Limites

- Sans capteur externe, le téléphone ne mesure ni l'humidité du sol ni l'eau
  réellement distribuée : ce sont des **estimations saisies à la main**.
- Si l'application n'est pas ouverte pendant plus de 30 jours, les rappels
  s'arrêtent jusqu'à la prochaine ouverture.
- Les parcelles sont saisies par leur nom en attendant le module 2 (`plotId` est
  prévu dans les modèles pour le branchement).
- Les rappels ne fonctionnent pas dans l'aperçu web.

## Tests

```bash
flutter test test/modules/irrigation_et_planning_agricole/
```

- `recurrence_test.dart` : fréquences, dates de fin, changement d'heure, planification des rappels
- `irrigation_provider_test.dart` : statuts, historique, statistiques, persistance, fichier corrompu, distance GPS
- `irrigation_flow_test.dart` : parcours complet à l'écran (programme → arrosage noté → historique → pause)
