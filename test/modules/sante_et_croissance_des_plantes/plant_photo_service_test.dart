import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/modules/sante_et_croissance_des_plantes/services/plant_photo_service.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  test('copies a picked photo into application photo storage', () async {
    final root = await Directory.systemTemp.createTemp('greenova_photo_test');
    final source = File('${root.path}/source.jpg');
    await source.writeAsBytes([1, 2, 3]);

    final service = PlantPhotoService(
      imagePick: (_) async => XFile(source.path),
      applicationDocumentsDirectory: () async => root,
    );

    final storedPath = await service.pickFromGallery();

    expect(storedPath, isNotNull);
    expect(File(storedPath!).existsSync(), isTrue);
    expect(
      await File(storedPath).readAsBytes(),
      [1, 2, 3],
    );
    await root.delete(recursive: true);
  });

  test('returns null when selection is cancelled', () async {
    final root = await Directory.systemTemp.createTemp('greenova_photo_test');
    final service = PlantPhotoService(
      imagePick: (_) async => null,
      applicationDocumentsDirectory: () async => root,
    );

    expect(await service.takePhoto(), isNull);
    await root.delete(recursive: true);
  });
}
