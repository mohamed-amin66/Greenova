/// Template de Repository - À adapter pour chaque module
///
/// Responsabilités:
/// - Accès aux données (lecture/écriture)
/// - Communication avec la base de données
/// - Transformation des données

import 'package:uuid/uuid.dart';

abstract class BaseRepository<T> {
  Future<T?> getById(String id);
  Future<List<T>> getAll();
  Future<String> create(T item);
  Future<void> update(T item);
  Future<void> delete(String id);
  Future<void> deleteAll();
  Future<int> count();

  /// Génère un UUID unique
  String generateId() => const Uuid().v4();

  /// Timestamp actuel
  DateTime getCurrentTimestamp() => DateTime.now();
}

/// Exemple d'implémentation pour un module
/// Remplacer [T] par votre modèle spécifique
class TemplateRepository<T> implements BaseRepository<T> {
  // Injector la base de données (Drift)
  // final AppDatabase _database;

  // TemplateRepository(this._database);

  @override
  Future<T?> getById(String id) async {
    // TODO: Implémenter
    throw UnimplementedError();
  }

  @override
  Future<List<T>> getAll() async {
    // TODO: Implémenter
    throw UnimplementedError();
  }

  @override
  Future<String> create(T item) async {
    // TODO: Implémenter
    throw UnimplementedError();
  }

  @override
  Future<void> update(T item) async {
    // TODO: Implémenter
    throw UnimplementedError();
  }

  @override
  Future<void> delete(String id) async {
    // TODO: Implémenter
    throw UnimplementedError();
  }

  @override
  Future<void> deleteAll() async {
    // TODO: Implémenter
    throw UnimplementedError();
  }

  @override
  Future<int> count() async {
    // TODO: Implémenter
    throw UnimplementedError();
  }
}
