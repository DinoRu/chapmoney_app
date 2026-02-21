import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../services/locale_service.dart';

part 'locale_event.dart';
part 'locale_state.dart';

/// BLoC pour gérer la langue de l'application
class LocaleBloc extends Bloc<LocaleEvent, LocaleState> {
  final LocaleService _localeService;

  LocaleBloc(this._localeService)
    : super(const LocaleState(locale: Locale('fr'))) {
    on<LocaleLoaded>(_onLocaleLoaded);
    on<LocaleChanged>(_onLocaleChanged);

    // 🔥 Chargement automatique de la langue
    add(LocaleLoaded());
  }

  Future<void> _onLocaleLoaded(
    LocaleLoaded event,
    Emitter<LocaleState> emit,
  ) async {
    final savedLocale = _localeService.getLocale();
    final locale = _stringToLocale(savedLocale);
    emit(LocaleState(locale: locale));
  }

  Future<void> _onLocaleChanged(
    LocaleChanged event,
    Emitter<LocaleState> emit,
  ) async {
    final localeString = event.locale.languageCode;
    await _localeService.setLocale(localeString);
    emit(LocaleState(locale: event.locale));
  }

  /// Convertir une string en Locale
  Locale _stringToLocale(String localeCode) {
    switch (localeCode) {
      case 'fr':
        return const Locale('fr');
      case 'en':
        return const Locale('en');
      case 'ru':
        return const Locale('ru');
      default:
        return const Locale('fr'); // Par défaut
    }
  }
}
