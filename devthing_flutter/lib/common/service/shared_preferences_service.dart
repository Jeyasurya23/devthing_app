import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Onboarding
  static Future<void> setOnboardingCompleted(bool value) async {
    await _prefs.setBool('onboarding_completed', value);
  }

  static bool isOnboardingCompleted() {
    return _prefs.getBool('onboarding_completed') ?? false;
  }

  // Theme
  static Future<void> setThemeMode(String value) async {
    await _prefs.setString('theme_mode', value);
  }

  static String getThemeMode() {
    return _prefs.getString('theme_mode') ?? 'system';
  }

  // Recent Searches
  static Future<void> setRecentSearches(List<String> searches) async {
    await _prefs.setStringList('recent_searches', searches);
  }

  static List<String> getRecentSearches() {
    return _prefs.getStringList('recent_searches') ?? [];
  }

  static Future<void> clearRecentSearches() async {
    await _prefs.remove('recent_searches');
  }

  static Future<void> clearUserData() async {
    await _prefs.remove('recent_searches');
  }
}
