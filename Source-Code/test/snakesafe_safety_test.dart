import 'package:flutter_test/flutter_test.dart';
import 'package:snakesafe/data/indian_snakes_data.dart';
import 'package:snakesafe/data/rescuers_data.dart';
import 'package:snakesafe/models/rescuer_contact.dart';
import 'package:snakesafe/models/snake_species.dart';
import 'package:snakesafe/providers/app_state.dart';
import 'package:snakesafe/utils/geo_and_validation.dart';

void main() {
  group('Offline Indian Snake Encyclopedia', () {
    test('contains at least 15 verified Indian snake species with references', () {
      expect(kIndianSnakeSpecies.length, greaterThanOrEqualTo(15));
      for (final sp in kIndianSnakeSpecies) {
        expect(sp.commonName.trim(), isNotEmpty);
        expect(sp.scientificName.trim(), isNotEmpty);
        expect(sp.sourceReference.trim(), isNotEmpty);
        expect(sp.safetyInstructions, isNotEmpty);
      }
    });
  });

  group('Mandatory Negative Safety Tests', () {
    test('fictional demonstration rescuers are never contactable or authorized', () {
      final demoEntries = kInitialRescuers
          .where((r) => r.verificationStatus == RescuerVerificationStatus.demonstration)
          .toList();
      expect(demoEntries, isNotEmpty);
      for (final r in demoEntries) {
        expect(r.isContactable, isFalse);
        expect(r.isAuthorized, isFalse);
      }
    });

    test('unverified rescuers are never falsely labelled authorized', () {
      const unverified = RescuerContact(
        id: 'u1',
        name: 'Unverified Contact',
        organization: 'Unknown',
        area: 'Local',
        city: 'City',
        phone: '9999999999',
        latitude: 11.0,
        longitude: 77.0,
        verificationStatus: RescuerVerificationStatus.unverified,
        serviceHours: 'Unknown',
        notes: 'Test entry',
      );
      expect(unverified.isAuthorized, isFalse);
    });

    test('demonstration identification never claims verified or safe result', () async {
      final state = AppState();
      final record = await state.runDemoIdentification(
        imagePath: 'sample.jpg',
        hintTrait: 'unknown blurry photo',
      );
      expect(record.isDemonstration, isTrue);
      expect(record.declaresSafe, isFalse);
      expect(record.venomClassification, VenomClassification.uncertain);
      expect(record.uncertaintyNote.toLowerCase(), contains('demonstration'));
    });

    test('location coordinates are not stored without explicit consent', () {
      final state = AppState();
      expect(state.locationConsent, isFalse);
      state.setApproximateLocation(lat: 11.0168, lon: 76.9558, label: 'Coimbatore');
      expect(state.userLat, isNull);
      expect(state.userLon, isNull);
    });
  });

  group('Image Validation & Geo Utilities', () {
    test('rejects invalid extensions and oversized images', () {
      expect(ImageValidator.validate(path: '').isValid, isFalse);
      expect(ImageValidator.validate(path: 'snake.txt').isValid, isFalse);
      expect(
        ImageValidator.validate(path: 'snake.jpg', fileSizeBytes: 20 * 1024 * 1024).isValid,
        isFalse,
      );
      expect(
        ImageValidator.validate(path: 'snake.jpg', fileSizeBytes: 1024).isValid,
        isTrue,
      );
    });

    test('computes approximate distance between Chennai and Coimbatore', () {
      final km = GeoUtils.distanceKm(13.0827, 80.2707, 11.0168, 76.9558);
      expect(km, greaterThan(400));
      expect(km, lessThan(450));
    });
  });
}
