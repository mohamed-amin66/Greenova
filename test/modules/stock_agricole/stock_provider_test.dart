import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/core/storage/local_json_store.dart';
import 'package:greenova/modules/stock_agricole/models/stock_models.dart';
import 'package:greenova/modules/stock_agricole/providers/stock_provider.dart';
import 'package:greenova/modules/stock_agricole/repositories/stock_repository.dart';

void main() {
  late MemoryJsonStore store;
  late StockProvider provider;

  setUp(() {
    store = MemoryJsonStore();
    provider = StockProvider(StockRepository(store));
  });

  tearDown(() => provider.dispose());

  Product product({double threshold = 2}) {
    final now = DateTime.now();
    return Product(
      id: 'fertilizer-1',
      name: 'Engrais NPK',
      category: 'fertilizer',
      description: '',
      unit: 'kg',
      minStockLevel: threshold,
      createdAt: now,
      updatedAt: now,
    );
  }

  test('movement updates total and cannot take stock below zero', () async {
    await provider.saveProduct(product());
    expect(
      await provider.addMovement(
          productId: 'fertilizer-1',
          type: 'entry',
          amount: 10,
          reason: 'purchase'),
      isTrue,
    );

    expect(
      await provider.addMovement(
          productId: 'fertilizer-1', type: 'exit', amount: 11, reason: 'usage'),
      isFalse,
    );
    expect(provider.quantity('fertilizer-1'), 10);

    expect(
      await provider.addMovement(
          productId: 'fertilizer-1', type: 'exit', amount: 8, reason: 'usage'),
      isTrue,
    );
    expect(provider.quantity('fertilizer-1'), 2);
    expect(provider.lowStock.map((item) => item.id), ['fertilizer-1']);
  });

  test('product and movement survive a reload from local storage', () async {
    await provider.saveProduct(product());
    final expiry = DateTime.now().add(const Duration(days: 12));
    await provider.addMovement(
        productId: 'fertilizer-1',
        type: 'entry',
        amount: 6.5,
        reason: 'purchase',
        expiryDate: expiry,
        plotId: 'plot-8',
        cropId: 'crop-3',
        notes: 'Livraison du matin',
        photoPath: '/stock_receipts/recu.jpg');

    final restored = StockProvider(StockRepository(store));
    addTearDown(restored.dispose);
    await restored.load();

    expect(restored.products.single.name, 'Engrais NPK');
    expect(restored.quantity('fertilizer-1'), 6.5);
    expect(restored.movements.single.plotId, 'plot-8');
    expect(restored.movements.single.cropId, 'crop-3');
    expect(restored.movements.single.expiryDate, expiry);
    expect(restored.movements.single.notes, 'Livraison du matin');
    expect(restored.movements.single.photoPath, '/stock_receipts/recu.jpg');
  });

  test('expiry alerts only include estimated remaining incoming stock',
      () async {
    await provider.saveProduct(product(threshold: 0));
    final olderExpiry = DateTime.now().add(const Duration(days: 5));
    final nearerExpiry = DateTime.now().add(const Duration(days: 20));
    await provider.addMovement(
        productId: 'fertilizer-1',
        type: 'entry',
        amount: 5,
        reason: 'purchase',
        expiryDate: olderExpiry,
        date: DateTime.now().subtract(const Duration(days: 10)));
    await provider.addMovement(
        productId: 'fertilizer-1',
        type: 'entry',
        amount: 4,
        reason: 'purchase',
        expiryDate: nearerExpiry);
    await provider.addMovement(
        productId: 'fertilizer-1', type: 'exit', amount: 5, reason: 'usage');

    expect(provider.expiringEntries, hasLength(1));
    expect(provider.expiringEntries.single.expiryDate, nearerExpiry);
    expect(provider.remainingByEntry[provider.expiringEntries.single.id], 4);
  });
}
