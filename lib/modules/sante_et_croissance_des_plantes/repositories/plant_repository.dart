// Template de Repository - Module 1: Santé et croissance des plantes

import 'package:uuid/uuid.dart';
import '../../../core/repositories/base_repository.dart';
import '../models/plant_models.dart';

class PlantRepository extends BaseRepository<Plant> {
  // TODO: Injector la base de données Drift
  // final AppDatabase _database;
  // PlantRepository(this._database);

  final List<Plant> _mockData = []; // Données de test temporaires

  @override
  Future<Plant?> getById(String id) async {
    try {
      // TODO: Remplacer par requête Drift
      return _mockData.firstWhere((plant) => plant.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<Plant>> getAll() async {
    try {
      // TODO: Remplacer par requête Drift
      return _mockData;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<Plant>> getByPlotId(String plotId) async {
    try {
      // TODO: Remplacer par requête Drift filtrée
      return _mockData.where((plant) => plant.plotId == plotId).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<Plant>> getByCropId(String cropId) async {
    try {
      // TODO: Remplacer par requête Drift filtrée
      return _mockData.where((plant) => plant.cropId == cropId).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<String> create(Plant item) async {
    try {
      final id = generateId();
      final plant = item.copyWith(id: id);
      _mockData.add(plant);
      // TODO: Sauvegarder dans Drift
      return id;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> update(Plant item) async {
    try {
      final index = _mockData.indexWhere((p) => p.id == item.id);
      if (index != -1) {
        _mockData[index] = item;
        // TODO: Mettre à jour dans Drift
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> delete(String id) async {
    try {
      _mockData.removeWhere((plant) => plant.id == id);
      // TODO: Supprimer de Drift
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> deleteAll() async {
    try {
      _mockData.clear();
      // TODO: Vider la table Drift
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<int> count() async {
    return _mockData.length;
  }

  // Repository pour les observations
  final List<Observation> _observations = [];

  Future<List<Observation>> getObservationsByPlantId(String plantId) async {
    return _observations.where((obs) => obs.plantId == plantId).toList();
  }

  Future<String> addObservation(Observation observation) async {
    final id = generateId();
    final obs = observation.copyWith(id: id);
    _observations.add(obs);
    return id;
  }

  Future<void> deleteObservation(String id) async {
    _observations.removeWhere((obs) => obs.id == id);
  }
}
