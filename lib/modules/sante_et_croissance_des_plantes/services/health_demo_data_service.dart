import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart' as db;

class DemoDataLoadResult {
  final int cropsCreated;
  final int plotsCreated;
  final int plantsCreated;
  final int observationsCreated;

  const DemoDataLoadResult({
    required this.cropsCreated,
    required this.plotsCreated,
    required this.plantsCreated,
    required this.observationsCreated,
  });

  String get summary =>
      '$cropsCreated culture(s), $plotsCreated parcelle(s), $plantsCreated plante(s), $observationsCreated observation(s) ajoutée(s)';
}

class DemoDataDeleteResult {
  final bool success;
  final int cropsDeleted;
  final int plotsDeleted;
  final int plantsDeleted;
  final int observationsDeleted;
  final String? errorMessage;

  const DemoDataDeleteResult({
    required this.success,
    required this.cropsDeleted,
    required this.plotsDeleted,
    required this.plantsDeleted,
    required this.observationsDeleted,
    this.errorMessage,
  });

  String get summary => success
      ? '$cropsDeleted culture(s), $plotsDeleted parcelle(s), $plantsDeleted plante(s), $observationsDeleted observation(s) supprimée(s)'
      : (errorMessage ?? 'Erreur lors de la suppression');
}

class DemoCropDef {
  final String id;
  final String name;
  final String scientificName;
  final String description;
  final String season;
  final int plantingDaysToMaturity;
  final String category;

  const DemoCropDef({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.description,
    required this.season,
    required this.plantingDaysToMaturity,
    required this.category,
  });
}

const List<DemoCropDef> demoCropDefs = [
  DemoCropDef(
    id: 'demo_crop_tomate',
    name: 'Tomate',
    scientificName: 'Solanum lycopersicum',
    description: 'Culture maraîchère de fruits rouges (Donnée de démonstration)',
    season: 'Printemps/Été',
    plantingDaysToMaturity: 80,
    category: 'Légume fruit',
  ),
  DemoCropDef(
    id: 'demo_crop_pomme_de_terre',
    name: 'Pomme de terre',
    scientificName: 'Solanum tuberosum',
    description: 'Tubercules de consommation (Donnée de démonstration)',
    season: 'Printemps',
    plantingDaysToMaturity: 100,
    category: 'Tubercule',
  ),
  DemoCropDef(
    id: 'demo_crop_poivron',
    name: 'Poivron',
    scientificName: 'Capsicum annuum',
    description: 'Poivron doux de jardin (Donnée de démonstration)',
    season: 'Été',
    plantingDaysToMaturity: 90,
    category: 'Légume fruit',
  ),
  DemoCropDef(
    id: 'demo_crop_vigne',
    name: 'Vigne',
    scientificName: 'Vitis vinifera',
    description: 'Culture pérenne pour raisin (Donnée de démonstration)',
    season: 'Automne',
    plantingDaysToMaturity: 150,
    category: 'Arboriculture',
  ),
  DemoCropDef(
    id: 'demo_crop_olivier',
    name: 'Olivier',
    scientificName: 'Olea europaea',
    description: 'Arbre méditerranéen pour olives et huile (Donnée de démonstration)',
    season: 'Toute l\'année',
    plantingDaysToMaturity: 365,
    category: 'Arboriculture',
  ),
  DemoCropDef(
    id: 'demo_crop_agrumes',
    name: 'Agrumes',
    scientificName: 'Citrus',
    description: 'Agrumes variés (Orange, Citron) (Donnée de démonstration)',
    season: 'Hiver',
    plantingDaysToMaturity: 300,
    category: 'Arboriculture',
  ),
  DemoCropDef(
    id: 'demo_crop_pecher',
    name: 'Pêcher',
    scientificName: 'Prunus persica',
    description: 'Arbre fruitier à noyaux (Donnée de démonstration)',
    season: 'Été',
    plantingDaysToMaturity: 120,
    category: 'Arboriculture',
  ),
];

class DemoPlotDef {
  final String id;
  final String name;
  final double latitude;
  final double longitude;
  final double areaInHectares;
  final String cropId;

