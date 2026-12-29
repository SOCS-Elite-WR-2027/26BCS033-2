enum VenomClassification {
  venomousHigh,
  mildlyVenomous,
  nonVenomous,
  uncertain,
}

extension VenomClassificationExt on VenomClassification {
  String get label {
    switch (this) {
      case VenomClassification.venomousHigh:
        return 'Venomous — High Risk';
      case VenomClassification.mildlyVenomous:
        return 'Mildly Venomous — Caution';
      case VenomClassification.nonVenomous:
        return 'Non-Venomous (Never Handle)';
      case VenomClassification.uncertain:
        return 'Uncertain — Treat as Potentially Venomous';
    }
  }

  String get shortLabel {
    switch (this) {
      case VenomClassification.venomousHigh:
        return 'VENOMOUS';
      case VenomClassification.mildlyVenomous:
        return 'MILDLY VENOMOUS';
      case VenomClassification.nonVenomous:
        return 'NON-VENOMOUS';
      case VenomClassification.uncertain:
        return 'UNCERTAIN';
    }
  }
}

class SnakeSpecies {
  const SnakeSpecies({
    required this.id,
    required this.commonName,
    required this.tamilName,
    required this.scientificName,
    required this.venomClassification,
    required this.habitat,
    required this.distribution,
    required this.identifyingTraits,
    required this.safetyInstructions,
    required this.educationalInfo,
    required this.sourceReference,
  });

  final String id;
  final String commonName;
  final String tamilName;
  final String scientificName;
  final VenomClassification venomClassification;
  final String habitat;
  final String distribution;
  final List<String> identifyingTraits;
  final List<String> safetyInstructions;
  final String educationalInfo;
  final String sourceReference;

  bool get isPotentiallyDangerous =>
      venomClassification != VenomClassification.nonVenomous;
}
