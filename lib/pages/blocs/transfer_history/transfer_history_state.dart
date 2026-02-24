part of 'transfer_history_bloc.dart';

// ============================================
// STATES
// ============================================

@freezed
class TransferHistoryState with _$TransferHistoryState {
  /// État initial
  const factory TransferHistoryState.initial() = _Initial;

  /// Chargement en cours
  const factory TransferHistoryState.loading() = _Loading;

  /// Transactions chargées
  const factory TransferHistoryState.loaded({
    required List<Transaction> transactions,
    required bool hasMore,
    TransactionStatus? statusFilter,
  }) = TransferHistoryLoaded;

  /// Erreur
  const factory TransferHistoryState.error({required String message}) = _Error;
}