  const DemoPlotDef({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.areaInHectares,
    required this.cropId,
  });
}

const List<DemoPlotDef> demoPlotDefs = [
  DemoPlotDef(
    id: 'demo_plot_nord',
    name: 'Parcelle Nord',
    latitude: 43.6047,
    longitude: 1.4442,
    areaInHectares: 2.5,
    cropId: 'demo_crop_tomate',
  ),
  DemoPlotDef(
    id: 'demo_plot_sud',
    name: 'Parcelle Sud',
    latitude: 43.5950,
    longitude: 1.4400,
    areaInHectares: 3.8,
    cropId: 'demo_crop_olivier',
  ),
  DemoPlotDef(
    id: 'demo_plot_est',
    name: 'Parcelle Est',
    latitude: 43.6000,
    longitude: 1.4550,
    areaInHectares: 1.7,
    cropId: 'demo_crop_pomme_de_terre',
  ),
  DemoPlotDef(
    id: 'demo_plot_ouest',
    name: 'Parcelle Ouest',
    latitude: 43.6080,
    longitude: 1.4300,
    areaInHectares: 4.2,
    cropId: 'demo_crop_vigne',
  ),
];

class DemoPlantDef {
  final String id;
  final String cropId;
  final String plotId;
  final int daysAgoPlanted;
  final String healthStatus;
  final String notes;

  const DemoPlantDef({
    required this.id,
    required this.cropId,
    required this.plotId,
    required this.daysAgoPlanted,
    required this.healthStatus,
    required this.notes,
  });
}

const List<DemoPlantDef> demoPlantDefs = [
  DemoPlantDef(
    id: 'demo_plant_1',
    cropId: 'demo_crop_tomate',
    plotId: 'demo_plot_nord',
    daysAgoPlanted: 45,
    healthStatus: 'healthy',
    notes: '[DEMO] Plant de tomate cerise vigoureux',
  ),
  DemoPlantDef(
    id: 'demo_plant_2',
    cropId: 'demo_crop_tomate',
    plotId: 'demo_plot_sud',
    daysAgoPlanted: 40,
    healthStatus: 'sick',
    notes: '[DEMO] Présente des signes de mildiou',
  ),
  DemoPlantDef(
    id: 'demo_plant_3',
    cropId: 'demo_crop_pomme_de_terre',
    plotId: 'demo_plot_est',
    daysAgoPlanted: 60,
    healthStatus: 'treated',
    notes: '[DEMO] Traitement antifongique appliqué la semaine dernière',
  ),
  DemoPlantDef(
    id: 'demo_plant_4',
    cropId: 'demo_crop_poivron',
    plotId: 'demo_plot_nord',
    daysAgoPlanted: 10,
    healthStatus: 'unknown',
    notes: '[DEMO] Plantation récente, en attente de la première inspection',
  ),
  DemoPlantDef(
    id: 'demo_plant_5',
    cropId: 'demo_crop_vigne',
    plotId: 'demo_plot_ouest',
    daysAgoPlanted: 90,
    healthStatus: 'healthy',
    notes: '[DEMO] Feuillage vert dense, bon développement',
  ),
  DemoPlantDef(
    id: 'demo_plant_6',
    cropId: 'demo_crop_olivier',
    plotId: 'demo_plot_sud',
    daysAgoPlanted: 120,
    healthStatus: 'healthy',
    notes: '[DEMO] Arbre en excellente santé',
  ),
  DemoPlantDef(
    id: 'demo_plant_7',
    cropId: 'demo_crop_agrumes',
    plotId: 'demo_plot_est',
    daysAgoPlanted: 75,
    healthStatus: 'treated',
    notes: '[DEMO] Traitement anti-pucerons effectué',
  ),
  DemoPlantDef(
    id: 'demo_plant_8',
    cropId: 'demo_crop_pecher',
    plotId: 'demo_plot_ouest',
    daysAgoPlanted: 30,
    healthStatus: 'unknown',
    notes: '[DEMO] Taillé récemment, contrôle sanitaire à programmer',
  ),
];

