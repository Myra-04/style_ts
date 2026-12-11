import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Persists Light/Dark theme mode using Android Keystore via FlutterSecureStorage.
class ThemePrefs {
  static const _storage = FlutterSecureStorage();
  static const _key = 'app_theme_mode';

  /// Loads the saved theme mode ('dark' -> true, 'light' -> false).
  /// Defaults to dark mode (true) on first launch or if storage is unavailable.
  static Future<bool> loadThemeMode() async {
    try {
      final value = await _storage.read(key: _key);
      if (value == 'light') return false;
      return true;
    } catch (_) {
      return true;
    }
  }

  /// Saves the theme mode as an encrypted key-value pair ('dark' or 'light').
  static Future<void> saveThemeMode(bool isDarkMode) async {
    try {
      await _storage.write(
        key: _key,
        value: isDarkMode ? 'dark' : 'light',
      );
    } catch (_) {

    }
  }
}