// Service de hachage du code PIN - Module 3

import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

/// Hache et vérifie le code PIN de secours.
///
/// Le PIN n'est jamais stocké en clair : on conserve « sel$empreinte »,
/// l'empreinte étant calculée avec PBKDF2-HMAC-SHA256.
class PinService {
  PinService({this.iterations = 10000, Random? random})
      : _random = random ?? Random.secure();

  static const int pinLength = 4;

  final int iterations;
  final Random _random;

  /// Vrai si [pin] contient exactement [pinLength] chiffres.
  static bool isValidFormat(String pin) =>
      RegExp('^[0-9]{$pinLength}\$').hasMatch(pin);

  /// Retourne la valeur à stocker pour [pin].
  String hash(String pin) {
    final salt = Uint8List.fromList(
      List<int>.generate(16, (_) => _random.nextInt(256)),
    );
    final digest = _pbkdf2(pin, salt);
    return '${base64Url.encode(salt)}\$${base64Url.encode(digest)}';
  }

  /// Vérifie [pin] contre une valeur produite par [hash].
  bool verify(String pin, String? stored) {
    if (stored == null) return false;
    final parts = stored.split(r'$');
    if (parts.length != 2) return false;
    try {
      final salt = base64Url.decode(parts[0]);
      final expected = base64Url.decode(parts[1]);
      final actual = _pbkdf2(pin, salt);
      return _constantTimeEquals(actual, expected);
    } on FormatException {
      return false;
    }
  }

  List<int> _pbkdf2(String pin, List<int> salt) {
    final hmac = Hmac(sha256, utf8.encode(pin));
    // Un seul bloc (32 octets) suffit pour SHA-256.
    var u = hmac.convert([...salt, 0, 0, 0, 1]).bytes;
    final result = List<int>.from(u);
    for (var i = 1; i < iterations; i++) {
      u = hmac.convert(u).bytes;
      for (var j = 0; j < result.length; j++) {
        result[j] ^= u[j];
      }
    }
    return result;
  }

  bool _constantTimeEquals(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a[i] ^ b[i];
    }
    return diff == 0;
  }
}
