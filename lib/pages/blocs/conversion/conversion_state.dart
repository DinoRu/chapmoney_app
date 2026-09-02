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
    loaded: (currencies, _, _, _, _, _, _, _, _) => currencies,
    converted: (currencies, _, _, _, _, _, _, _) => currencies,
    orElse: () => null,
  );

  Currency? get fromCurrency => maybeWhen(
    loaded: (_, fromCurrency, _, _, _, _, _, _, _) => fromCurrency,
    converted: (_, fromCurrency, _, _, _, _, _, _) => fromCurrency,
    orElse: () => null,
  );

  Currency? get toCurrency => maybeWhen(
    loaded: (_, _, toCurrency, _, _, _, _, _, _) => toCurrency,
    converted: (_, _, toCurrency, _, _, _, _, _) => toCurrency,
    orElse: () => null,
  );

  double? get sendAmount => maybeWhen(
    loaded: (_, _, _, sendAmount, _, _, _, _, _) => sendAmount,
    converted: (_, _, _, sendAmount, _, _, _, _) => sendAmount,
    orElse: () => null,
  );

  double? get receiveAmount => maybeWhen(
    loaded: (_, _, _, _, receiveAmount, _, _, _, _) => receiveAmount,
    converted: (_, _, _, _, receiveAmount, _, _, _) => receiveAmount,
    orElse: () => null,
  );

  ConversionMode? get mode => maybeWhen(
    loaded: (_, _, _, _, _, mode, _, _, _) => mode,
    converted: (_, _, _, _, _, _, mode, _) => mode,
    orElse: () => null,
  );

  ConversionResponse? get result => maybeWhen(
    loaded: (_, _, _, _, _, _, result, _, _) => result,
    converted: (_, _, _, _, _, result, _, _) => result,
    orElse: () => null,
  );

  double? get currentRate => maybeWhen(
    loaded: (_, _, _, _, _, _, _, rate, _) => rate,
    converted: (_, _, _, _, _, _, _, rate) => rate,
    orElse: () => null,
  );

  String? get errorMessage => maybeWhen(
    loaded: (_, _, _, _, _, _, _, _, error) => error,
    error: (message) => message,
    orElse: () => null,
  );
}
