import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:greenova/modules/sante_et_croissance_des_plantes/services/plant_disease_detection_service.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/services/plant_image_preprocessor.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/services/plant_tflite_session.dart';

class _FakeSession implements PlantInferenceSession {
  int closes = 0, runs = 0;
  Float32List output = Float32List(54)
    ..[46] = 0.8
    ..[44] = 0.15
    ..[2] = 0.05;
  @override
  Float32List run(Float32List input) {
    expect(input.length, 224 * 224 * 3);
    expect(input.take(3), [240, 35, 8]);
    runs++;
    return output;
  }

  @override
  void close() {
    closes++;
  }
}

class _MetadataBundle extends CachingAssetBundle {
  _MetadataBundle(this.eol);
  final String eol;

  @override
  Future<ByteData> load(String key) async {
    if (!key.endsWith('.json')) return rootBundle.load(key);
    final text = await rootBundle.loadString(key);
    return ByteData.sublistView(
      utf8.encode(text.replaceAll('\r\n', '\n').replaceAll('\n', eol)),
    );
  }
}

class _InvalidBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async => ByteData(5);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const pre = PlantImagePreprocessor();
  final image = img.Image(width: 32, height: 64)
    ..clear(img.ColorRgb8(240, 35, 8));
  final bytes = img.encodePng(image);
  final names = List.generate(54, (i) => 'test_$i');
  final info = List.generate(54,
      (i) => {'label': names[i], 'plant': 'test_crop', 'is_healthy': i == 46});
  final labels =
      PlantulusAssets.parseLabels(jsonEncode(names), jsonEncode(info));
  final model = (bytes: Uint8List(1), labels: labels);
  late _FakeSession session;
  late PlantDiseaseDetectionService service;
  int loads = 0;
  setUp(() {
    loads = 0;
    session = _FakeSession();
    service = PlantDiseaseDetectionService.withRuntime(
        minimumScore: .65,
        load: () async {
          loads++;
          return model;
        },
        open: (data) => session);
  });
  tearDown(() => service.dispose());

  test('rejects wrong shape, dtype or byte size before accessing native memory',
      () {
    void verify(List<int> shape, {int type = 1, int size = 216}) =>
        PlantTfliteSession.validateTensor(
            expected: const [1, 54], actual: shape, type: type, byteSize: size);
    verify([1, 54]);
    expect(() => verify([54, 1]), throwsFormatException);
    expect(() => verify([1, 54], type: 10), throwsFormatException);
    expect(() => verify([1, 54], size: 54), throwsFormatException);
    PlantTfliteSession.validateTensor(
        expected: PlantImagePreprocessor.shape,
        actual: const [1, 224, 224, 3],
        type: 1,
        byteSize: 602112);
    expect(
        () => PlantTfliteSession.validateTensor(
            expected: PlantImagePreprocessor.shape,
            actual: const [1, 3, 224, 224],
            type: 1,
            byteSize: 602112),
        throwsFormatException);
  });
  test('failed initialization can be retried without a leaked session',
      () async {
    var attempts = 0;
    final retry = PlantDiseaseDetectionService.withRuntime(
        minimumScore: .7,
        load: () {
          if (attempts++ == 0) throw StateError('test');
          return Future.value(model);
        },
        open: (_) => session);
    await expectLater(retry.initialize(), throwsStateError);
    await retry.initialize();
    retry.dispose();
    expect(attempts, 2);
    expect(session.closes, 1);
  });
  test('RGB float32 NHWC keeps 0..255 values', () {
    final input = pre.prepare(bytes);
    expect(input, isA<Float32List>());
    expect(input.length, 150528);
    expect(input.sublist(0, 3), [240, 35, 8]);
    expect(input.sublist(input.length - 3), [240, 35, 8]);
    expect(PlantImagePreprocessor.shape, [1, 224, 224, 3]);
  });
  test('centred square and second crop discard exactly 16 pixels per side', () {
    final source = img.Image(width: 320, height: 256);
    for (final p in source) {
      p
        ..r = p.x % 256
        ..g = p.y
        ..b = 255;
    }
    final input = pre.prepare(img.encodePng(source));
    expect(input.take(3), [48, 16, 255]);
    expect(input.sublist(input.length - 3), [15, 239, 255]);
  });
  test('JPEG EXIF orientation applied once', () {
    final source = img.Image(width: 256, height: 256);
    for (final p in source) {
      p.r = p.x < 128 ? 220 : 10;
      p.b = p.x < 128 ? 10 : 220;
    }
    source.exif.imageIfd.orientation = 6;
    final input = pre.prepare(img.encodeJpg(source, quality: 98));
    expect(input[0], greaterThan(200));
    expect(input[223 * 3], greaterThan(200));
    expect(input.last, greaterThan(200));
  });
  test('invalid, empty and transparent images never reach interpreter',
      () async {
    for (final invalid in [
      Uint8List(0),
      Uint8List.fromList([1, 2, 3]),
      img.encodePng(img.Image(width: 4, height: 4, numChannels: 4))
    ]) {
      await expectLater(service.predict(invalid), throwsFormatException);
    }
    expect(loads, 0);
    expect(session.runs, 0);
  });
  test('rejects altered assets and invalid flatbuffer identifier', () async {
    final actual = PlantDiseaseDetectionService(
        minimumScore: .6, bundle: _InvalidBundle());
    addTearDown(actual.dispose);
    await expectLater(actual.initialize(), throwsFormatException);
    expect(() => PlantTfliteSession.open(Uint8List(12)), throwsFormatException);
  });
  test('label order, count and uniqueness checked', () {
    expect(
        () => PlantulusAssets.parseLabels(
            jsonEncode(names.reversed.toList()), jsonEncode(info)),
        throwsFormatException);
    expect(
        () => PlantulusAssets.parseLabels('[]', '[]'), throwsFormatException);
    expect(
        () => PlantulusAssets.parseLabels(
            jsonEncode([...names.take(53), names.first]), jsonEncode(info)),
        throwsFormatException);
  });
  test('concurrent loads share a single interpreter, close is idempotent',
      () async {
    await Future.wait([service.initialize(), service.initialize()]);
    await service.initialize();
    expect(loads, 1);
    service.dispose();
    service.dispose();
    expect(session.closes, 1);
    await expectLater(service.initialize(), throwsStateError);
    await expectLater(service.predict(bytes), throwsStateError);
  });
  test('disposal while loading prevents a late native allocation', () async {
    final pending = Completer<PlantModel>();
    final delayed = PlantDiseaseDetectionService.withRuntime(
        minimumScore: .6,
        load: () => pending.future,
        open: (_) => fail('unexpected allocation'));
    final init = delayed.initialize();
    await Future<void>.delayed(Duration.zero);
    delayed.dispose();
    pending.complete(model);
    await expectLater(init, throwsStateError);
  });
  test('reports original scores and top three classes, without rescaling',
      () async {
    final result = await service.predict(bytes);
    expect(result.predictedClass, names[46]);
    expect(result.confidence, closeTo(.8, 1e-6));
    expect(result.crop, 'test_crop');
    expect(result.best.isHealthy, isTrue);
    expect(result.alternatives.map((s) => s.index), [44, 2]);
    expect(result.alternatives.first.score, closeTo(.15, 1e-6));
    expect(result.isUncertain, isFalse);
  });
  test('low score or unexpected crop yields uncertain result', () async {
    final wrong = await service.predict(bytes, expectedCrop: 'other');
    expect(wrong.isUncertain, isTrue);
    session.output = Float32List(54)
      ..[3] = .55
      ..[7] = .45;
    final result = await service.predict(bytes);
    expect(result.displayLabel, 'Résultat incertain');
    expect(result.crop, isNull);
  });
  test('invalid softmax results rejected', () async {
    for (final invalid in [
      Float32List(53),
      Float32List(54),
      Float32List(54)..[0] = double.nan,
      Float32List(54)
        ..[0] = 1.1
        ..[1] = -.1
    ]) {
      session.output = invalid;
      await expectLater(service.predict(bytes), throwsFormatException);
    }
  });
  test(
      'official model, preprocessing and ordered labels load from Flutter assets',
      () async {
    final bundle = await PlantulusAssets.load(rootBundle);
    expect(bundle.bytes.length, 11910620);
    expect(ascii.decode(bundle.bytes.sublist(4, 8)), 'TFL3');
    final spec = jsonDecode(
        await rootBundle.loadString('assets/models/preprocessing.json'));
    expect(spec['input_shape'], PlantImagePreprocessor.shape);
    expect(bundle.labels, hasLength(54));
    expect(bundle.labels[18].label, 'grape_black_rot');
    expect(bundle.labels[30].label, 'potato_early_blight');
    expect(bundle.labels[46].label, 'tomato_healthy');
    expect(bundle.labels[46].isHealthy, isTrue);
  });

  test('pinned metadata accepts LF and CRLF', () async {
    for (final eol in ['\n', '\r\n']) {
      final model = await PlantulusAssets.load(_MetadataBundle(eol));
      expect(model.labels, hasLength(54));
    }
  });

  test('pinned bundle and native interpreter smoke test', () async {
    final native = PlantDiseaseDetectionService(minimumScore: 1);
    addTearDown(native.dispose);
    await native.initialize();
    final output = await native.predict(bytes);
    expect(output.best.index, inInclusiveRange(0, 53));
    expect(output.alternatives, hasLength(2));
  },
      skip: const bool.fromEnvironment('PLANTULUS_NATIVE')
          ? false
          : 'Requires pinned model assets and native TFLite C library');
}
