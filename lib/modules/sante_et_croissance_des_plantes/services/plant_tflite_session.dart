import 'dart:ffi';
import 'dart:io';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';

import 'plant_image_preprocessor.dart';

/// Single-input, single-output Float32 runner for Plantulus Doctor.
abstract interface class PlantInferenceSession {
  Float32List run(Float32List input);
  void close();
}

typedef _Handle = Pointer<Void>;
typedef _GetInt = Int32 Function(_Handle);
typedef _Tensor = _Handle Function(_Handle, Int32);

/// Bind to the public TensorFlow Lite C API. The native library must be
/// packaged for the target ABI. Never fetch it or the model at runtime.
final class PlantTfliteSession implements PlantInferenceSession {
  PlantTfliteSession._(this._lib);
  final DynamicLibrary _lib;
  Pointer<Uint8> _bytes = nullptr;
  _Handle _model = nullptr, _interpreter = nullptr;
  late final _deleteModel =
      _lib.lookupFunction<Void Function(_Handle), void Function(_Handle)>(
          'TfLiteModelDelete');
  late final _deleteInterpreter =
      _lib.lookupFunction<Void Function(_Handle), void Function(_Handle)>(
          'TfLiteInterpreterDelete');
  late final _getInput =
      _lib.lookupFunction<_Tensor, _Handle Function(_Handle, int)>(
          'TfLiteInterpreterGetInputTensor');
  late final _getOutput =
      _lib.lookupFunction<_Tensor, _Handle Function(_Handle, int)>(
          'TfLiteInterpreterGetOutputTensor');
  late final _data =
      _lib.lookupFunction<_Handle Function(_Handle), _Handle Function(_Handle)>(
          'TfLiteTensorData');
  late final _invoke = _lib.lookupFunction<_GetInt, int Function(_Handle)>(
      'TfLiteInterpreterInvoke');

  static PlantTfliteSession open(Uint8List model, {DynamicLibrary? library}) {
    if (model.length < 8 || String.fromCharCodes(model, 4, 8) != 'TFL3') {
      throw const FormatException('Modèle TensorFlow Lite invalide.');
    }
    // Google LiteRT's Android AAR exports the classic TFLite C API here.
    final lib = library ?? DynamicLibrary.open(_libraryName);
    final session = PlantTfliteSession._(lib);
    try {
      session._load(model);
      return session;
    } catch (_) {
      session.close();
      rethrow;
    }
  }

  static String get _libraryName {
    if (Platform.isAndroid) return 'libtensorflowlite_jni.so';
    if (Platform.isWindows) return 'tensorflowlite_c.dll';
    return 'libtensorflowlite_c.so';
  }

  String get runtimeVersion {
    final version = _lib.lookupFunction<Pointer<Utf8> Function(),
        Pointer<Utf8> Function()>('TfLiteVersion')();
    if (version == nullptr) throw StateError('Version TFLite indisponible.');
    return version.toDartString();
  }

  void _load(Uint8List model) {
    final create = _lib.lookupFunction<_Handle Function(_Handle, Size),
        _Handle Function(_Handle, int)>('TfLiteModelCreate');
    final interpreter = _lib.lookupFunction<_Handle Function(_Handle, _Handle),
        _Handle Function(_Handle, _Handle)>('TfLiteInterpreterCreate');
    final allocate = _lib.lookupFunction<_GetInt, int Function(_Handle)>(
        'TfLiteInterpreterAllocateTensors');
    final inputs = _lib.lookupFunction<_GetInt, int Function(_Handle)>(
        'TfLiteInterpreterGetInputTensorCount');
    final outputs = _lib.lookupFunction<_GetInt, int Function(_Handle)>(
        'TfLiteInterpreterGetOutputTensorCount');
    // Resolve destructors before acquiring native resources.
    _deleteModel;
    _deleteInterpreter;
    _bytes = malloc<Uint8>(model.length);
    _bytes.asTypedList(model.length).setAll(0, model);
    _model = create(_bytes.cast(), model.length);
    if (_model == nullptr) {
      throw const FormatException('Modèle TFLite illisible.');
    }
    _interpreter = interpreter(_model, nullptr);
    if (_interpreter == nullptr || allocate(_interpreter) != 0) {
      throw StateError('Initialisation TFLite impossible.');
    }
    if (inputs(_interpreter) != 1 || outputs(_interpreter) != 1) {
      throw const FormatException('Nombre de tenseurs inattendu.');
    }
    _check(_getInput(_interpreter, 0), PlantImagePreprocessor.shape);
    _check(_getOutput(_interpreter, 0), const [1, 54]);
  }

  void _check(_Handle tensor, List<int> shape) {
    final type =
        _lib.lookupFunction<_GetInt, int Function(_Handle)>('TfLiteTensorType');
    final rank = _lib
        .lookupFunction<_GetInt, int Function(_Handle)>('TfLiteTensorNumDims');
    final dim = _lib.lookupFunction<Int32 Function(_Handle, Int32),
        int Function(_Handle, int)>('TfLiteTensorDim');
    final size =
        _lib.lookupFunction<Size Function(_Handle), int Function(_Handle)>(
            'TfLiteTensorByteSize');
    if (tensor == nullptr || rank(tensor) != shape.length) {
      throw FormatException(
          'Tenseur manquant ou dimensions incompatibles avec $shape.');
    }
    validateTensor(
        expected: shape,
        actual: List.generate(shape.length, (i) => dim(tensor, i)),
        type: type(tensor),
        byteSize: size(tensor));
  }

  static void validateTensor(
      {required List<int> expected,
      required List<int> actual,
      required int type,
      required int byteSize}) {
    // kTfLiteFloat32 = 1. FP16 refers to weight storage.
    final shape = expected;
    if (type != 1 ||
        actual.length != shape.length ||
        shape.asMap().entries.any((e) => actual[e.key] != e.value) ||
        byteSize != shape.reduce((a, b) => a * b) * sizeOf<Float>()) {
      throw FormatException('Tenseur incompatible. Float32 $shape attendu.');
    }
  }

  @override
  Float32List run(Float32List input) {
    if (_interpreter == nullptr) throw StateError('Session fermée.');
    if (input.length != PlantImagePreprocessor.elements) {
      throw ArgumentError('Taille RGB invalide.');
    }
    final target = _data(_getInput(_interpreter, 0));
    if (target == nullptr) throw StateError('Entrée indisponible.');
    target.cast<Float>().asTypedList(input.length).setAll(0, input);
    if (_invoke(_interpreter) != 0) {
      throw StateError('Échec de l’inférence TFLite.');
    }
    final tensor = _getOutput(_interpreter, 0);
    _check(tensor, const [1, 54]);
    final result = _data(tensor);
    if (result == nullptr) throw StateError('Sortie indisponible.');
    return Float32List.fromList(result.cast<Float>().asTypedList(54));
  }

  @override
  void close() {
    if (_interpreter != nullptr) {
      _deleteInterpreter(_interpreter);
      _interpreter = nullptr;
    }
    if (_model != nullptr) {
      _deleteModel(_model);
      _model = nullptr;
    }
    if (_bytes != nullptr) {
      malloc.free(_bytes);
      _bytes = nullptr;
    }
  }
}
