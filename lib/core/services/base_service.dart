/// Template de Service - À adapter pour chaque module
///
/// Responsabilités:
/// - Logique métier spécifique du module
/// - Communication avec les services externes
/// - Transformations de données

abstract class BaseService {
  /// Initialiser le service
  Future<void> initialize();

  /// Nettoyer les ressources
  Future<void> dispose();

  /// Vérifier que le service est prêt
  Future<bool> isReady();
}

/// Template pour les services matériels (Camera, GPS, etc.)
abstract class HardwareService extends BaseService {
  /// Vérifier la disponibilité du matériel
  Future<bool> isAvailable();

  /// Vérifier les autorisations
  Future<bool> hasPermission();

  /// Demander les autorisations
  Future<bool> requestPermission();
}

/// Template pour les services de calcul
abstract class CalculationService extends BaseService {
  /// Exemple: calcul de superficie pour Module 2
  /// double calculateArea(List<GPSPoint> points);

  /// Exemple: calcul de rentabilité pour Module 4
  /// double calculateProfit(double revenue, double expenses);

  /// Exemple: calcul de consommation d'eau pour Module 6
  /// double calculateWaterUsage(double duration, double flowRate);
}

/// Exemple d'implémentation simple
class TemplateService extends BaseService {
  bool _initialized = false;

  @override
  Future<void> initialize() async {
    // TODO: Implémenter l'initialisation
    _initialized = true;
  }

  @override
  Future<void> dispose() async {
    // TODO: Nettoyer les ressources
    _initialized = false;
  }

  @override
  Future<bool> isReady() async {
    return _initialized;
  }
}
