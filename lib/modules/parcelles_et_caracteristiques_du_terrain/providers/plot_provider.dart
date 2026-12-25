
import 'package:flutter/foundation.dart';
import '../models/plot_models.dart';
import '../repositories/plot_repository.dart';

class PlotProvider with ChangeNotifier {
  final PlotRepository _repository;

  List<Plot> _plots = [];
  Plot? _selectedPlot;
  bool _isLoading = false;
  String? _error;

  PlotProvider(this._repository);

  // Getters
  List<Plot> get plots => _plots;
  Plot? get selectedPlot => _selectedPlot;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Actions
  Future<List<CropOption>> loadCrops() => _repository.getCrops();

  Future<void> loadAllPlots() async {
    _setLoading(true);

    try {
      _plots = await _repository.getAll();
      _clearError();
      notifyListeners();
    } catch (e) {
      _setError('Error loading plots: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadPlotById(String id) async {
    _setLoading(true);

    try {
      _selectedPlot = await _repository.getById(id);
      _clearError();
      notifyListeners();
    } catch (e) {
      _setError('Error loading plot: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadPlotsByCropId(String cropId) async {
    _setLoading(true);

    try {
      _plots = await _repository.getByCropId(cropId);
      _clearError();
      notifyListeners();
    } catch (e) {
      _setError('Error loading plots: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> createPlot(Plot plot) async {
    _setLoading(true);

    try {
      await _repository.create(plot);
      _plots = await _repository.getAll();
      _clearError();
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Error creating plot: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> updatePlot(Plot plot) async {
    _setLoading(true);

    try {
      await _repository.update(plot);
      _selectedPlot = plot;
      _plots = await _repository.getAll();
      _clearError();
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Error updating plot: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> deletePlot(String id) async {
    _setLoading(true);

    try {
      await _repository.delete(id);
      _plots.removeWhere((plot) => plot.id == id);

      if (_selectedPlot?.id == id) {
        _selectedPlot = null;
      }

      _clearError();
      notifyListeners();
      return true;
    } on PlotInUseException catch (e) {
      _setError('$e');
      return false;
    } catch (e) {
      _setError('Error deleting plot: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  void clearSelection() {
    _selectedPlot = null;
    _clearError();
    notifyListeners();
  }

  void clearError() {
    _clearError();
    notifyListeners();
  }

  // Private helpers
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
