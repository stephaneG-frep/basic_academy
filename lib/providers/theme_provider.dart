import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;
  bool _isRetro = false;

  ThemeMode get themeMode => _themeMode;
  bool get isRetro => _isRetro;

  ThemeProvider() {
    _loadTheme();
  }

  void _loadTheme() {
    final themeIndex = StorageService.getSetting('themeIndex', defaultValue: 1);
    _themeMode = ThemeMode.values[themeIndex];
    _isRetro = StorageService.getSetting('isRetro', defaultValue: false);
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await StorageService.setSetting('themeIndex', mode.index);
    notifyListeners();
  }

  Future<void> setRetro(bool value) async {
    _isRetro = value;
    await StorageService.setSetting('isRetro', value);
    notifyListeners();
  }

  Future<void> toggleRetroMode() async {
    _isRetro = !_isRetro;
    await StorageService.setSetting('isRetro', _isRetro);
    notifyListeners();
  }

  String get themeName {
    if (_isRetro) return 'Rétro';
    switch (_themeMode) {
      case ThemeMode.light:
        return 'Clair';
      case ThemeMode.dark:
        return 'Sombre';
      case ThemeMode.system:
        return 'Système';
    }
  }
}
