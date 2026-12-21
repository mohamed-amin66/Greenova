// Stockage local hors ligne en fichiers JSON (réutilisable par tous les modules).
//
// Chaque module enregistre ses données dans un ou plusieurs documents nommés,
// placés dans le dossier privé de l'application sur le téléphone.

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

abstract class LocalJsonStore {
  /// Contenu brut du document [name], ou null s'il n'existe pas encore.
  Future<String?> read(String name);

  Future<void> write(String name, String content);

  Future<void> delete(String name);

  /// Fichiers sur mobile/desktop ; mémoire sur le web (aperçu navigateur).
  factory LocalJsonStore.platform() => kIsWeb ? MemoryJsonStore() : FileJsonStore();
}

/// Un fichier `<name>.json` par document, dans le dossier « documents » de l'app.
/// L'écriture passe par un fichier temporaire pour ne jamais laisser un JSON à moitié écrit.
class FileJsonStore implements LocalJsonStore {
  FileJsonStore({Future<Directory> Function()? directory})
      : _directory = directory ?? getApplicationDocumentsDirectory;

  final Future<Directory> Function() _directory;

  Future<File> _file(String name) async {
    final dir = await _directory();
    return File('${dir.path}${Platform.pathSeparator}greenova_$name.json');
  }

  @override
  Future<String?> read(String name) async {
    final file = await _file(name);
    if (!await file.exists()) return null;
    return file.readAsString();
  }

  @override
  Future<void> write(String name, String content) async {
    final file = await _file(name);
    final tmp = File('${file.path}.tmp');
    await tmp.writeAsString(content, flush: true);
    await tmp.rename(file.path);
  }

  @override
  Future<void> delete(String name) async {
    final file = await _file(name);
    if (await file.exists()) await file.delete();
  }
}

/// Stockage en mémoire (tests et aperçu web).
class MemoryJsonStore implements LocalJsonStore {
  final Map<String, String> documents = {};

  @override
  Future<String?> read(String name) async => documents[name];

  @override
  Future<void> write(String name, String content) async => documents[name] = content;

  @override
  Future<void> delete(String name) async => documents.remove(name);
}
