enum RescuerVerificationStatus {
  verifiedPublic,
  unverified,
  demonstration,
}

class RescuerContact {
  const RescuerContact({
    required this.id,
    required this.name,
    required this.organization,
    required this.area,
    required this.city,
    required this.phone,
    required this.latitude,
    required this.longitude,
    required this.verificationStatus,
    required this.serviceHours,
    required this.notes,
  });

  final String id;
  final String name;
  final String organization;
  final String area;
  final String city;
  final String phone;
  final double latitude;
  final double longitude;
  final RescuerVerificationStatus verificationStatus;
  final String serviceHours;
  final String notes;

  /// Negative safety test guarantee: fictional demo contacts are never contactable.
  bool get isContactable =>
      verificationStatus != RescuerVerificationStatus.demonstration &&
      phone.trim().isNotEmpty;

  bool get isAuthorized =>
      verificationStatus == RescuerVerificationStatus.verifiedPublic;

  String get badgeLabel {
    switch (verificationStatus) {
      case RescuerVerificationStatus.verifiedPublic:
        return 'Verified Public Helpline';
      case RescuerVerificationStatus.unverified:
        return 'Unverified — Confirm Locally';
      case RescuerVerificationStatus.demonstration:
        return 'DEMO ONLY (Contact Disabled)';
    }
  }
}
