// Android-only Flutter entry point for a debug build, separate from main.dart.
// Supply the public PlantVillage JPEGs in the app cache under plantulus-probe/.
// Test fixtures and results are never written to the Greenova database.
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/models/plant_prediction_result.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/services/plant_disease_detection_service.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/services/plant_image_preprocessor.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/services/plant_tflite_session.dart';

const _samples = {
  'Tomato___healthy': 46,
  'Potato___Early_blight': 30,
  'Grape___Black_rot': 18,
};

void _report(Map<String, Object> data) {
  debugPrint('GREENOVA_PROBE ${jsonEncode(data)}');
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    if (!Platform.isAndroid) throw UnsupportedError('Android only');
    final model = await PlantulusAssets.load(rootBundle);
    final dir = await getTemporaryDirectory();
    final lib = DynamicLibrary.open('libtensorflowlite_jni.so');
    final version = lib.lookupFunction<Pointer<Uint8> Function(),
        Pointer<Uint8> Function()>('TfLiteVersion')();
    if (version == nullptr) throw StateError('Missing version');
    final versionBytes = <int>[];
    for (int i = 0; i < 64 && version[i] != 0; i++) {
      versionBytes.add(version[i]);
    }
    final session = PlantTfliteSession.open(model.bytes, library: lib);
    _report({
      'runtime': ascii.decode(versionBytes),
      'abi': Abi.current().toString(),
      'classes': model.labels.length
    });
    late Float32List input;
    try {
      for (final item in _samples.entries) {
        final bytes = await File('${dir.path}/plantulus-probe/${item.key}.jpg')
            .readAsBytes();
        input = const PlantImagePreprocessor().prepare(bytes);
        final times = <int>[];
        late Float32List output;
        for (var i = 0; i < 6; i++) {
          final timer = Stopwatch()..start();
          output = session.run(input);
          timer.stop();
          times.add(timer.elapsedMicroseconds);
        }
        final warm = times.skip(1).toList()..sort();
        final ranked = PlantPredictionResult.rank(
            List.generate(output.length, (i) {
              final label = model.labels[i];
              return PlantClassScore(
                  index: i,
                  label: label.label,
                  crop: label.crop,
                  isHealthy: label.isHealthy,
                  score: output[i]);
            }),
            minimumScore: 1);
        _report({
          'sample': item.key,
          'expected': item.value,
          'firstUs': times.first,
          'medianWarmUs': warm[2],
          'sum': output.reduce((a, b) => a + b),
          'top': [
            for (final s in [ranked.best, ...ranked.alternatives])
              [s.index, s.label, s.score]
          ]
        });
      }
    } finally {
      session.close();
    }
    try {
      session.run(input);
      throw Exception('Interpreter still usable');
    } on StateError {
      _report({'closed': true});
    }
    final service = PlantDiseaseDetectionService(minimumScore: 1);
    try {
      final first =
          await File('${dir.path}/plantulus-probe/${_samples.keys.first}.jpg')
              .readAsBytes();
      final result = await service.predict(first);
      _report(
          {'serviceTop': result.predictedClass, 'score': result.confidence});
    } finally {
      service.dispose();
    }
    _report({'complete': true});
  } catch (error, stack) {
    _report({'error': error.toString()});
    debugPrintStack(stackTrace: stack);
    rethrow;
  }
}
