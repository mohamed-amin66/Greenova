// Template de Provider - Module 1: Santé et croissance des plantes

import 'package:flutter/foundation.dart';

import '../models/plant_models.dart';
import '../repositories/plant_repository.dart';

class PlantProvider with ChangeNotifier {
  PlantProvider(this._repository);

  final PlantRepository _repository;

  List<Plant> _plants = [];
  Plant? _selectedPlant;
  List<Observation> _observations = [];
  bool _isLoading = false;
  String? _error;
  int _activeOperations = 0;
  int _plantsRequestId = 0;
  int _selectedPlantRequestId = 0;
  int _plotRequestId = 0;
  bool _disposed = false;

  List<Plant> get plants => _plants;
  Plant? get selectedPlant => _selectedPlant;
  List<Observation> get observations => _observations;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadAllPlants() async {
    final requestId = ++_plantsRequestId;
    _beginOperation();
    try {
      final plants = await _repository.getAll();
      if (_disposed || requestId != _plantsRequestId) return;
      _plants = plants;
      _clearError(notify: false);
      notifyListeners();
    } catch (e) {
      if (_disposed || requestId != _plantsRequestId) return;
      _setError('Erreur lors du chargement des plantes: $e');
    } finally {
      _endOperation();
    }
  }

  Future<void> loadPlantById(String id) async {
    final requestId = ++_selectedPlantRequestId;
    _beginOperation();
    try {
      final selectedPlant = await _repository.getById(id);
      if (_disposed || requestId != _selectedPlantRequestId) return;
      if (selectedPlant == null) {
        _selectedPlant = null;
        _observations = [];
        _clearError(notify: false);
        notifyListeners();
        return;
      }

      final observations =
          await _repository.getObservationsByPlantId(selectedPlant.id);
      if (_disposed || requestId != _selectedPlantRequestId) return;
      _selectedPlant = selectedPlant;
      _observations = observations;
      _clearError(notify: false);
      notifyListeners();
    } catch (e) {
      if (_disposed || requestId != _selectedPlantRequestId) return;
      _selectedPlant = null;
      _observations = [];
      _setError('Erreur lors du chargement: $e');
    } finally {
      _endOperation();
    }
  }

  Future<void> loadPlantsByPlotId(String plotId) async {
    final requestId = ++_plotRequestId;
    _beginOperation();
    try {
      final plants = await _repository.getByPlotId(plotId);
      if (_disposed || requestId != _plotRequestId) return;
      _plants = plants;
      _clearError(notify: false);
      notifyListeners();
    } catch (e) {
      if (_disposed || requestId != _plotRequestId) return;
      _setError('Erreur lors du chargement: $e');
    } finally {
      _endOperation();
    }
  }

  Future<bool> createPlant(Plant plant) async {
    _beginOperation();
    try {
      await _repository.create(plant);
      if (_disposed) return false;
      _plants = await _repository.getAll();
      if (_disposed) return false;
      _clearError(notify: false);
      notifyListeners();
      return true;
    } catch (e) {
      if (_disposed) return false;
      _setError('Erreur lors de la création: $e');
      return false;
    } finally {
      _endOperation();
    }
  }

  Future<bool> updatePlant(Plant plant) async {
    _beginOperation();
    try {
      await _repository.update(plant);
      if (_disposed) return false;
      _plants = await _repository.getAll();
      if (_disposed) return false;
      if (_selectedPlant?.id == plant.id) {
        _selectedPlant = await _repository.getById(plant.id);
        _observations = _selectedPlant == null
            ? []
            : await _repository.getObservationsByPlantId(plant.id);
      }
      if (_disposed) return false;
      _clearError(notify: false);
      notifyListeners();
      return true;
    } catch (e) {
      if (_disposed) return false;
      _setError('Erreur lors de la mise à jour: $e');
      return false;
    } finally {
      _endOperation();
    }
  }

  Future<bool> deletePlant(String id) async {
    _beginOperation();
    try {
      await _repository.delete(id);
      if (_disposed) return false;
      _plants = await _repository.getAll();
      if (_selectedPlant?.id == id) {
        _selectedPlant = null;
        _observations = [];
      }
      _clearError(notify: false);
      notifyListeners();
      return true;
    } catch (e) {
      if (_disposed) return false;
      _setError('Erreur lors de la suppression: $e');
      return false;
    } finally {
      _endOperation();
    }
  }

  Future<bool> addObservation(Observation observation) async {
    _beginOperation();
    try {
      await _repository.addObservation(observation);
      if (_disposed) return false;
      if (_selectedPlant?.id == observation.plantId) {
        _observations =
            await _repository.getObservationsByPlantId(observation.plantId);
      }
      _clearError(notify: false);
      notifyListeners();
      return true;
    } catch (e) {
      if (_disposed) return false;
      if (e is UnsupportedError) {
        _setError('UnsupportedError: ${e.message ?? e.toString()}');
      } else {
        _setError("Erreur lors de l'ajout: $e");
      }
      return false;
    } finally {
      _endOperation();
    }
  }

  void clearSelection() {
    if (_disposed || (_selectedPlant == null && _observations.isEmpty)) return;
    _selectedPlant = null;
    _observations = [];
    notifyListeners();
  }

  void clearError() {
    _clearError();
  }

  void _beginOperation() {
    if (_disposed) return;
    _activeOperations++;
    if (_isLoading) return;
    _isLoading = true;
    notifyListeners();
  }

  void _endOperation() {
    if (_disposed) return;
    if (_activeOperations > 0) _activeOperations--;
    if (_activeOperations == 0 && _isLoading) {
      _isLoading = false;
      notifyListeners();
    }
  }

  void _setError(String? error) {
    if (_disposed || _error == error) return;
    _error = error;
    notifyListeners();
  }

  void _clearError({bool notify = true}) {
    if (_disposed || _error == null) return;
    _error = null;
    if (notify) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
