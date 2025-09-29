import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static const String _userNameKey = 'user_name';
  static const String _userEmailKey = 'user_email';
  static const String _userWeightKey = 'user_weight';
  static const String _userHeightKey = 'user_height';
  // Agrega estos métodos a la clase LocalStorage:
static const String _themeKey = 'theme_preference';

static Future<bool> loadThemePreference() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_themeKey) ?? true; // Dark mode por defecto
  } catch (e) {
    return true;
  }
}

static Future<void> saveThemePreference(bool isDarkMode) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, isDarkMode);
  } catch (e) {
    print('Error saving theme preference: $e');
  }
}

  // Guardar datos del usuario
  static Future<void> saveUserData(Map<String, dynamic> userData) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_userNameKey, userData['name'] ?? 'Usuario');
      await prefs.setString(_userEmailKey, userData['email'] ?? 'usuario@email.com');
      await prefs.setDouble(_userWeightKey, userData['weight'] ?? 70.0);
      await prefs.setInt(_userHeightKey, userData['height'] ?? 170);
    } catch (e) {
      print('Error saving user data: $e');
    }
  }

  // Cargar datos del usuario
  static Future<Map<String, dynamic>> loadUserData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return {
        'name': prefs.getString(_userNameKey) ?? 'Usuario',
        'email': prefs.getString(_userEmailKey) ?? 'usuario@email.com',
        'weight': prefs.getDouble(_userWeightKey) ?? 70.0,
        'height': prefs.getInt(_userHeightKey) ?? 170,
      };
    } catch (e) {
      print('Error loading user data: $e');
      return {
        'name': 'Usuario',
        'email': 'usuario@email.com',
        'weight': 70.0,
        'height': 170,
      };
    }
  }
}