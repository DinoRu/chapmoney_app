// lib/pages/blocs/transfer_history/transfer_history_bloc.dart

import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../core/api/api_exceptions.dart';
import '../../../core/events/transfer_event_bus.dart';
import '../../../core/services/transaction_ws_services.dart';
import '../../../data/models/finance_models.dart';
import '../../../data/repositories/transaction_repository.dart';

part 'transfer_history_event.dart';
part 'transfer_history_state.dart';
part 'transfer_history_bloc.freezed.dart';

class TransferHistoryBloc
    extends Bloc<TransferHistoryEvent, TransferHistoryState> {
  final TransactionRepository _transactionRepository;
  final TransactionWsService _wsService;

  static const int _pageSize = 20;
  int _currentPage = 1;
  TransactionStatus? _currentStatusFilter;

  late final StreamSubscription<void> _transferCompletedSub;
  late final StreamSubscription<TransactionStatusEvent> _wsStatusSub;

  TransferHistoryBloc({
    required TransactionRepository transactionRepository,
    required TransactionWsService wsService,
  }) : _transactionRepository = transactionRepository,
       _wsService = wsService,
       super(const TransferHistoryState.initial()) {
    on<TransferHistoryEvent>((event, emit) async {
      await event.map(
        loadTransactions: (e) => _onLoadTransactions(e, emit),
        loadMore: (e) => _onLoadMore(e, emit),
        refresh: (e) => _onRefresh(e, emit),
        filterByStatus: (e) => _onFilterByStatus(e, emit),
        clearFilter: (e) => _onClearFilter(e, emit),
        updateTransactionStatus: (e) => _onUpdateTransactionStatus(e, emit),
      );
    });

    // ✅ Bus local — transfert créé par le user
    _transferCompletedSub = TransferEventBus.instance.onTransferCompleted
        .listen((_) {
          debugPrint('📡 EventBus → refresh historique');
          add(const TransferHistoryEvent.refresh());
        });

    // ✅ WebSocket — status changé par l'admin en temps réel
    _wsStatusSub = _wsService.onStatusChanged.listen((event) {
      debugPrint(
        '📡 WS → ${event.reference}: ${event.oldStatus} → ${event.newStatus}',
      );
      add(
        TransferHistoryEvent.updateTransactionStatus(
          transactionId: event.transactionId,
          newStatus: event.newStatus,
        ),
      );
    });
  }

  // ============================================
  // ✅ NOUVEAU: Mise à jour LOCALE du status
  // Pas d'appel API — on met à jour directement dans la liste
  // ============================================

  Future<void> _onUpdateTransactionStatus(
    _UpdateTransactionStatus event,
    Emitter<TransferHistoryState> emit,
  ) async {
    if (state is! TransferHistoryLoaded) return;

    final currentState = state as TransferHistoryLoaded;

    final updatedTransactions = currentState.transactions.map((tx) {
      if (tx.id == event.transactionId) {
        return tx.copyWith(
          status: TransactionStatusExtension.fromString(event.newStatus),
        );
      }
      return tx;
    }).toList();

    emit(currentState.copyWith(transactions: updatedTransactions));

    debugPrint('✅ Local update: ${event.transactionId} → ${event.newStatus}');
  }

  // ============================================
  // LOAD / PAGINATION / FILTER (inchangés)
  // ============================================

  Future<void> _onLoadTransactions(
    _LoadTransactions event,
    Emitter<TransferHistoryState> emit,
  ) async {
    try {
      emit(const TransferHistoryState.loading());
      _currentPage = 1;

      final transactions = await _transactionRepository.getTransactions(
        page: _currentPage,
        limit: _pageSize,
        status: _currentStatusFilter,
      );

      emit(
        TransferHistoryState.loaded(
          transactions: transactions,
          hasMore: transactions.length >= _pageSize,
          statusFilter: _currentStatusFilter,
        ),
      );
    } on ApiException catch (e) {
      emit(TransferHistoryState.error(message: e.message));
    } catch (e) {
      emit(
        const TransferHistoryState.error(
          message: 'Impossible de charger les transactions',
        ),
      );
    }
  }

  Future<void> _onLoadMore(
    _LoadMore event,
    Emitter<TransferHistoryState> emit,
  ) async {
    if (state is! TransferHistoryLoaded) return;

    final currentState = state as TransferHistoryLoaded;
    if (!currentState.hasMore) return;

    try {
      _currentPage++;
      final newTransactions = await _transactionRepository.getTransactions(
        page: _currentPage,
        limit: _pageSize,
        status: _currentStatusFilter,
      );

      emit(
        TransferHistoryState.loaded(
          transactions: [...currentState.transactions, ...newTransactions],
          hasMore: newTransactions.length >= _pageSize,
          statusFilter: _currentStatusFilter,
        ),
      );
    } on ApiException catch (e) {
      emit(currentState.copyWith(hasMore: false));
    } catch (e) {
      debugPrint('❌ Load more error: $e');
    }
  }

  Future<void> _onRefresh(
    _Refresh event,
    Emitter<TransferHistoryState> emit,
  ) async {
    try {
      _currentPage = 1;
      final transactions = await _transactionRepository.getTransactions(
        page: _currentPage,
        limit: _pageSize,
        status: _currentStatusFilter,
      );

      emit(
        TransferHistoryState.loaded(
          transactions: transactions,
          hasMore: transactions.length >= _pageSize,
          statusFilter: _currentStatusFilter,
        ),
      );
    } on ApiException catch (e) {
      emit(TransferHistoryState.error(message: e.message));
    } catch (e) {
      emit(
        const TransferHistoryState.error(message: 'Impossible de rafraîchir'),
      );
    }
  }

  Future<void> _onFilterByStatus(
    _FilterByStatus event,
    Emitter<TransferHistoryState> emit,
  ) async {
    try {
      emit(const TransferHistoryState.loading());
      _currentPage = 1;
      _currentStatusFilter = event.status;

      final transactions = await _transactionRepository.getTransactions(
        page: _currentPage,
        limit: _pageSize,
        status: _currentStatusFilter,
      );

      emit(
        TransferHistoryState.loaded(
          transactions: transactions,
          hasMore: transactions.length >= _pageSize,
          statusFilter: _currentStatusFilter,
        ),
      );
    } on ApiException catch (e) {
      emit(TransferHistoryState.error(message: e.message));
    } catch (e) {
      emit(const TransferHistoryState.error(message: 'Impossible de filtrer'));
    }
  }

  Future<void> _onClearFilter(
    _ClearFilter event,
    Emitter<TransferHistoryState> emit,
  ) async {
    _currentStatusFilter = null;
    add(const TransferHistoryEvent.loadTransactions());
  }

  @override
  Future<void> close() {
    _transferCompletedSub.cancel();
    _wsStatusSub.cancel();
    return super.close();
  }
}
