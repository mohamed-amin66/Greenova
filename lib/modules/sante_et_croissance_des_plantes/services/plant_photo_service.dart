import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

class PlantPhotoService {
  PlantPhotoService({
    ImagePicker? picker,
    Future<XFile?> Function(ImageSource source)? imagePick,
    Future<Directory> Function()? applicationDocumentsDirectory,
  })  : _picker = picker ?? ImagePicker(),
        _imagePick = imagePick,
        _applicationDocumentsDirectory =
            applicationDocumentsDirectory ?? getApplicationDocumentsDirectory;

  final ImagePicker _picker;
  final Future<XFile?> Function(ImageSource source)? _imagePick;
  final Future<Directory> Function() _applicationDocumentsDirectory;

  Future<String?> pickFromGallery() => _pickAndStore(ImageSource.gallery);

  Future<String?> takePhoto() => _pickAndStore(ImageSource.camera);

  Future<void> removePrivateCopy(String path) async {
    final root = await _applicationDocumentsDirectory();
    final folder = p.join(root.path, 'greenova', 'photos');
    if (!p.equals(p.dirname(p.normalize(path)), folder)) return;
    final file = File(path);
    if (await file.exists()) await file.delete();
  }

  Future<String?> _pickAndStore(ImageSource source) async {
    final picked = _imagePick == null
        ? await _picker.pickImage(source: source)
        : await _imagePick!(source);
    if (picked == null) return null;

    final directory = await _applicationDocumentsDirectory();
    final photoDirectory =
        Directory(p.join(directory.path, 'greenova', 'photos'));
    if (!await photoDirectory.exists()) {
      await photoDirectory.create(recursive: true);
    }

    final extension = p.extension(picked.path);
    final fileName =
        '${const Uuid().v4()}${extension.isEmpty ? '.jpg' : extension}';
    final target = File(p.join(photoDirectory.path, fileName));
    try {
      await File(picked.path).copy(target.path);
    } catch (_) {
      if (await target.exists()) await target.delete();
      rethrow;
    }
    return target.path;
  }
}
