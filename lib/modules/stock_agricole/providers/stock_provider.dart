import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/stock_models.dart';
import '../repositories/stock_repository.dart';

class StockProvider extends ChangeNotifier {
  StockProvider(this._repository);
  final StockRepository _repository;
  List<Product> _products = [];
  List<StockMovement> _movements = [];
  bool loading = true;
  List<Product> get products => List.unmodifiable(_products);
  List<StockMovement> get movements => List.unmodifiable(_movements);
  double quantity(String id) => _movements
      .where((m) => m.productId == id)
      .fold(0, (v, m) => v + (m.type == 'entry' ? m.quantity : -m.quantity));
  List<StockMovement> movementsFor(String id) =>
      _movements.where((m) => m.productId == id).toList()
        ..sort((a, b) => b.date.compareTo(a.date));
  List<Product> get lowStock => _products
      .where((p) => p.minStockLevel > 0 && quantity(p.id) <= p.minStockLevel)
      .toList();

  Future<void> load() async {
    final s = await _repository.load();
    _products = s.products;
    _movements = s.movements;
    loading = false;
    notifyListeners();
  }

  Future<void> _persist() async {
    await _repository
        .save(StockSnapshot(products: _products, movements: _movements));
    notifyListeners();
  }

  Future<void> saveProduct(Product p) async {
    final i = _products.indexWhere((e) => e.id == p.id);
    final updated = p.copyWith(updatedAt: DateTime.now());
    if (i < 0) {
      _products = [..._products, updated];
    } else {
      _products = [..._products]..[i] = updated;
    }
    await _persist();
  }

  Future<bool> addMovement(
      {required String productId,
      required String type,
      required double amount,
      required String reason,
      String notes = '',
      String? plotId,
      String? cropId}) async {
    if (amount <= 0 || !_products.any((p) => p.id == productId)) return false;
    if (type == 'exit' && amount > quantity(productId)) return false;
    final now = DateTime.now();
    _movements = [
      ..._movements,
      StockMovement(
          id: const Uuid().v4(),
          productId: productId,
          type: type,
          quantity: amount,
          date: now,
          reason: reason,
          plotId: plotId,
          cropId: cropId,
          notes: notes,
          createdAt: now)
    ];
    await _persist();
    return true;
  }

  Future<void> deleteProduct(String id) async {
    _products = _products.where((p) => p.id != id).toList();
    _movements = _movements.where((m) => m.productId != id).toList();
    await _persist();
  }
}
