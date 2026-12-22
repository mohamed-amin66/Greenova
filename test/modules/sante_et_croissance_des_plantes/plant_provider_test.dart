import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/models/plant_models.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/providers/plant_provider.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/repositories/plant_repository.dart';

void main() {
  late FakePlantRepository repository;
  late PlantProvider provider;

  setUp(() {
    repository = FakePlantRepository();
    provider = PlantProvider(repository);
  });

  tearDown(() {
    provider.dispose();
  });

  test('1 construction', () {
    expect(provider, isA<PlantProvider>());
  });

  test('2 loads all plants', () async {
    repository.plants = [testPlant('1')];
    await provider.loadAllPlants();
    expect(provider.plants.map((plant) => plant.id), ['1']);
  });

  test('3 loading empty', () async {
    repository.plants = [];
    await provider.loadAllPlants();
    expect(provider.plants, isEmpty);
  });

  test('4 load error', () async {
    repository.getAllError = Exception('failure');
    await provider.loadAllPlants();
    expect(provider.error, contains('failure'));
  });

  test('5 loading transitions', () async {
    final completer = Completer<List<Plant>>();
    repository.getAllCompleter = completer;
    final future = provider.loadAllPlants();
    expect(provider.isLoading, isTrue);
    completer.complete([]);
    await future;
    expect(provider.isLoading, isFalse);
  });

  test('6 notifications', () async {
    var notifications = 0;
    provider.addListener(() => notifications++);
    await provider.loadAllPlants();
    expect(notifications, greaterThan(0));
  });

  test('7 clearError', () async {
    repository.getAllError = Exception('failure');
    await provider.loadAllPlants();
    provider.clearError();
    expect(provider.error, isNull);
  });

  test('8 loads plant by id', () async {
    repository.plants = [testPlant('1')];
    repository.observations = [testObservation('1', '1')];
    await provider.loadPlantById('1');
    expect(provider.selectedPlant?.id, '1');
  });

  test('9 missing id', () async {
    repository.plants = [];
    await provider.loadPlantById('missing');
    expect(provider.selectedPlant, isNull);
  });

  test('10 cleans old selection', () async {
    repository.plants = [testPlant('1')];
    await provider.loadPlantById('1');
    repository.plants = [];
    await provider.loadPlantById('missing');
    expect(provider.selectedPlant, isNull);
    expect(provider.observations, isEmpty);
  });

  test('11 loads observations', () async {
    repository.plants = [testPlant('1')];
    repository.observations = [testObservation('1', '1')];
    await provider.loadPlantById('1');
    expect(provider.observations, hasLength(1));
  });

  test('12 loads by plot', () async {
    repository.plants = [testPlant('1', plotId: 'plot-1')];
    await provider.loadPlantsByPlotId('plot-1');
    expect(provider.plants, hasLength(1));
  });

  test('13 create success', () async {
    repository.createdId = 'created';
    expect(await provider.createPlant(testPlant('')), isTrue);
  });

  test('14 create result is reloaded', () async {
    repository.createdId = 'created';
    await provider.createPlant(testPlant(''));
    expect(provider.plants.single.id, 'created');
  });

  test('15 create failure', () async {
    repository.createError = Exception('create');
    expect(await provider.createPlant(testPlant('')), isFalse);
  });

  test('16 update success', () async {
    repository.plants = [testPlant('1')];
    expect(await provider.updatePlant(testPlant('1', healthStatus: 'treated')),
        isTrue);
  });

  test('17 update failure', () async {
    repository.updateError = Exception('update');
    expect(await provider.updatePlant(testPlant('1')), isFalse);
  });

  test('18 delete success', () async {
    repository.plants = [testPlant('1')];
    expect(await provider.deletePlant('1'), isTrue);
  });

  test('19 delete cleans selection', () async {
    repository.plants = [testPlant('1')];
    await provider.loadPlantById('1');
    await provider.deletePlant('1');
    expect(provider.selectedPlant, isNull);
    expect(provider.observations, isEmpty);
  });

  test('20 delete failure', () async {
    repository.deleteError = Exception('delete');
    expect(await provider.deletePlant('1'), isFalse);
  });

  test('21 observation success', () async {
    repository.plants = [testPlant('1')];
    await provider.loadPlantById('1');
    expect(await provider.addObservation(testObservation('1', '1')), isTrue);
  });

  test('22 observation failure', () async {
    repository.addObservationError = Exception('observation');
    expect(await provider.addObservation(testObservation('1', '1')), isFalse);
  });

  test('23 unsupported diseases', () async {
    repository.addObservationError =
        UnsupportedError('Observation.diseases persistence deferred');
    expect(
      await provider.addObservation(testObservation('1', '1', ['rust'])),
      isFalse,
    );
    expect(provider.error, contains('UnsupportedError'));
  });

  test('24 concurrent loads ignore older result', () async {
    final first = Completer<List<Plant>>();
    final second = Completer<List<Plant>>();
    repository.getAllCompleters = [first, second];
    final firstFuture = provider.loadAllPlants();
    final secondFuture = provider.loadAllPlants();
    second.complete([testPlant('2')]);
    await secondFuture;
    first.complete([testPlant('1')]);
    await firstFuture;
    expect(provider.plants.single.id, '2');
  });

  test('25 loading stays correct concurrently', () async {
    final first = Completer<List<Plant>>();
    final second = Completer<List<Plant>>();
    repository.getAllCompleters = [first, second];
    final firstFuture = provider.loadAllPlants();
    final secondFuture = provider.loadAllPlants();
    second.complete([]);
    await secondFuture;
    expect(provider.isLoading, isTrue);
    first.complete([]);
    await firstFuture;
    expect(provider.isLoading, isFalse);
  });

  test('26 clearSelection', () async {
    repository.plants = [testPlant('1')];
    await provider.loadPlantById('1');
    provider.clearSelection();
    expect(provider.selectedPlant, isNull);
  });

  test('27 clearError public', () async {
    repository.getAllError = Exception('failure');
    await provider.loadAllPlants();
    provider.clearError();
    expect(provider.error, isNull);
  });

  test('28 dispose protection', () {
    var notifications = 0;
    provider.addListener(() => notifications++);
    provider.dispose();
    expect(notifications, 0);
    provider = PlantProvider(repository);
  });
}

