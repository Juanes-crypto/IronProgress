import 'package:flutter/material.dart';
import '../services/local_storage.dart';

class ThemeProvider with ChangeNotifier {
  bool _isDarkMode = true;

  bool get isDarkMode => _isDarkMode;
  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  ThemeProvider() {
    _loadThemePreference();
  }

  _loadThemePreference() async {
    _isDarkMode = await LocalStorage.loadThemePreference();
    notifyListeners();
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    LocalStorage.saveThemePreference(_isDarkMode);
    notifyListeners();
  }
}