part of 'conversion_bloc.dart';

@freezed
class ConversionState with _$ConversionState {
  /// État initial
  const factory ConversionState.initial() = ConversionInitial;

  /// Chargement des devises
  const factory ConversionState.loading() = ConversionLoading;

  /// Devises chargées, prêt pour conversion
  const factory ConversionState.loaded({
    required List<Currency> currencies,
    required Currency fromCurrency,
    required Currency toCurrency,
    required double sendAmount,
    required double receiveAmount,
    required ConversionMode mode,
    ConversionResponse? conversionResult,
    double? currentRate,
    String? errorMessage,
  }) = ConversionLoaded;

  /// Conversion effectuée avec succès
  const factory ConversionState.converted({
    required List<Currency> currencies,
    required Currency fromCurrency,
    required Currency toCurrency,
    required double sendAmount,
    required double receiveAmount,
    required ConversionResponse conversionResult,
    required ConversionMode mode,
    double? currentRate,
  }) = ConversionConverted;

  /// Erreur
  const factory ConversionState.error(String message) = ConversionError;
}

/// Extension pour faciliter l'accès aux données
extension ConversionStateExtension on ConversionState {
  bool get isLoading => this is ConversionLoading;
  bool get hasError => this is ConversionError;
  bool get hasResult => this is ConversionConverted;
  bool get isReady => this is ConversionLoaded || this is ConversionConverted;

  List<Currency>? get currencies => maybeWhen(
    loaded: (currencies, _, __, ___, ____, _____, ______, _______, ________) =>
        currencies,
    converted: (currencies, _, __, ___, ____, _____, ______, _______) =>
        currencies,
    orElse: () => null,
  );

  Currency? get fromCurrency => maybeWhen(
    loaded:
        (_, fromCurrency, __, ___, ____, _____, ______, _______, ________) =>
            fromCurrency,
    converted: (_, fromCurrency, __, ___, ____, _____, ______, _______) =>
        fromCurrency,
    orElse: () => null,
  );

  Currency? get toCurrency => maybeWhen(
    loaded: (_, __, toCurrency, ___, ____, _____, ______, _______, ________) =>
        toCurrency,
    converted: (_, __, toCurrency, ___, ____, _____, ______, _______) =>
        toCurrency,
    orElse: () => null,
  );

  double? get sendAmount => maybeWhen(
    loaded: (_, __, ___, sendAmount, ____, _____, ______, _______, ________) =>
        sendAmount,
    converted: (_, __, ___, sendAmount, ____, _____, ______, _______) =>
        sendAmount,
    orElse: () => null,
  );

  double? get receiveAmount => maybeWhen(
    loaded:
        (_, __, ___, ____, receiveAmount, _____, ______, _______, ________) =>
            receiveAmount,
    converted: (_, __, ___, ____, receiveAmount, _____, ______, _______) =>
        receiveAmount,
    orElse: () => null,
  );

  ConversionMode? get mode => maybeWhen(
    loaded: (_, __, ___, ____, _____, mode, ______, _______, ________) => mode,
    converted: (_, __, ___, ____, _____, ______, mode, _______) => mode,
    orElse: () => null,
  );

  ConversionResponse? get result => maybeWhen(
    loaded: (_, __, ___, ____, _____, ______, result, _______, ________) =>
        result,
    converted: (_, __, ___, ____, _____, result, ______, _______) => result,
    orElse: () => null,
  );

  double? get currentRate => maybeWhen(
    loaded: (_, __, ___, ____, _____, ______, _______, rate, ________) => rate,
    converted: (_, __, ___, ____, _____, ______, _______, rate) => rate,
    orElse: () => null,
  );

  String? get errorMessage => maybeWhen(
    loaded: (_, __, ___, ____, _____, ______, _______, ________, error) =>
        error,
    error: (message) => message,
    orElse: () => null,
  );
}
