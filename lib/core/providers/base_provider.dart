/// Template de Provider - Gestion d'état avec Provider
///
/// Responsabilités:
/// - Gestion de l'état du module
/// - Communication avec le repository
/// - Logique métier
/// - Notifications de changements

import 'package:flutter/foundation.dart';

abstract class BaseProvider<T> with ChangeNotifier {
  List<T> _items = [];
  T? _selectedItem;
  bool _isLoading = false;
  String? _error;

  // Getters
  List<T> get items => _items;
  T? get selectedItem => _selectedItem;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Actions
  Future<void> loadAll() async {
    _setLoading(true);
    try {
      _items = await fetchAll();
      _clearError();
    } catch (e) {
      _setError('Erreur lors du chargement: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadById(String id) async {
    _setLoading(true);
    try {
      _selectedItem = await fetchById(id);
      _clearError();
    } catch (e) {
      _setError('Erreur lors du chargement: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> create(T item) async {
    _setLoading(true);
    try {
      await createItem(item);
      await loadAll();
      _clearError();
      return true;
    } catch (e) {
      _setError('Erreur lors de la création: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> update(T item) async {
    _setLoading(true);
    try {
      await updateItem(item);
      await loadAll();
      _clearError();
      return true;
    } catch (e) {
      _setError('Erreur lors de la mise à jour: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> delete(String id) async {
    _setLoading(true);
    try {
      await deleteItem(id);
      await loadAll();
      _clearError();
      return true;
    } catch (e) {
      _setError('Erreur lors de la suppression: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Méthodes abstraites à implémenter par les sous-classes
  Future<List<T>> fetchAll();
  Future<T?> fetchById(String id);
  Future<void> createItem(T item);
  Future<void> updateItem(T item);
  Future<void> deleteItem(String id);

  // Helpers privés
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
  }

  void clearSelection() {
    _selectedItem = null;
    _clearError();
    notifyListeners();
  }

  void clearError() {
    _clearError();
    notifyListeners();
  }
}
