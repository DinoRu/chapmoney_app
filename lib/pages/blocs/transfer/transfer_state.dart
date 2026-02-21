part of 'transfer_bloc.dart';

@freezed
class TransferState with _$TransferState {
  const TransferState._();

  /// État initial
  const factory TransferState.initial() = Initial;

  /// Chargement des données
  const factory TransferState.loading() = Loading;

  /// État prêt pour le transfert
  const factory TransferState.ready({
    required List<CountryWithMethods> countries,
    required CountryWithMethods sendCountry,
    required CountryWithMethods receiveCountry,
    required double sendAmount,
    required double receiveAmount,
    required bool includeFees,
    required double fees,
    required double exchangeRate,
    PaymentType? selectedPaymentMethod,
    ReceivingType? selectedReceivingMethod,
    @Default('') String recipientFirstName,
    @Default('') String recipientLastName,
    @Default('') String recipientPhone,
    String? errorMessage,
  }) = Ready;

  /// Transfert validé, prêt à être soumis
  const factory TransferState.validated({
    required CountryWithMethods sendCountry,
    required CountryWithMethods receiveCountry,
    required double sendAmount,
    required double receiveAmount,
    required bool includeFees,
    required double fees,
    required double exchangeRate,
    required PaymentType selectedPaymentMethod,
    required ReceivingType selectedReceivingMethod,
    required String recipientFirstName,
    required String recipientLastName,
    required String recipientPhone,
  }) = Validated;

  /// Erreur
  const factory TransferState.error(String message) = Error;
  // Getters utiles
  bool get isReady => this is Ready;
  bool get isValidated => this is Validated;
  List<CountryWithMethods>? get countries => maybeWhen(
    ready: (countries, _, _, _, _, _, _, _, _, _, _, _, _, _) => countries,
    orElse: () => null,
  );
  CountryWithMethods? get sendCountry => maybeWhen(
    ready: (_, sendCountry, _, _, _, _, _, _, _, _, _, _, _, _) => sendCountry,
    validated: (sendCountry, _, _, _, _, _, _, _, _, _, _, _) => sendCountry,
    orElse: () => null,
  );
  CountryWithMethods? get receiveCountry => maybeWhen(
    ready: (_, _, receiveCountry, _, _, _, _, _, _, _, _, _, _, _) =>
        receiveCountry,
    validated: (_, receiveCountry, _, _, _, _, _, _, _, _, _, _) =>
        receiveCountry,
    orElse: () => null,
  );
  double? get sendAmount => maybeWhen(
    ready: (_, _, _, sendAmount, _, _, _, _, _, _, _, _, _, _) => sendAmount,
    validated: (_, _, sendAmount, _, _, _, _, _, _, _, _, _) => sendAmount,
    orElse: () => null,
  );
  double? get receiveAmount => maybeWhen(
    ready: (_, _, _, _, receiveAmount, _, _, _, _, _, _, _, _, _) =>
        receiveAmount,
    validated: (_, _, _, receiveAmount, _, _, _, _, _, _, _, _) =>
        receiveAmount,
    orElse: () => null,
  );
}
