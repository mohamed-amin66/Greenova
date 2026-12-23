
import 'dart:math' as math;

import '../models/plot_models.dart';

class PlotCalculationService {
  static const double _earthRadiusMeters = 6371000.0;

  /// Calculates the approximate area of a parcel from GPS boundary points.
  ///
  /// Uses a local projection and the shoelace formula.
  /// At least 3 points are required.
  /// Returns the area in hectares.
  static double calculateAreaInHectares(List<GPSPoint> points) {
    if (points.length < 3) {
      throw ArgumentError(
        'At least 3 GPS points are required to calculate parcel area.',
      );
    }

    for (final point in points) {
      if (!point.latitude.isFinite ||
          !point.longitude.isFinite ||
          point.latitude < -90 ||
          point.latitude > 90 ||
          point.longitude < -180 ||
          point.longitude > 180) {
        throw ArgumentError('One or more GPS coordinates are invalid.');
      }
    }

    final averageLatitude =
        points.map((point) => point.latitude).reduce((a, b) => a + b) /
            points.length;

    final latitudeRadians = _degreesToRadians(averageLatitude);
    final projectedPoints = points.map((point) {
      final x = _earthRadiusMeters *
          _degreesToRadians(point.longitude) *
          math.cos(latitudeRadians);

      final y = _earthRadiusMeters * _degreesToRadians(point.latitude);

      return (x: x, y: y);
    }).toList();

    double twiceArea = 0;

    for (var i = 0; i < projectedPoints.length; i++) {
      final current = projectedPoints[i];
      final next = projectedPoints[(i + 1) % projectedPoints.length];

      twiceArea += current.x * next.y - next.x * current.y;
    }

    final areaInSquareMeters = twiceArea.abs() / 2;

    return areaInSquareMeters / 10000;
  }

  static double _degreesToRadians(double degrees) {
    return degrees * math.pi / 180;
  }
}
