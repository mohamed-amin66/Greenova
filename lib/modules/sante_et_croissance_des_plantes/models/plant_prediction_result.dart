class PlantClassScore {
  const PlantClassScore(
      {required this.index,
      required this.label,
      required this.crop,
      required this.isHealthy,
      required this.score});
  final int index;
  final String label;
  final String crop;
  final bool isHealthy;

  /// Raw softmax score. Not a guarantee of agricultural accuracy.
  final double score;
}

class PlantPredictionResult {
  PlantPredictionResult._(this.best, this.alternatives, this.isUncertain);
  final PlantClassScore best;
  final List<PlantClassScore> alternatives;
  final bool isUncertain;
  String? get crop => isUncertain ? null : best.crop;
  String get predictedClass => best.label;
  double get confidence => best.score;
  String get displayLabel =>
      isUncertain ? 'Résultat incertain' : predictedClass;

  /// The caller supplies a decision threshold, not a calibrated probability.
  /// [expectedCrop] uses the model's plant names, e.g. Tomato, not a database ID.
  factory PlantPredictionResult.rank(List<PlantClassScore> scores,
      {required double minimumScore, String? expectedCrop}) {
    if (!minimumScore.isFinite || minimumScore <= 0 || minimumScore > 1) {
      throw ArgumentError.value(minimumScore, 'minimumScore');
    }
    if (scores.length != 54 ||
        scores.any((s) => !s.score.isFinite || s.score < 0 || s.score > 1) ||
        (scores.fold<double>(0, (total, s) => total + s.score) - 1).abs() >
            0.001) {
      throw const FormatException('Sortie softmax Plantulus invalide.');
    }
    final ranked = scores.toList()
      ..sort((a, b) {
        final order = b.score.compareTo(a.score);
        return order != 0 ? order : a.index.compareTo(b.index);
      });
    final first = ranked.first;
    final mismatch = expectedCrop != null &&
        first.crop.toLowerCase() != expectedCrop.trim().toLowerCase();
    return PlantPredictionResult._(
        first,
        List.unmodifiable(ranked.skip(1).take(2)),
        mismatch ||
            first.score < minimumScore ||
            first.score == ranked[1].score);
  }
}
