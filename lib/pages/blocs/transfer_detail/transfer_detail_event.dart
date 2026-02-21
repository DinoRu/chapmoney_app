part of 'transfer_detail_bloc.dart';

@freezed
class TransferDetailEvent with _$TransferDetailEvent {
  const factory TransferDetailEvent.loadTransaction({
    required String transactionId,
  }) = _LoadTransaction;

  // Rafraichir le status
  const factory TransferDetailEvent.refreshStatus() = _RefreshStatus;
}
