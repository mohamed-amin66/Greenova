import 'dart:convert';

import '../../../core/storage/local_json_store.dart';
import '../models/stock_models.dart';

class StockRepository {
  StockRepository(this._store);
  final LocalJsonStore _store;
  static const _key = 'stock';

  Future<StockSnapshot> load() async {
    final raw = await _store.read(_key);
    if (raw == null || raw.isEmpty) return StockSnapshot.empty();
    try {
      final data = jsonDecode(raw) as Map<String, dynamic>;
      return StockSnapshot(
        products: (data['products'] as List? ?? []).map((e) => Product.fromMap(Map<String, dynamic>.from(e))).toList(),
        movements: (data['movements'] as List? ?? []).map((e) => StockMovement.fromMap(Map<String, dynamic>.from(e))).toList(),
      );
    } catch (_) {
      return StockSnapshot.empty();
    }
  }

  Future<void> save(StockSnapshot snapshot) => _store.write(_key, jsonEncode({
        'products': snapshot.products.map((e) => e.toMap()).toList(),
        'movements': snapshot.movements.map((e) => e.toMap()).toList(),
      }));
}

class StockSnapshot {
  const StockSnapshot({required this.products, required this.movements});
  factory StockSnapshot.empty() => const StockSnapshot(products: [], movements: []);
  final List<Product> products;
  final List<StockMovement> movements;
}
