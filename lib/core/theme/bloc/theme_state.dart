import 'package:flutter/material.dart';

/// État du thème de l'application
class ThemeState {
  final ThemeMode themeMode;
  final bool isLoading;

  const ThemeState({this.themeMode = ThemeMode.system, this.isLoading = true});

  /// Copie l'état avec de nouvelles valeurs
  ThemeState copyWith({ThemeMode? themeMode, bool? isLoading}) {
    return ThemeState(
      themeMode: themeMode ?? this.themeMode,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  /// Vérifie si le thème est en mode sombre
  bool get isDarkMode => themeMode == ThemeMode.dark;

  /// Vérifie si le thème est en mode clair
  bool get isLightMode => themeMode == ThemeMode.light;

  /// Vérifie si le thème suit les préférences système
  bool get isSystemMode => themeMode == ThemeMode.system;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ThemeState &&
        other.themeMode == themeMode &&
        other.isLoading == isLoading;
  }

  @override
  int get hashCode => Object.hash(themeMode, isLoading);

  @override
  String toString() =>
      'ThemeState(themeMode: $themeMode, isLoading: $isLoading)';
}
