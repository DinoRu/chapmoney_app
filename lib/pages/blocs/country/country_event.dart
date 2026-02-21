part of 'country_bloc.dart';

// ============================================
// EVENTS
// ============================================

@freezed
class CountryEvent with _$CountryEvent {
  /// Load all countries with methods
  const factory CountryEvent.loadCountries({
    @Default(100) int limit,
    @Default(0) int offset,
  }) = _LoadCountries;

  /// Load countries by currency ID
  const factory CountryEvent.loadCountriesByCurrency({
    required String currencyId,
  }) = _LoadCountriesByCurrency;

  /// Search countries by name, code or currency
  const factory CountryEvent.searchCountries({required String query}) =
      _SearchCountries;

  /// Select a country
  const factory CountryEvent.selectCountry({
    required CountryWithMethods country,
  }) = _SelectCountry;

  /// Refresh countries list
  const factory CountryEvent.refreshCountries() = _RefreshCountries;

  /// Clear selection
  const factory CountryEvent.clearSelection() = _ClearSelection;
}
