import 'dart:io';

import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

/// Accès au matériel : caméra, GPS et microphone.
class HarvestHardware {
  final _recorder = AudioRecorder();

  Future<String> _newPath(String extension) async {
    final dir = await getApplicationDocumentsDirectory();
    return '${dir.path}/harvest_${DateTime.now().millisecondsSinceEpoch}.$extension';
  }

  Future<String?> takePhoto() async {
    final shot = await ImagePicker()
        .pickImage(source: ImageSource.camera, maxWidth: 1280);
    if (shot == null) return null;
    return (await File(shot.path).copy(await _newPath('jpg'))).path;
  }

  Future<Position?> currentPosition() async {
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever ||
        !await Geolocator.isLocationServiceEnabled()) {
      return null;
    }
    return Geolocator.getCurrentPosition();
  }

  /// Retourne false si le microphone est refusé.
  Future<bool> startRecording() async {
    if (!await _recorder.hasPermission()) return false;
    await _recorder.start(const RecordConfig(), path: await _newPath('m4a'));
    return true;
  }

  Future<String?> stopRecording() => _recorder.stop();

  void dispose() => _recorder.dispose();
}
