part of 'transfer_history_bloc.dart';

// ============================================
// EVENTS
// ============================================

@freezed
class TransferHistoryEvent with _$TransferHistoryEvent {
  /// Charger la liste des transactions (première page)
  const factory TransferHistoryEvent.loadTransactions() = _LoadTransactions;

  /// Charger plus de transactions (pagination)
  const factory TransferHistoryEvent.loadMore() = _LoadMore;

  /// Rafraîchir la liste (pull-to-refresh)
  const factory TransferHistoryEvent.refresh() = _Refresh;

  /// Filtrer par statut
  const factory TransferHistoryEvent.filterByStatus({
    TransactionStatus? status,
  }) = _FilterByStatus;

  /// Effacer le filtre
  const factory TransferHistoryEvent.clearFilter() = _ClearFilter;

  /// ✅ NOUVEAU: Mise à jour locale du status via WebSocket
  /// Pas d'appel API — juste un update dans la liste en mémoire
  const factory TransferHistoryEvent.updateTransactionStatus({
    required String transactionId,
    required String newStatus,
  }) = _UpdateTransactionStatus;
}
