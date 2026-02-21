part of 'transfer_confirmation_bloc.dart';

@freezed
class TransferConfirmationState with _$TransferConfirmationState {
  /// État initial
  const factory TransferConfirmationState.initial() =
      TransferConfirmationInitial;

  /// En attente du dépôt — timer actif
  const factory TransferConfirmationState.waiting({
    required int remainingSeconds,
  }) = TransferConfirmationWaiting;

  /// ✅ Envoi en cours (création de la transaction)
  const factory TransferConfirmationState.submitting() =
      TransferConfirmationSubmitting;

  /// ✅ Transaction créée avec succès en DB
  const factory TransferConfirmationState.confirmed({
    required Transaction transaction,
  }) = TransferConfirmationConfirmed;

  /// Timer expiré — rien créé en DB
  const factory TransferConfirmationState.expired() =
      TransferConfirmationExpired;

  /// User a annulé — rien créé en DB
  const factory TransferConfirmationState.cancelled() =
      TransferConfirmationCancelled;

  /// Erreur (création échouée, etc.)
  const factory TransferConfirmationState.error({
    required String message,
    @Default(false) bool canRetry,
  }) = TransferConfirmationError;
}
