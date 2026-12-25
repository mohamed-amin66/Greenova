import 'dart:convert';

import '../../../core/storage/local_json_store.dart';
import '../models/harvest_record.dart';

/// Contrat d'accès aux données : le reste de l'app ignore le type de stockage.
abstract class HarvestRepository {
  Future<List<HarvestRecord>> load();
  Future<void> save(List<HarvestRecord> items);
}

class LocalHarvestRepository implements HarvestRepository {
  LocalHarvestRepository(this._store);

  final LocalJsonStore _store;

  @override
  Future<List<HarvestRecord>> load() async {
    final raw = await _store.read('harvests');
    if (raw == null) return [];
    return (jsonDecode(raw) as List)
        .map((e) => HarvestRecord.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> save(List<HarvestRecord> items) => _store.write(
      'harvests', jsonEncode([for (final h in items) h.toJson()]));
}
