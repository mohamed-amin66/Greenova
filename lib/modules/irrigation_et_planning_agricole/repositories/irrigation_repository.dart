// Repository - Module 6 : programmes et historique d'irrigation (hors ligne)

import 'dart:convert';

import '../../../core/storage/local_json_store.dart';
import '../models/irrigation_models.dart';

class IrrigationRepository {
  IrrigationRepository(this._store);

  static const schedulesDocument = 'irrigation_schedules';
  static const recordsDocument = 'irrigation_records';

  final LocalJsonStore _store;

  Future<List<IrrigationSchedule>> loadSchedules() async {
    final raw = await _store.read(schedulesDocument);
    return _decode(raw).map(IrrigationSchedule.fromMap).toList();
  }

  Future<void> saveSchedules(List<IrrigationSchedule> schedules) =>
      _store.write(schedulesDocument, jsonEncode(schedules.map((s) => s.toMap()).toList()));

  Future<List<IrrigationRecord>> loadRecords() async {
    final raw = await _store.read(recordsDocument);
    return _decode(raw).map(IrrigationRecord.fromMap).toList();
  }

  Future<void> saveRecords(List<IrrigationRecord> records) =>
      _store.write(recordsDocument, jsonEncode(records.map((r) => r.toMap()).toList()));

  Future<void> clearAll() async {
    await _store.delete(schedulesDocument);
    await _store.delete(recordsDocument);
  }

  /// Un fichier illisible ne doit pas bloquer l'application : on repart d'une liste vide.
  List<Map<String, dynamic>> _decode(String? raw) {
    if (raw == null || raw.isEmpty) return const [];
    try {
      final list = jsonDecode(raw) as List;
      return list.whereType<Map>().map((m) => Map<String, dynamic>.from(m)).toList();
    } catch (_) {
      return const [];
    }
  }
}
