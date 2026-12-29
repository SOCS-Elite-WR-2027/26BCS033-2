import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/encounter_report.dart';
import '../models/identification_record.dart';

class StorageService {
  static const _kHistory = 'snakesafe_id_history';
  static const _kReports = 'snakesafe_encounter_reports';
  static const _kBookmarks = 'snakesafe_bookmarks';
  static const _kSavedRescuers = 'snakesafe_saved_rescuers';
  static const _kThemeMode = 'snakesafe_theme_mode';
  static const _kLanguage = 'snakesafe_language';
  static const _kLocationConsent = 'snakesafe_location_consent';

  Future<List<IdentificationRecord>> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kHistory);
    if (raw == null || raw.isEmpty) return [];
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => IdentificationRecord.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveHistory(List<IdentificationRecord> items) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(items.map((e) => e.toJson()).toList());
    await prefs.setString(_kHistory, encoded);
  }

  Future<List<EncounterReport>> loadReports() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kReports);
    if (raw == null || raw.isEmpty) return [];
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => EncounterReport.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveReports(List<EncounterReport> items) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(items.map((e) => e.toJson()).toList());
    await prefs.setString(_kReports, encoded);
  }

  Future<Set<String>> loadStringSet(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(key) ?? const []).toSet();
  }

  Future<void> saveBookmarks(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_kBookmarks, ids.toList());
  }

  Future<Set<String>> loadBookmarks() => loadStringSet(_kBookmarks);

  Future<void> saveSavedRescuers(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_kSavedRescuers, ids.toList());
  }

  Future<Set<String>> loadSavedRescuers() => loadStringSet(_kSavedRescuers);

  Future<String> loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_kThemeMode) ?? 'system';
  }

  Future<void> saveThemeMode(String mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kThemeMode, mode);
  }

  Future<String> loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_kLanguage) ?? 'en';
  }

  Future<void> saveLanguage(String code) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kLanguage, code);
  }

  Future<bool> loadLocationConsent() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_kLocationConsent) ?? false;
  }

  Future<void> saveLocationConsent(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kLocationConsent, value);
  }

  Future<void> clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kHistory);
    await prefs.remove(_kReports);
    await prefs.remove(_kBookmarks);
    await prefs.remove(_kSavedRescuers);
  }
}
