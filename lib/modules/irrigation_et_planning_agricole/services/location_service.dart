// Localisation GPS - Module 6
//
// Sert à enregistrer la position d'une parcelle et à vérifier qu'un arrosage
// a bien été saisi sur place (distance entre la saisie et la parcelle).

import 'dart:math' as math;

import 'package:geolocator/geolocator.dart';

class GeoPoint {
  const GeoPoint(this.latitude, this.longitude);

  final double latitude;
  final double longitude;

  String get label => '${latitude.toStringAsFixed(5)}, ${longitude.toStringAsFixed(5)}';
}

class LocationResult {
  const LocationResult.success(GeoPoint this.point) : error = null;
  const LocationResult.failure(String this.error) : point = null;

  final GeoPoint? point;
  final String? error;

  bool get ok => point != null;
}

abstract class LocationService {
  Future<LocationResult> currentPosition();
}

class GeolocatorLocationService implements LocationService {
  @override
  Future<LocationResult> currentPosition() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return const LocationResult.failure('Le GPS est désactivé. Activez la localisation du téléphone.');
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied) {
        return const LocationResult.failure('Autorisation de localisation refusée.');
      }
      if (permission == LocationPermission.deniedForever) {
        return const LocationResult.failure(
          'Localisation bloquée. Autorisez-la dans les paramètres du téléphone.',
        );
      }
      final p = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 20),
      );
      return LocationResult.success(GeoPoint(p.latitude, p.longitude));
    } catch (_) {
      // Pas de signal (sous abri, etc.) : on tente la dernière position connue.
      try {
        final last = await Geolocator.getLastKnownPosition();
        if (last != null) return LocationResult.success(GeoPoint(last.latitude, last.longitude));
      } catch (_) {}
      return const LocationResult.failure('Position introuvable. Réessayez à découvert.');
    }
  }
}

/// Distance en mètres entre deux points (formule de haversine).
double distanceMeters(GeoPoint a, GeoPoint b) {
  const earthRadius = 6371000.0;
  double rad(double deg) => deg * math.pi / 180;
  final dLat = rad(b.latitude - a.latitude);
  final dLng = rad(b.longitude - a.longitude);
  final h = math.pow(math.sin(dLat / 2), 2) +
      math.cos(rad(a.latitude)) * math.cos(rad(b.latitude)) * math.pow(math.sin(dLng / 2), 2);
  return 2 * earthRadius * math.asin(math.sqrt(h.toDouble()));
}

String formatDistance(double meters) =>
    meters < 1000 ? '${meters.round()} m' : '${(meters / 1000).toStringAsFixed(1).replaceAll('.', ',')} km';