class DemoObservationDef {
  final String id;
  final String plantId;
  final int daysAgoObserved;
  final String symptoms;
  final String treatment;
  final String notes;

  const DemoObservationDef({
    required this.id,
    required this.plantId,
    required this.daysAgoObserved,
    required this.symptoms,
    required this.treatment,
    required this.notes,
  });
}

const List<DemoObservationDef> demoObservationDefs = [
  DemoObservationDef(
    id: 'demo_obs_1',
    plantId: 'demo_plant_1',
    daysAgoObserved: 5,
    symptoms: '',
    treatment: '',
    notes: '[DEMO] Inspection de routine. Développements floraux normaux, aucun symptôme détecté.',
  ),
  DemoObservationDef(
    id: 'demo_obs_2',
    plantId: 'demo_plant_2',
    daysAgoObserved: 3,
    symptoms: 'Feuilles jaunissantes et flétrissement au bas de la tige',
    treatment: '',
    notes: '[DEMO] Feuilles jaunissantes observées. Isolement préventif recommandé.',
  ),
  DemoObservationDef(
    id: 'demo_obs_3',
    plantId: 'demo_plant_2',
    daysAgoObserved: 1,
    symptoms: 'Taches brunes circulaires sur les feuilles inférieures',
    treatment: 'Application de purin d\'ortie',
    notes: '[DEMO] Taches sur les feuilles. Traitement naturel appliqué en fin de journée.',
  ),
  DemoObservationDef(
    id: 'demo_obs_4',
    plantId: 'demo_plant_3',
    daysAgoObserved: 4,
    symptoms: 'Anciennes taches foliaires en régression',
    treatment: 'Bouillie bordelaise pulvérisée',
    notes: '[DEMO] Observation après traitement. Amélioration nette visible.',
  ),
  DemoObservationDef(
    id: 'demo_obs_5',
    plantId: 'demo_plant_7',
    daysAgoObserved: 2,
    symptoms: 'Présence de pucerons sous les jeunes pousses',
    treatment: 'Savon noir dilué',
    notes: '[DEMO] Observation avec notes de suivi : Réinspection prévue dans 5 jours.',
  ),
];

class HealthDemoDataService {
  HealthDemoDataService(this._database);

  final db.AppDatabase _database;

  Future<bool> hasDemoData() async {
    final crops = await (_database.select(_database.crops)
          ..where((t) => t.id.like('demo_%')))
        .get();
    if (crops.isNotEmpty) return true;

    final plots = await (_database.select(_database.plots)
          ..where((t) => t.id.like('demo_%')))
        .get();
    if (plots.isNotEmpty) return true;

    final plants = await (_database.select(_database.plants)
          ..where((t) => t.id.like('demo_%')))
        .get();
    if (plants.isNotEmpty) return true;

    final obs = await (_database.select(_database.observations)
          ..where((t) => t.id.like('demo_%')))
        .get();
    return obs.isNotEmpty;
  }

