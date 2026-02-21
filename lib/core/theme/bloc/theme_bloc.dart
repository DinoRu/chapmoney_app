import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../theme_repository.dart';
import 'theme_event.dart';
import 'theme_state.dart';

/// BLoC pour la gestion du thème de l'application
class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  final ThemeRepository _themeRepository;

  ThemeBloc({required ThemeRepository themeRepository})
    : _themeRepository = themeRepository,
      super(const ThemeState()) {
    // Enregistrement des handlers d'événements
    on<ThemeLoadStarted>(_onThemeLoadStarted);
    on<ThemeChanged>(_onThemeChanged);
    on<ThemeToggled>(_onThemeToggled);
  }

  /// Charge le thème sauvegardé au démarrage
  Future<void> _onThemeLoadStarted(
    ThemeLoadStarted event,
    Emitter<ThemeState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));

      // Récupération du thème sauvegardé
      final themeMode = await _themeRepository.getThemeMode();

      emit(state.copyWith(themeMode: themeMode, isLoading: false));
    } catch (e) {
      debugPrint('Erreur lors du chargement du thème: $e');

      // En cas d'erreur, on utilise le thème système par défaut
      emit(state.copyWith(themeMode: ThemeMode.system, isLoading: false));
    }
  }

  /// Change le mode de thème
  Future<void> _onThemeChanged(
    ThemeChanged event,
    Emitter<ThemeState> emit,
  ) async {
    try {
      // Sauvegarde du nouveau thème
      await _themeRepository.saveThemeMode(event.themeMode);

      // Mise à jour de l'état
      emit(state.copyWith(themeMode: event.themeMode, isLoading: false));
    } catch (e) {
      debugPrint('Erreur lors du changement de thème: $e');
    }
  }

  /// Bascule entre mode clair et sombre
  Future<void> _onThemeToggled(
    ThemeToggled event,
    Emitter<ThemeState> emit,
  ) async {
    try {
      // Détermine le nouveau mode
      final newThemeMode = state.isDarkMode ? ThemeMode.light : ThemeMode.dark;

      // Sauvegarde du nouveau thème
      await _themeRepository.saveThemeMode(newThemeMode);

      // Mise à jour de l'état
      emit(state.copyWith(themeMode: newThemeMode, isLoading: false));
    } catch (e) {
      debugPrint('Erreur lors du basculement de thème: $e');
    }
  }

  @override
  Future<void> close() {
    debugPrint('ThemeBloc fermé');
    return super.close();
  }
}
