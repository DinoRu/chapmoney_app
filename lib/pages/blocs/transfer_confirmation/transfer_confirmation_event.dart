part of 'transfer_confirmation_bloc.dart';

@freezed
class TransferConfirmationEvent with _$TransferConfirmationEvent {
  /// Démarre le timer de N minutes
  const factory TransferConfirmationEvent.startTimer({
    @Default(15) int durationMinutes,
  }) = _StartTimer;

  /// Tick interne (chaque seconde)
  const factory TransferConfirmationEvent.tick() = _Tick;

  /// ✅ User confirme avoir déposé → CRÉE la transaction en DB
  /// On passe le preview pour construire le TransactionCreate
  const factory TransferConfirmationEvent.confirmDeposit({
    required TransferPreviewResponse preview,
  }) = _ConfirmDeposit;

  /// User annule → rien n'est créé en DB
  const factory TransferConfirmationEvent.cancel() = _Cancel;
}