  Future<DemoDataLoadResult> loadDemoData() async {
    final now = DateTime.now();
    int cropsCreated = 0;
    int plotsCreated = 0;
    int plantsCreated = 0;
    int observationsCreated = 0;

    await _database.transaction(() async {
      final existingCrops = await _database.select(_database.crops).get();
      final cropMap = <String, String>{};

      for (final cDef in demoCropDefs) {
        final matchById = existingCrops
            .where((c) => c.id == cDef.id)
            .firstOrNull;
        final matchByName = existingCrops
            .where((c) => c.name.trim().toLowerCase() == cDef.name.trim().toLowerCase())
            .firstOrNull;

        final existing = matchById ?? matchByName;
        if (existing != null) {
          cropMap[cDef.id] = existing.id;
        } else {
          await _database.into(_database.crops).insert(
                db.CropsCompanion.insert(
                  id: cDef.id,
                  name: cDef.name,
                  scientificName: cDef.scientificName,
                  description: cDef.description,
                  season: cDef.season,
                  plantingDaysToMaturity: cDef.plantingDaysToMaturity,
                  category: cDef.category,
                  createdAt: now,
                ),
              );
          cropMap[cDef.id] = cDef.id;
          cropsCreated++;
        }
      }

      final existingPlots = await _database.select(_database.plots).get();
      final plotMap = <String, String>{};

      for (final pDef in demoPlotDefs) {
        final targetCropId = cropMap[pDef.cropId] ?? pDef.cropId;
        final matchById = existingPlots
            .where((p) => p.id == pDef.id)
            .firstOrNull;
        final matchByName = existingPlots
            .where((p) => p.name.trim().toLowerCase() == pDef.name.trim().toLowerCase())
            .firstOrNull;

        final existing = matchById ?? matchByName;
        if (existing != null) {
          plotMap[pDef.id] = existing.id;
        } else {
          await _database.into(_database.plots).insert(
                db.PlotsCompanion.insert(
                  id: pDef.id,
                  name: pDef.name,
                  latitude: pDef.latitude,
                  longitude: pDef.longitude,
                  areaInHectares: pDef.areaInHectares,
                  cropId: Value(targetCropId),
                  createdAt: now,
                ),
              );
          plotMap[pDef.id] = pDef.id;
          plotsCreated++;
        }
      }

      final existingPlants = await _database.select(_database.plants).get();
      final plantMap = <String, String>{};

      for (final plDef in demoPlantDefs) {
        final targetCropId = cropMap[plDef.cropId] ?? plDef.cropId;
        final targetPlotId = plotMap[plDef.plotId] ?? plDef.plotId;

        final match = existingPlants
            .where((p) => p.id == plDef.id)
            .firstOrNull;
        if (match != null) {
          plantMap[plDef.id] = match.id;
        } else {
          final plantedDate = now.subtract(Duration(days: plDef.daysAgoPlanted));
          await _database.into(_database.plants).insert(
                db.PlantsCompanion.insert(
                  id: plDef.id,
                  cropId: targetCropId,
                  plotId: targetPlotId,
                  plantedDate: plantedDate,
                  healthStatus: plDef.healthStatus,
                  notes: Value(plDef.notes),
                  createdAt: now,
                  updatedAt: now,
                ),
              );
          plantMap[plDef.id] = plDef.id;
          plantsCreated++;
        }
      }

      final existingObs = await _database.select(_database.observations).get();

      for (final oDef in demoObservationDefs) {
        final targetPlantId = plantMap[oDef.plantId] ?? oDef.plantId;
        final match = existingObs
            .where((o) => o.id == oDef.id)
            .firstOrNull;
        if (match == null) {
          final observedAt = now.subtract(Duration(days: oDef.daysAgoObserved));
          await _database.into(_database.observations).insert(
                db.ObservationsCompanion.insert(
                  id: oDef.id,
                  plantId: targetPlantId,
                  observedAt: observedAt,
                  symptoms: oDef.symptoms.isEmpty
                      ? const Value(null)
                      : Value(oDef.symptoms),
                  treatment: oDef.treatment.isEmpty
                      ? const Value(null)
                      : Value(oDef.treatment),
                  notes: Value(oDef.notes),
                  createdAt: now,
                ),
              );
          observationsCreated++;
        }
      }
    });

    return DemoDataLoadResult(
      cropsCreated: cropsCreated,
      plotsCreated: plotsCreated,
      plantsCreated: plantsCreated,
      observationsCreated: observationsCreated,
    );
  }

