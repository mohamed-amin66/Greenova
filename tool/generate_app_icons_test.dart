// Génère les icônes de l'application à partir de GreenovaMarkPainter.
//
//   flutter test tool/generate_app_icons_test.dart
//
// Produit :
//  • Android : ic_launcher (ancien format), ic_launcher_round, ic_launcher_foreground
//    et ic_launcher_monochrome (icône adaptative + thème Android 13) pour chaque densité
//  • Web : favicon et icônes du manifeste (normales et « maskable »)
//  • assets/images/logo.png (1024 px, pour les présentations / le README)

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/shared/widgets/greenova_mark.dart';

Future<void> _render(String path, int px, CustomPainter painter, {Color? fill, bool circle = false}) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  final size = Size(px.toDouble(), px.toDouble());
  if (circle) {
    canvas.clipPath(Path()..addOval(Offset.zero & size));
  }
  if (fill != null) canvas.drawRect(Offset.zero & size, Paint()..color = fill);
  painter.paint(canvas, size);
  final image = await recorder.endRecording().toImage(px, px);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  final file = File(path)..createSync(recursive: true);
  file.writeAsBytesSync(bytes!.buffer.asUint8List());
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('générer les icônes', () async {
    // Icône adaptative : canevas 108 dp, zone sûre = cercle de 66 dp → marque à 0,6.
    const foregroundScale = 0.6;
    const densities = {'mdpi': 1.0, 'hdpi': 1.5, 'xhdpi': 2.0, 'xxhdpi': 3.0, 'xxxhdpi': 4.0};
    const res = 'android/app/src/main/res';

    for (final e in densities.entries) {
      final dir = '$res/mipmap-${e.key}';
      final legacy = (48 * e.value).round();
      final adaptive = (108 * e.value).round();
      await _render('$dir/ic_launcher.png', legacy, const GreenovaMarkPainter(background: true, scale: 0.78));
      await _render(
        '$dir/ic_launcher_round.png',
        legacy,
        const GreenovaMarkPainter(background: true, scale: 0.74, cornerRadius: 0.5),
        circle: true,
      );
      await _render('$dir/ic_launcher_foreground.png', adaptive, const GreenovaMarkPainter(scale: foregroundScale));
      await _render(
        '$dir/ic_launcher_monochrome.png',
        adaptive,
        const GreenovaMarkPainter(style: MarkStyle.monochrome, scale: foregroundScale),
      );
    }

    // Logo de l'écran de démarrage Android (centré sur fond vert forêt).
    for (final e in densities.entries) {
      await _render(
        '$res/drawable-${e.key}/launch_logo.png',
        (96 * e.value).round(),
        const GreenovaMarkPainter(scale: 0.98),
      );
    }

    // Web
    await _render('web/favicon.png', 64, const GreenovaMarkPainter(background: true, scale: 0.8));
    await _render('web/icons/Icon-192.png', 192, const GreenovaMarkPainter(background: true, scale: 0.78));
    await _render('web/icons/Icon-512.png', 512, const GreenovaMarkPainter(background: true, scale: 0.78));
    // « maskable » : plein cadre, marque dans la zone sûre (80 %).
    await _render('web/icons/Icon-maskable-192.png', 192,
        const GreenovaMarkPainter(background: true, cornerRadius: 0, scale: 0.62));
    await _render('web/icons/Icon-maskable-512.png', 512,
        const GreenovaMarkPainter(background: true, cornerRadius: 0, scale: 0.62));

    await _render('assets/images/logo.png', 1024, const GreenovaMarkPainter(background: true, scale: 0.78));
  });
}
