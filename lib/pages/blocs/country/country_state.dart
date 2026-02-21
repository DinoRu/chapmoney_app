part of 'country_bloc.dart';
// ============================================
// STATES
// ============================================

@freezed
class CountryState with _$CountryState {
  /// Initial state
  const factory CountryState.initial() = _Initial;

  /// Loading state
  const factory CountryState.loading() = _Loading;

  /// Loaded state with countries
  const factory CountryState.loaded({
    required List<CountryWithMethods> countries,
    required List<CountryWithMethods> filteredCountries,
    CountryWithMethods? selectedCountry,
    required String searchQuery,
  }) = _Loaded;

  /// Error state
  const factory CountryState.error({required String message}) = _Error;
}
