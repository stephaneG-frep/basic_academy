import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  bool _isRetro = false;

  ThemeMode get themeMode => _themeMode;
  bool get isRetro => _isRetro;

  ThemeProvider() {
    final index = StorageService.getSetting('themeIndex');
    if (index is int && index >= 0 && index < ThemeMode.values.length) {
      _themeMode = ThemeMode.values[index];
    }
    _isRetro = StorageService.getSetting('isRetro', defaultValue: false) == true;
  }

  /// Choisir un thème classique quitte toujours le mode rétro.
  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    _isRetro = false;
    notifyListeners();
    await StorageService.setSetting('themeIndex', mode.index);
    await StorageService.setSetting('isRetro', false);
  }

  Future<void> setRetro(bool value) async {
    _isRetro = value;
    notifyListeners();
    await StorageService.setSetting('isRetro', value);
  }
}
