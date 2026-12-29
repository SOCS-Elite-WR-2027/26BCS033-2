import 'dart:math';

class GeoUtils {
  /// Computes approximate distance in kilometers using the Haversine formula.
  static double distanceKm(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const earthRadiusKm = 6371.0;
    final dLat = _toRadians(lat2 - lat1);
    final dLon = _toRadians(lon2 - lon1);
    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_toRadians(lat1)) *
            cos(_toRadians(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadiusKm * c;
  }

  static double _toRadians(double degrees) => degrees * pi / 180.0;
}

class ImageValidationResult {
  const ImageValidationResult({required this.isValid, this.errorMessage});
  final bool isValid;
  final String? errorMessage;
}

class ImageValidator {
  static const List<String> allowedExtensions = ['.jpg', '.jpeg', '.png', '.webp'];
  static const int maxBytes = 10 * 1024 * 1024; // 10 MB

  static ImageValidationResult validate({
    required String path,
    int? fileSizeBytes,
  }) {
    final trimmed = path.trim().toLowerCase();
    if (trimmed.isEmpty) {
      return const ImageValidationResult(
        isValid: false,
        errorMessage: 'No image selected. Please choose a valid photo.',
      );
    }
    final hasValidExt = allowedExtensions.any((ext) => trimmed.endsWith(ext));
    if (!hasValidExt) {
      return const ImageValidationResult(
        isValid: false,
        errorMessage: 'Unsupported image format. Use JPG, PNG, or WEBP.',
      );
    }
    if (fileSizeBytes != null && fileSizeBytes <= 0) {
      return const ImageValidationResult(
        isValid: false,
        errorMessage: 'The selected image file appears to be empty.',
      );
    }
    if (fileSizeBytes != null && fileSizeBytes > maxBytes) {
      return const ImageValidationResult(
        isValid: false,
        errorMessage: 'Image exceeds 10 MB limit. Please select a smaller photo.',
      );
    }
    return const ImageValidationResult(isValid: true);
  }
}
