// Template de Provider - Module 1: Santé et croissance des plantes

import 'package:flutter/foundation.dart';
import '../models/plant_models.dart';
import '../repositories/plant_repository.dart';

class PlantProvider with ChangeNotifier {
  final PlantRepository _repository;

  List<Plant> _plants = [];
  Plant? _selectedPlant;
  List<Observation> _observations = [];
  bool _isLoading = false;
  String? _error;

  PlantProvider(this._repository);

  // Getters
  List<Plant> get plants => _plants;
  Plant? get selectedPlant => _selectedPlant;
  List<Observation> get observations => _observations;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Actions
  Future<void> loadAllPlants() async {
    _setLoading(true);
    try {
      _plants = await _repository.getAll();
      _clearError();
      notifyListeners();
    } catch (e) {
      _setError('Erreur lors du chargement des plantes: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadPlantById(String id) async {
    _setLoading(true);
    try {
      _selectedPlant = await _repository.getById(id);
      if (_selectedPlant != null) {
        _observations = await _repository.getObservationsByPlantId(id);
      }
      _clearError();
      notifyListeners();
    } catch (e) {
      _setError('Erreur lors du chargement: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadPlantsByPlotId(String plotId) async {
    _setLoading(true);
    try {
      _plants = await _repository.getByPlotId(plotId);
      _clearError();
      notifyListeners();
    } catch (e) {
      _setError('Erreur lors du chargement: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> createPlant(Plant plant) async {
    _setLoading(true);
    try {
      await _repository.create(plant);
      await loadAllPlants();
      _clearError();
      return true;
    } catch (e) {
      _setError('Erreur lors de la création: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> updatePlant(Plant plant) async {
    _setLoading(true);
    try {
      await _repository.update(plant);
      _selectedPlant = plant;
      await loadAllPlants();
      _clearError();
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Erreur lors de la mise à jour: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> deletePlant(String id) async {
    _setLoading(true);
    try {
      await _repository.delete(id);
      _plants.removeWhere((p) => p.id == id);
      if (_selectedPlant?.id == id) {
        _selectedPlant = null;
      }
      _clearError();
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Erreur lors de la suppression: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> addObservation(Observation observation) async {
    _setLoading(true);
    try {
      await _repository.addObservation(observation);
      if (_selectedPlant != null) {
        _observations = await _repository.getObservationsByPlantId(_selectedPlant!.id);
      }
      _clearError();
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Erreur lors de l\'ajout: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  void clearSelection() {
    _selectedPlant = null;
    _observations = [];
    _clearError();
    notifyListeners();
  }

  void clearError() {
    _clearError();
    notifyListeners();
  }

  // Helpers privés
  void _setLoading(bool value) {
    _isLoading = value;
  }

  void _setError(String? error) {
    _error = error;
  }

  void _clearError() {
    _error = null;
  }
}
