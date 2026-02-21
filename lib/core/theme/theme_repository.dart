import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Repository pour la gestion de la persistance du thème
class ThemeRepository {
  static const String _themeKey = 'app_theme_mode';

  final SharedPreferences _prefs;

  ThemeRepository(this._prefs);

  /// Initialisation du repository
  static Future<ThemeRepository> init() async {
    final prefs = await SharedPreferences.getInstance();
    return ThemeRepository(prefs);
  }

  /// Récupère le mode de thème sauvegardé
  Future<ThemeMode> getThemeMode() async {
    try {
      final themeIndex = _prefs.getInt(_themeKey);

      if (themeIndex == null) {
        return ThemeMode.system; // Valeur par défaut
      }

      return ThemeMode.values[themeIndex];
    } catch (e) {
      debugPrint('Erreur lors de la récupération du thème: $e');
      return ThemeMode.system;
    }
  }

  /// Sauvegarde le mode de thème
  Future<bool> saveThemeMode(ThemeMode themeMode) async {
    try {
      return await _prefs.setInt(_themeKey, themeMode.index);
    } catch (e) {
      debugPrint('Erreur lors de la sauvegarde du thème: $e');
      return false;
    }
  }

  /// Supprime la préférence de thème sauvegardée
  Future<bool> clearThemeMode() async {
    try {
      return await _prefs.remove(_themeKey);
    } catch (e) {
      debugPrint('Erreur lors de la suppression du thème: $e');
      return false;
    }
  }

  /// Vérifie si un thème a été sauvegardé
  bool hasThemeMode() {
    return _prefs.containsKey(_themeKey);
  }
}
