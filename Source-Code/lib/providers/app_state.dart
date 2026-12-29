import 'package:flutter/material.dart';
import '../data/indian_snakes_data.dart';
import '../data/rescuers_data.dart';
import '../models/encounter_report.dart';
import '../models/identification_record.dart';
import '../models/rescuer_contact.dart';
import '../models/snake_species.dart';
import '../services/storage_service.dart';

class AppState extends ChangeNotifier {
  AppState({StorageService? storage}) : _storage = storage ?? StorageService();

  final StorageService _storage;

  bool _initialized = false;
  bool get initialized => _initialized;

  ThemeMode _themeMode = ThemeMode.system;
  ThemeMode get themeMode => _themeMode;

  String _languageCode = 'en';
  String get languageCode => _languageCode;

  bool _locationConsent = false;
  bool get locationConsent => _locationConsent;

  double? _userLat;
  double? _userLon;
  double? get userLat => _userLat;
  double? get userLon => _userLon;
  String _manualLocationLabel = '';
  String get manualLocationLabel => _manualLocationLabel;

  List<IdentificationRecord> _history = [];
  List<IdentificationRecord> get history => List.unmodifiable(_history);

  List<EncounterReport> _reports = [];
  List<EncounterReport> get reports => List.unmodifiable(_reports);

  Set<String> _bookmarkedSpeciesIds = {};
  Set<String> get bookmarkedSpeciesIds => Set.unmodifiable(_bookmarkedSpeciesIds);

  Set<String> _savedRescuerIds = {};
  Set<String> get savedRescuerIds => Set.unmodifiable(_savedRescuerIds);

  List<SnakeSpecies> get speciesCatalog => kIndianSnakeSpecies;
  List<RescuerContact> get rescuers => kInitialRescuers;

  Future<void> init() async {
    try {
      _history = await _storage.loadHistory();
      _reports = await _storage.loadReports();
      _bookmarkedSpeciesIds = await _storage.loadBookmarks();
      _savedRescuerIds = await _storage.loadSavedRescuers();
      _languageCode = await _storage.loadLanguage();
      _locationConsent = await _storage.loadLocationConsent();
      final mode = await _storage.loadThemeMode();
      _themeMode = mode == 'dark'
          ? ThemeMode.dark
          : mode == 'light'
              ? ThemeMode.light
              : ThemeMode.system;
    } catch (_) {
      // Safe fallback to defaults if local storage fails.
    } finally {
      _initialized = true;
      notifyListeners();
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();
    final key = mode == ThemeMode.dark
        ? 'dark'
        : mode == ThemeMode.light
            ? 'light'
            : 'system';
    await _storage.saveThemeMode(key);
  }

  Future<void> setLanguage(String code) async {
    _languageCode = code;
    notifyListeners();
    await _storage.saveLanguage(code);
  }

  Future<void> setLocationConsent(bool value) async {
    _locationConsent = value;
    if (!value) {
      _userLat = null;
      _userLon = null;
    }
    notifyListeners();
    await _storage.saveLocationConsent(value);
  }

  void setApproximateLocation({
    required double? lat,
    required double? lon,
    required String label,
  }) {
    if (!_locationConsent) return;
    _userLat = lat;
    _userLon = lon;
    _manualLocationLabel = label;
    notifyListeners();
  }

  /// Demonstration identification: NEVER claims definitive safety or verified ML.
  Future<IdentificationRecord> runDemoIdentification({
    required String imagePath,
    String hintTrait = '',
    String notes = '',
  }) async {
    final normalized = hintTrait.toLowerCase();
    SnakeSpecies? candidate;
    int confidence = 42;

    if (normalized.contains('hood')) {
      candidate = speciesCatalog.firstWhere((s) => s.id == 'naja_naja');
      confidence = 58;
    } else if (normalized.contains('band') || normalized.contains('black')) {
      candidate = speciesCatalog.firstWhere((s) => s.id == 'bungarus_caeruleus');
      confidence = 48;
    } else if (normalized.contains('green')) {
      candidate = speciesCatalog.firstWhere((s) => s.id == 'ahaetulla_nasuta');
      confidence = 52;
    } else if (normalized.contains('spot') || normalized.contains('viper')) {
      candidate = speciesCatalog.firstWhere((s) => s.id == 'daboia_russelii');
      confidence = 46;
    }

    final record = IdentificationRecord(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      imagePath: imagePath,
      speciesId: candidate?.id ?? 'uncertain',
      speciesName: candidate?.commonName ?? 'Uncertain / Unverified Snake',
      scientificName: candidate?.scientificName ?? 'Species unknown',
      // Always conservative when uncertain or demo mode
      venomClassification:
          candidate?.venomClassification ?? VenomClassification.uncertain,
      confidencePercent: confidence,
      uncertaintyNote:
          'DEMONSTRATION RESULT ONLY. Photos cannot establish whether a snake is safe. '
          'Always treat uncertain snakes as potentially venomous and keep a safe distance.',
      isDemonstration: true,
      notes: notes,
      createdAt: DateTime.now(),
    );

    _history.insert(0, record);
    notifyListeners();
    await _storage.saveHistory(_history);
    return record;
  }

  Future<void> deleteHistoryRecord(String id) async {
    _history.removeWhere((r) => r.id == id);
    notifyListeners();
    await _storage.saveHistory(_history);
  }

  Future<void> addReport(EncounterReport report) async {
    _reports.insert(0, report);
    notifyListeners();
    await _storage.saveReports(_reports);
  }

  Future<void> deleteReport(String id) async {
    _reports.removeWhere((r) => r.id == id);
    notifyListeners();
    await _storage.saveReports(_reports);
  }

  Future<void> toggleBookmark(String speciesId) async {
    if (_bookmarkedSpeciesIds.contains(speciesId)) {
      _bookmarkedSpeciesIds.remove(speciesId);
    } else {
      _bookmarkedSpeciesIds.add(speciesId);
    }
    notifyListeners();
    await _storage.saveBookmarks(_bookmarkedSpeciesIds);
  }

  Future<void> toggleSavedRescuer(String rescuerId) async {
    if (_savedRescuerIds.contains(rescuerId)) {
      _savedRescuerIds.remove(rescuerId);
    } else {
      _savedRescuerIds.add(rescuerId);
    }
    notifyListeners();
    await _storage.saveSavedRescuers(_savedRescuerIds);
  }

  Future<void> clearAllUserData() async {
    _history = [];
    _reports = [];
    _bookmarkedSpeciesIds = {};
    _savedRescuerIds = {};
    notifyListeners();
    await _storage.clearAllData();
  }
}