class FakePlantRepository implements PlantRepository {
  List<Plant> plants = [];
  List<Observation> observations = [];
  Object? getAllError;
  Object? createError;
  Object? updateError;
  Object? deleteError;
  Object? addObservationError;
  String createdId = 'created';
  Completer<List<Plant>>? getAllCompleter;
  List<Completer<List<Plant>>> getAllCompleters = [];
  int getAllCalls = 0;

  @override
  Future<List<Plant>> getAll() async {
    getAllCalls++;
    if (getAllError != null) throw getAllError!;
    if (getAllCompleters.isNotEmpty) {
      return getAllCompleters[getAllCalls - 1].future;
    }
    if (getAllCompleter != null) return getAllCompleter!.future;
    return List<Plant>.from(plants);
  }

  @override
  Future<Plant?> getById(String id) async =>
      plants.where((plant) => plant.id == id).isEmpty
          ? null
          : plants.firstWhere((plant) => plant.id == id);

  @override
  Future<List<Plant>> getByPlotId(String plotId) async =>
      plants.where((plant) => plant.plotId == plotId).toList();

  @override
  Future<List<Plant>> getByCropId(String cropId) async =>
      plants.where((plant) => plant.cropId == cropId).toList();

  @override
  Future<String> create(Plant item) async {
    if (createError != null) throw createError!;
    plants.add(item.copyWith(id: createdId));
    return createdId;
  }

  @override
  Future<void> update(Plant item) async {
    if (updateError != null) throw updateError!;
    final index = plants.indexWhere((plant) => plant.id == item.id);
    if (index >= 0) plants[index] = item;
  }

  @override
  Future<void> delete(String id) async {
    if (deleteError != null) throw deleteError!;
    plants.removeWhere((plant) => plant.id == id);
  }

  @override
  Future<void> deleteAll() async => plants.clear();

  @override
  Future<int> count() async => plants.length;

  @override
  Future<List<Observation>> getObservationsByPlantId(String plantId) async =>
      observations.where((observation) => observation.plantId == plantId).toList();

  @override
  Future<String> addObservation(Observation observation) async {
    if (addObservationError != null) throw addObservationError!;
    observations.add(observation);
    return observation.id;
  }

  @override
  Future<void> deleteObservation(String id) async =>
      observations.removeWhere((observation) => observation.id == id);

  @override
  String generateId() => 'generated';

  @override
  DateTime getCurrentTimestamp() => DateTime.now();
}

Plant testPlant(
  String id, {
  String plotId = 'plot-1',
  String healthStatus = 'healthy',
}) {
  final now = DateTime.utc(2026);
  return Plant(
    id: id,
    cropId: 'crop-1',
    plotId: plotId,
    plantedDate: now,
    healthStatus: healthStatus,
    notes: '',
    createdAt: now,
    updatedAt: now,
  );
}

Observation testObservation(
  String id,
  String plantId, [
  List<String> diseases = const [],
]) {
  final now = DateTime.utc(2026);
  return Observation(
    id: id,
    plantId: plantId,
    date: now,
    photoPath: '',
    symptoms: '',
    treatment: '',
    diseases: diseases,
    notes: '',
    createdAt: now,
  );
}