  Future<DemoDataDeleteResult> deleteDemoData() async {
    final allDemoCropIds = demoCropDefs.map((c) => c.id).toSet();
    final allDemoPlotIds = demoPlotDefs.map((p) => p.id).toSet();
    final allDemoPlantIds = demoPlantDefs.map((p) => p.id).toSet();
    final allDemoObsIds = demoObservationDefs.map((o) => o.id).toSet();

    final existingCrops = await _database.select(_database.crops).get();
    final demoCropIds = existingCrops
        .map((c) => c.id)
        .where((id) => id.startsWith('demo_') || allDemoCropIds.contains(id))
        .toSet();

    final existingPlots = await _database.select(_database.plots).get();
    final demoPlotIds = existingPlots
        .map((p) => p.id)
        .where((id) => id.startsWith('demo_') || allDemoPlotIds.contains(id))
        .toSet();

    final existingPlants = await _database.select(_database.plants).get();
    final demoPlantIds = existingPlants
        .map((p) => p.id)
        .where((id) => id.startsWith('demo_') || allDemoPlantIds.contains(id))
        .toSet();

    final existingObs = await _database.select(_database.observations).get();
    final demoObsIds = existingObs
        .map((o) => o.id)
        .where((id) => id.startsWith('demo_') || allDemoObsIds.contains(id))
        .toSet();

    final nonDemoPlants = existingPlants.where((p) => !demoPlantIds.contains(p.id));
    for (final plant in nonDemoPlants) {
      if (demoCropIds.contains(plant.cropId)) {
        return const DemoDataDeleteResult(
          success: false,
          cropsDeleted: 0,
          plotsDeleted: 0,
          plantsDeleted: 0,
          observationsDeleted: 0,
          errorMessage:
              'Suppression annulée : Une plante réelle de votre ferme est associée à une culture de démonstration.',
        );
      }
      if (demoPlotIds.contains(plant.plotId)) {
        return const DemoDataDeleteResult(
          success: false,
          cropsDeleted: 0,
          plotsDeleted: 0,
          plantsDeleted: 0,
          observationsDeleted: 0,
          errorMessage:
              'Suppression annulée : Une plante réelle de votre ferme est associée à une parcelle de démonstration.',
        );
      }
    }

    final nonDemoPlots = existingPlots.where((p) => !demoPlotIds.contains(p.id));
    for (final plot in nonDemoPlots) {
      if (plot.cropId != null && demoCropIds.contains(plot.cropId!)) {
        return const DemoDataDeleteResult(
          success: false,
          cropsDeleted: 0,
          plotsDeleted: 0,
          plantsDeleted: 0,
          observationsDeleted: 0,
          errorMessage:
              'Suppression annulée : Une parcelle réelle de votre ferme est associée à une culture de démonstration.',
        );
      }
    }

    final nonDemoObs = existingObs.where((o) => !demoObsIds.contains(o.id));
    for (final obs in nonDemoObs) {
      if (demoPlantIds.contains(obs.plantId)) {
        return const DemoDataDeleteResult(
          success: false,
          cropsDeleted: 0,
          plotsDeleted: 0,
          plantsDeleted: 0,
          observationsDeleted: 0,
          errorMessage:
              'Suppression annulée : Une observation réelle est enregistrée sur une plante de démonstration.',
        );
      }
    }

    int obsDeleted = 0;
    int plantsDeleted = 0;
    int plotsDeleted = 0;
    int cropsDeleted = 0;

    await _database.transaction(() async {
      if (demoObsIds.isNotEmpty) {
        await (_database.delete(_database.photos)
              ..where((t) => t.observationId.isIn(demoObsIds)))
            .go();

        obsDeleted = await (_database.delete(_database.observations)
              ..where((t) => t.id.isIn(demoObsIds)))
            .go();
      }

      if (demoPlantIds.isNotEmpty) {
        plantsDeleted = await (_database.delete(_database.plants)
              ..where((t) => t.id.isIn(demoPlantIds)))
            .go();
      }

      if (demoPlotIds.isNotEmpty) {
        plotsDeleted = await (_database.delete(_database.plots)
              ..where((t) => t.id.isIn(demoPlotIds)))
            .go();
      }

      if (demoCropIds.isNotEmpty) {
        cropsDeleted = await (_database.delete(_database.crops)
              ..where((t) => t.id.isIn(demoCropIds)))
            .go();
      }
    });

    return DemoDataDeleteResult(
      success: true,
      cropsDeleted: cropsDeleted,
      plotsDeleted: plotsDeleted,
      plantsDeleted: plantsDeleted,
      observationsDeleted: obsDeleted,
    );
  }
}

extension _IterableFirstOrNull<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
