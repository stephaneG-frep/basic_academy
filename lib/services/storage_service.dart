import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static SharedPreferences get prefs => _prefs;

  static dynamic getSetting(String key, {dynamic defaultValue}) {
    return _prefs.get(key) ?? defaultValue;
  }

  static Future<void> setSetting(String key, dynamic value) async {
    if (value is bool) {
      await _prefs.setBool(key, value);
    } else if (value is int) {
      await _prefs.setInt(key, value);
    } else if (value is double) {
      await _prefs.setDouble(key, value);
    } else if (value is String) {
      await _prefs.setString(key, value);
    }
  }

  static dynamic getProgress(String key, {dynamic defaultValue}) {
    final raw = _prefs.getString('progress_$key');
    if (raw != null) {
      try {
        return json.decode(raw);
      } catch (_) {
        return defaultValue;
      }
    }
    return defaultValue;
  }

  static Future<void> setProgress(String key, dynamic value) async {
    await _prefs.setString('progress_$key', json.encode(value));
  }

  static List<String> getFavorites() {
    final data = _prefs.getString('favorites_list');
    if (data != null) {
      try {
        return List<String>.from(json.decode(data));
      } catch (_) {
        return [];
      }
    }
    return [];
  }

  static Future<void> setFavorites(List<String> favorites) async {
    await _prefs.setString('favorites_list', json.encode(favorites));
  }

  static Map<String, String> getNotes() {
    final data = _prefs.getString('notes_map');
    if (data != null) {
      try {
        return Map<String, String>.from(json.decode(data));
      } catch (_) {
        return {};
      }
    }
    return {};
  }

  static Future<void> setNotes(Map<String, String> notes) async {
    await _prefs.setString('notes_map', json.encode(notes));
  }

  /// Programmes du Playground : nom → code.
  static Map<String, String> getPrograms() {
    final data = _prefs.getString('programs_map');
    if (data == null) return {};
    try {
      return Map<String, String>.from(json.decode(data));
    } catch (_) {
      return {};
    }
  }

  static Future<void> setPrograms(Map<String, String> programs) async {
    await _prefs.setString('programs_map', json.encode(programs));
  }
}
