import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter/foundation.dart' show compute;
import 'package:flutter/services.dart' show AssetBundle, rootBundle;

import '../models/plant_prediction_result.dart';
import 'plant_image_preprocessor.dart';
import 'plant_tflite_session.dart';

typedef PlantLabel = ({String label, String crop, bool isHealthy});
typedef PlantModel = ({Uint8List bytes, List<PlantLabel> labels});

/// Exact release audited at KumarjitC/plantulus-doctor.
class PlantulusAssets {
  static const revision = 'ee2cb607a33fefa85ccc567988c98fc605fa36bd';
  static const modelName = 'plantulus_doctor_fp16.tflite';

  static Future<PlantModel> load(AssetBundle bundle) async {
    Future<Uint8List> read(String name, String digest) async {
      final raw =
          Uint8List.sublistView(await bundle.load('assets/models/$name'));
      // Git can check out the pinned JSON metadata with Windows line endings.
      final bytes = name.endsWith('.json')
          ? utf8.encode(utf8.decode(raw).replaceAll('\r\n', '\n'))
          : raw;
      if (sha256.convert(bytes).toString() != digest) {
        throw FormatException(
            'Ressource incompatible avec Plantulus $revision ($name).');
      }
      return bytes;
    }

    // Pin the preprocessing contract alongside the weights and ordered labels.
    await read('preprocessing.json',
        'd3523c3ebdc78296573e292da7daf713fdd4eb9508395025c934ef40cbc77c52');
    final names = await read('classes.json',
        '234d239690b39a1af32e1c4e6a2a56fa2738183a7c888a494eaca188ece754e7');
    final info = await read('class_info.json',
        '65e408b9b5eb80ef97a81543eb532d29fcb87413f6e4ea5df8c8b4c9d6c30176');
    final labels = parseLabels(utf8.decode(names), utf8.decode(info));
    final bytes = await read(modelName,
        '3f9b1ef6e7bcc603c6844429ae4ac28607cbfb48fd7b1f856362c824a29a3e65');
    return (bytes: bytes, labels: labels);
  }

  static List<PlantLabel> parseLabels(String namesJson, String infoJson) {
    final names = jsonDecode(namesJson);
    final info = jsonDecode(infoJson);
    if (names is! List ||
        info is! List ||
        names.length != 54 ||
        info.length != 54 ||
        names.toSet().length != 54) {
      throw const FormatException('54 classes distinctes attendues.');
    }
    return List<PlantLabel>.generate(54, (i) {
      final label = names[i], item = info[i];
      if (label is! String ||
          label.trim().isEmpty ||
          item is! Map ||
          item['label'] != label ||
          item['plant'] is! String ||
          (item['plant'] as String).trim().isEmpty ||
          item['is_healthy'] is! bool) {
        throw FormatException('Classe incompatible à l’indice $i.');
      }
      return (
        label: label,
        crop: item['plant'] as String,
        isHealthy: item['is_healthy'] as bool
      );
    }, growable: false);
  }
}

/// One reusable local interpreter. Call dispose when leaving the diagnosis flow.
/// The score threshold must be chosen by the caller after field validation.
class PlantDiseaseDetectionService {
  PlantDiseaseDetectionService(
      {required this.minimumScore, AssetBundle? bundle})
      : _load = (() => PlantulusAssets.load(bundle ?? rootBundle)),
        _open = PlantTfliteSession.open {
    _validateThreshold();
  }
  PlantDiseaseDetectionService.withRuntime(
      {required this.minimumScore,
      required Future<PlantModel> Function() load,
      required PlantInferenceSession Function(Uint8List) open})
      : _load = load,
        _open = open {
    _validateThreshold();
  }

  final double minimumScore;
  final Future<PlantModel> Function() _load;
  final PlantInferenceSession Function(Uint8List) _open;
  PlantInferenceSession? _session;
  late final List<PlantLabel> _labels;
  Future<void>? _loading;
  bool _disposed = false;

  void _validateThreshold() {
    if (!minimumScore.isFinite || minimumScore <= 0 || minimumScore > 1) {
      throw ArgumentError.value(minimumScore, 'minimumScore');
    }
  }

  void _ensureActive() {
    if (_disposed) throw StateError('Service de détection fermé.');
  }

  Future<void> initialize() async {
    _ensureActive();
    if (_session != null) return;
    await (_loading ??= Future.microtask(_initialize));
    _ensureActive();
  }

  Future<void> _initialize() async {
    try {
      _ensureActive();
      final model = await _load();
      _ensureActive();
      if (model.labels.length != 54 || model.bytes.isEmpty) {
        throw const FormatException('Modèle ou classes invalides.');
      }
      final labels = List<PlantLabel>.unmodifiable(model.labels);
      _session = _open(model.bytes);
      _labels = labels;
    } finally {
      _loading = null;
    }
  }

  Future<PlantPredictionResult> predict(Uint8List encodedImage,
      {String? expectedCrop}) async {
    _ensureActive();
    if (encodedImage.isEmpty) throw const FormatException('Image vide.');
    final input =
        await compute(const PlantImagePreprocessor().prepare, encodedImage);
    await initialize();
    _ensureActive();
    final output = _session!.run(input);
    if (output.length != _labels.length) {
      throw const FormatException('Nombre de scores incorrect.');
    }
    return PlantPredictionResult.rank(
        List.generate(output.length, (i) {
          final label = _labels[i];
          return PlantClassScore(
              index: i,
              label: label.label,
              crop: label.crop,
              isHealthy: label.isHealthy,
              score: output[i]);
        }),
        minimumScore: minimumScore,
        expectedCrop: expectedCrop);
  }

  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _session?.close();
    _session = null;
  }
}
