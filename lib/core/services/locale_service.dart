import 'package:shared_preferences/shared_preferences.dart';

/// Service pour gérer la langue de l'application
class LocaleService {
  static const String _localeKey = 'app_locale';
  final SharedPreferences _prefs;

  LocaleService(this._prefs);

  /// Récupérer la langue sauvegardée
  String getLocale() {
    return _prefs.getString(_localeKey) ?? 'fr'; // Par défaut français
  }

  /// Sauvegarder la langue
  Future<void> setLocale(String locale) async {
    await _prefs.setString(_localeKey, locale);
  }
}
