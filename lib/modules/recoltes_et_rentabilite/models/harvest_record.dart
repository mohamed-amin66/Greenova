class HarvestRecord {
  HarvestRecord({
    required this.plot,
    required this.crop,
    required this.date,
    required this.kg,
    required this.revenue,
    required this.expense,
    this.photo,
    this.audio,
    this.latitude,
    this.longitude,
  });

  factory HarvestRecord.fromJson(Map<String, dynamic> j) => HarvestRecord(
        plot: j['plot'] as String,
        crop: j['crop'] as String,
        date: DateTime.parse(j['date'] as String),
        kg: (j['kg'] as num).toDouble(),
        revenue: (j['revenue'] as num).toDouble(),
        expense: (j['expense'] as num).toDouble(),
        photo: j['photo'] as String?,
        audio: j['audio'] as String?,
        latitude: (j['latitude'] as num?)?.toDouble(),
        longitude: (j['longitude'] as num?)?.toDouble(),
      );

  final String plot, crop;
  final DateTime date;
  final double kg, revenue, expense;
  final String? photo, audio;
  final double? latitude, longitude;

  double get profit => revenue - expense;

  Map<String, dynamic> toJson() => {
        'plot': plot,
        'crop': crop,
        'date': date.toIso8601String(),
        'kg': kg,
        'revenue': revenue,
        'expense': expense,
        'photo': photo,
        'audio': audio,
        'latitude': latitude,
        'longitude': longitude,
      };
}
