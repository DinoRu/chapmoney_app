import 'package:flutter/material.dart';

/// Événements pour la gestion du thème
abstract class ThemeEvent {
  const ThemeEvent();
}

/// Événement pour charger le thème sauvegardé au démarrage
class ThemeLoadStarted extends ThemeEvent {
  const ThemeLoadStarted();
}

/// Événement pour changer le mode de thème
class ThemeChanged extends ThemeEvent {
  final ThemeMode themeMode;

  const ThemeChanged(this.themeMode);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ThemeChanged && other.themeMode == themeMode;
  }

  @override
  int get hashCode => themeMode.hashCode;
}

/// Événement pour basculer entre clair et sombre
class ThemeToggled extends ThemeEvent {
  const ThemeToggled();
}
