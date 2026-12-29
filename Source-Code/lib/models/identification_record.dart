import 'snake_species.dart';

class IdentificationRecord {
  const IdentificationRecord({
    required this.id,
    required this.imagePath,
    required this.speciesId,
    required this.speciesName,
    required this.scientificName,
    required this.venomClassification,
    required this.confidencePercent,
    required this.uncertaintyNote,
    required this.isDemonstration,
    required this.notes,
    required this.createdAt,
  });

  final String id;
  final String imagePath;
  final String speciesId;
  final String speciesName;
  final String scientificName;
  final VenomClassification venomClassification;
  final int confidencePercent;
  final String uncertaintyNote;
  final bool isDemonstration;
  final String notes;
  final DateTime createdAt;

  /// Safety safeguard: never declare an encountered snake safe solely from photo.
  bool get declaresSafe => false;

  Map<String, dynamic> toJson() => {
        'id': id,
        'imagePath': imagePath,
        'speciesId': speciesId,
        'speciesName': speciesName,
        'scientificName': scientificName,
        'venomClassification': venomClassification.name,
        'confidencePercent': confidencePercent,
        'uncertaintyNote': uncertaintyNote,
        'isDemonstration': isDemonstration,
        'notes': notes,
        'createdAt': createdAt.toIso8601String(),
      };

  factory IdentificationRecord.fromJson(Map<String, dynamic> json) {
    return IdentificationRecord(
      id: json['id'] as String,
      imagePath: json['imagePath'] as String? ?? '',
      speciesId: json['speciesId'] as String? ?? 'unknown',
      speciesName: json['speciesName'] as String? ?? 'Uncertain',
      scientificName: json['scientificName'] as String? ?? 'Unknown',
      venomClassification: VenomClassification.values.firstWhere(
        (e) => e.name == json['venomClassification'],
        orElse: () => VenomClassification.uncertain,
      ),
      confidencePercent: json['confidencePercent'] as int? ?? 0,
      uncertaintyNote: json['uncertaintyNote'] as String? ??
          'Photos cannot definitively establish whether a snake is safe.',
      isDemonstration: json['isDemonstration'] as bool? ?? true,
      notes: json['notes'] as String? ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}
