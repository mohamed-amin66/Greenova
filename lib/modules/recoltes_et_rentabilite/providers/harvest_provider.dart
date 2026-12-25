import 'package:flutter/foundation.dart';

import '../models/harvest_record.dart';
import '../repositories/harvest_repository.dart';

/// État du module et calculs de rentabilité.
class HarvestProvider extends ChangeNotifier {
  HarvestProvider(this._repository);

  final HarvestRepository _repository;
  List<HarvestRecord> _items = [];

  List<HarvestRecord> get items => List.unmodifiable(_items);
  double get revenue => _items.fold(0, (s, h) => s + h.revenue);
  double get expense => _items.fold(0, (s, h) => s + h.expense);
  double get profit => revenue - expense;

  Future<void> load() async {
    _items = await _repository.load();
    notifyListeners();
  }

  Future<void> add(HarvestRecord harvest) async {
    _items = [harvest, ..._items];
    notifyListeners();
    await _repository.save(_items);
  }
}
