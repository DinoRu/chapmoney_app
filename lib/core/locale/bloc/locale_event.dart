// ============================================
// EVENTS
// ============================================

part of 'locale_bloc.dart';

abstract class LocaleEvent extends Equatable {
  const LocaleEvent();

  @override
  List<Object> get props => [];
}

/// Charger la langue sauvegardée
class LocaleLoaded extends LocaleEvent {}

/// Changer la langue
class LocaleChanged extends LocaleEvent {
  final Locale locale;

  const LocaleChanged(this.locale);

  @override
  List<Object> get props => [locale];
}
