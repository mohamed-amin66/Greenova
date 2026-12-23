
import 'dart:async';
import 'dart:math' as math;

import 'package:sensors_plus/sensors_plus.dart';
import 'package:uuid/uuid.dart';

import '../models/plot_models.dart';

class TerrainSensorService {
  static const double _stableRotationThreshold = 0.15;

  /// Measures phone inclination using the averaged gravity vector.
  ///
  /// Keep the phone still and place it against the terrain.
  /// The returned direction is relative to the phone axes,
  /// not a compass direction.
  Future<TerrainData> measureSlope({
    required String plotId,
    Duration duration = const Duration(seconds: 3),
  }) async {
    final measurements = <double>[];

    double sumX = 0;
    double sumY = 0;
    double sumZ = 0;
    int sampleCount = 0;

    double rotationSpeed = double.infinity;

    StreamSubscription<AccelerometerEvent>? accelerometerSubscription;
    StreamSubscription<GyroscopeEvent>? gyroscopeSubscription;

    final completer = Completer<void>();

    try {
      gyroscopeSubscription = gyroscopeEventStream().listen(
            (event) {
          rotationSpeed = math.sqrt(
            event.x * event.x +
                event.y * event.y +
                event.z * event.z,
          );
        },
        onError: (Object error) {
          if (!completer.isCompleted) {
            completer.completeError(
              StateError('Gyroscope unavailable: $error'),
            );
          }
        },
      );

      accelerometerSubscription = accelerometerEventStream().listen(
            (event) {
          // Ignore measurements while the phone is rotating.
          if (rotationSpeed > _stableRotationThreshold) return;

          final x = event.x;
          final y = event.y;
          final z = event.z;

          final magnitude = math.sqrt(
            x * x + y * y + z * z,
          );

          if (magnitude < 0.1) return;

          // Calculate an individual inclination sample.
          final horizontalMagnitude = math.sqrt(x * x + y * y);

          final angleRadians = math.atan2(
            horizontalMagnitude,
            z.abs(),
          );

          final angleDegrees = angleRadians * 180 / math.pi;

          measurements.add(angleDegrees);

          // Accumulate the gravity vector components.
          sumX += x;
          sumY += y;
          sumZ += z;
          sampleCount++;
        },
        onError: (Object error) {
          if (!completer.isCompleted) {
            completer.completeError(
              StateError('Accelerometer unavailable: $error'),
            );
          }
        },
      );

      final timer = Timer(duration, () {
        if (!completer.isCompleted) {
          completer.complete();
        }
      });

      try {
        await completer.future;
      } finally {
        timer.cancel();
      }

      if (sampleCount == 0) {
        throw StateError(
          'No stable sensor measurements. '
              'Keep the phone still and try again.',
        );
      }

      // Average the vector components before calculating the slope.
      final averageX = sumX / sampleCount;
      final averageY = sumY / sampleCount;
      final averageZ = sumZ / sampleCount;

      final averageHorizontalMagnitude = math.sqrt(
        averageX * averageX + averageY * averageY,
      );

      // Final inclination relative to the horizontal plane.
      final averageSlopeRadians = math.atan2(
        averageHorizontalMagnitude,
        averageZ.abs(),
      );

      final averageSlopeDegrees =
          averageSlopeRadians * 180 / math.pi;

      final direction = _getDirection(
        averageX,
        averageY,
      );

      return TerrainData(
        id: const Uuid().v4(),
        plotId: plotId,
        slope: averageSlopeDegrees,
        direction: direction,
        measurements: measurements,
        timestamp: DateTime.now(),
      );
    } finally {
      await accelerometerSubscription?.cancel();
      await gyroscopeSubscription?.cancel();
    }
  }

  String _getDirection(double x, double y) {
    if (x.abs() < 0.15 && y.abs() < 0.15) {
      return 'Flat';
    }

    if (x.abs() > y.abs()) {
      return x >= 0 ? 'X+' : 'X-';
    }

    return y >= 0 ? 'Y+' : 'Y-';
  }
}
