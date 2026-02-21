part of 'conversion_bloc.dart';

@freezed
class ConversionEvent with _$ConversionEvent {
  /// Charger la liste des devises
  const factory ConversionEvent.loadCurrencies() = ConversionLoadCurrencies;

  /// Conversion automatique avec debounce
  const factory ConversionEvent.convertAuto({required ConversionMode mode}) =
      ConversionConvertAuto;

  /// Mettre à jour la devise source
  const factory ConversionEvent.updateFromCurrency({
    required Currency currency,
  }) = ConversionUpdateFromCurrency;

  /// Mettre à jour la devise cible
  const factory ConversionEvent.updateToCurrency({required Currency currency}) =
      ConversionUpdateToCurrency;

  /// Mettre à jour le montant à envoyer
  const factory ConversionEvent.updateSendAmount({required double amount}) =
      ConversionUpdateSendAmount;

  /// Mettre à jour le montant à recevoir
  const factory ConversionEvent.updateReceiveAmount({required double amount}) =
      ConversionUpdateReceiveAmount;

  /// Réinitialiser la conversion
  const factory ConversionEvent.reset() = ConversionReset;

  /// Charger le taux de change actuel
  const factory ConversionEvent.loadExchangeRate() = ConversionLoadExchangeRate;
}
