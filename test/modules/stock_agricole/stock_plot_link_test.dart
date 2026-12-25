import 'package:drift/native.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:greenova/core/database/app_database.dart';
import 'package:greenova/core/storage/local_json_store.dart';
import 'package:greenova/modules/parcelles_et_caracteristiques_du_terrain/providers/plot_provider.dart';
import 'package:greenova/modules/parcelles_et_caracteristiques_du_terrain/repositories/plot_repository.dart';
import 'package:greenova/modules/stock_agricole/models/stock_models.dart';
import 'package:greenova/modules/stock_agricole/providers/stock_provider.dart';
import 'package:greenova/modules/stock_agricole/repositories/stock_repository.dart';
import 'package:greenova/modules/stock_agricole/screens/stock_home_screen.dart';

void main() {
  testWidgets('movement form links selected parcel and its crop ID',
      (tester) async {
    final database = AppDatabase(NativeDatabase.memory());
    final now = DateTime.now();
    await database.into(database.crops).insert(CropsCompanion.insert(
          id: 'crop-tomato',
          name: 'Tomate',
          scientificName: 'Solanum lycopersicum',
          description: 'Test',
          season: 'Été',
          plantingDaysToMaturity: 80,
          category: 'Légume',
          createdAt: now,
        ));
    await database.into(database.plots).insert(PlotsCompanion.insert(
          id: 'plot-north',
          name: 'Parcelle Nord',
          cropId: const Value('crop-tomato'),
          areaInHectares: 1,
          latitude: 36.8,
          longitude: 10.1,
          createdAt: now,
          updatedAt: Value(now),
        ));

    final plotProvider = PlotProvider(PlotRepository(database: database));
    await plotProvider.loadAllPlots();
    final stockProvider = StockProvider(StockRepository(MemoryJsonStore()));
    await stockProvider.saveProduct(Product(
      id: 'seed-1',
      name: 'Graines de tomate',
      category: 'seeds',
      description: '',
      unit: 'kg',
      minStockLevel: 1,
      createdAt: now,
      updatedAt: now,
    ));
    await stockProvider.load();

    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: plotProvider),
        ChangeNotifierProvider.value(value: stockProvider),
      ],
      child: const MaterialApp(home: StockHomeScreen()),
    ));
    await tester.pumpAndSettle();
    expect(plotProvider.plots, hasLength(1));

    await tester.tap(find.text('Mouvement'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Aucune parcelle'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Parcelle Nord').last);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, '3');
    await tester.tap(find.text('Enregistrer').last);
    await tester.pumpAndSettle();

    expect(stockProvider.movements, hasLength(1));
    expect(stockProvider.movements.single.plotId, 'plot-north');
    expect(stockProvider.movements.single.cropId, 'crop-tomato');

    stockProvider.dispose();
    plotProvider.dispose();
    await database.close();
  });
}
