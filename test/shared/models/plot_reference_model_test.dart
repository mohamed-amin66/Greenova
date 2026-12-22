import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/shared/models/plot_reference_model.dart';

void main() {
  group('PlotReference', () {
    test('creates a plot reference with all fields', () {
      final createdAt = DateTime.utc(2026, 12, 19, 14);

      final plot = PlotReference(
        id: 'plot-1',
        name: 'Parcelle Nord',
        latitude: 36.8065,
        longitude: 10.1815,
        areaInHectares: 2.75,
        cropId: 'crop-tomato',
        createdAt: createdAt,
      );

      expect(plot.id, 'plot-1');
      expect(plot.name, 'Parcelle Nord');
      expect(plot.latitude, 36.8065);
      expect(plot.longitude, 10.1815);
      expect(plot.areaInHectares, 2.75);
      expect(plot.cropId, 'crop-tomato');
      expect(plot.createdAt, createdAt);
    });

    test('allows a plot reference without a crop', () {
      final plot = PlotReference(
        id: 'plot-2',
        name: 'Parcelle Sud',
        latitude: 35.8256,
        longitude: 10.63699,
        areaInHectares: 1.2,
        createdAt: DateTime.utc(2026, 12, 19),
      );

      expect(plot.cropId, isNull);
    });

    test('empty creates default values', () {
      final plot = PlotReference.empty();

      expect(plot.id, isEmpty);
      expect(plot.name, isEmpty);
      expect(plot.latitude, 0);
      expect(plot.longitude, 0);
      expect(plot.areaInHectares, 0);
      expect(plot.cropId, isNull);
      expect(plot.createdAt, isA<DateTime>());
    });
  });
}
