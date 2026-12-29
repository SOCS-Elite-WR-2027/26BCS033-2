class EncounterReport {
  const EncounterReport({
    required this.id,
    required this.dateIso,
    required this.timeLabel,
    required this.approximateLocation,
    required this.description,
    required this.possibleSpecies,
    required this.resolution,
    this.imagePath,
  });

  final String id;
  final String dateIso;
  final String timeLabel;
  final String approximateLocation;
  final String description;
  final String possibleSpecies;
  final String resolution;
  final String? imagePath;

  Map<String, dynamic> toJson() => {
        'id': id,
        'dateIso': dateIso,
        'timeLabel': timeLabel,
        'approximateLocation': approximateLocation,
        'description': description,
        'possibleSpecies': possibleSpecies,
        'resolution': resolution,
        'imagePath': imagePath,
      };

  factory EncounterReport.fromJson(Map<String, dynamic> json) {
    return EncounterReport(
      id: json['id'] as String,
      dateIso: json['dateIso'] as String? ?? '',
      timeLabel: json['timeLabel'] as String? ?? '',
      approximateLocation: json['approximateLocation'] as String? ?? '',
      description: json['description'] as String? ?? '',
      possibleSpecies: json['possibleSpecies'] as String? ?? 'Unknown',
      resolution: json['resolution'] as String? ?? 'Maintained safe distance',
      imagePath: json['imagePath'] as String?,
    );
  }
}
