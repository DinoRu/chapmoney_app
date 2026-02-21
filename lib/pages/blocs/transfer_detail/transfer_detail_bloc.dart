import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../data/models/finance_models.dart';
import '../../../data/repositories/transaction_repository.dart';

part 'transfer_detail_event.dart';
part 'transfer_detail_state.dart';
part 'transfer_detail_bloc.freezed.dart';

/// BLoC pour gérer les détails d'un transfert
///
/// Features:
/// - Chargement des détails d'une transaction
/// - Rafraîchissement du statut
class TransferDetailBloc
    extends Bloc<TransferDetailEvent, TransferDetailState> {
  final TransactionRepository _transactionRepository;

  TransferDetailBloc({required TransactionRepository transactionRepository})
    : _transactionRepository = transactionRepository,
      super(const TransferDetailState.initial()) {
    on<TransferDetailEvent>((event, emit) async {
      await event.map(
        loadTransaction: (e) => _onLoadTransaction(e, emit),
        refreshStatus: (e) => _onRefreshStatus(e, emit),
      );
    });
  }

  /// Charger les détails d'une transaction
  Future<void> _onLoadTransaction(
    _LoadTransaction event,
    Emitter<TransferDetailState> emit,
  ) async {
    try {
      emit(const TransferDetailState.loading());

      debugPrint('📡 Loading transaction ${event.transactionId}...');

      final transaction = await _transactionRepository.getTransactionById(
        event.transactionId,
      );

      debugPrint('✅ Transaction loaded successfully');
      debugPrint('Status: ${transaction.status}');
      debugPrint('Reference: ${transaction.reference}');

      emit(TransferDetailState.loaded(transaction: transaction));
    } on ApiException catch (e) {
      debugPrint('❌ Load transaction error: ${e.message}');
      emit(TransferDetailState.error(message: e.message));
    } catch (e) {
      debugPrint('❌ Unexpected load transaction error: $e');
      emit(
        TransferDetailState.error(message: 'Impossible de charger les détails'),
      );
    }
  }

  /// Rafraîchir le statut de la transaction
  Future<void> _onRefreshStatus(
    _RefreshStatus event,
    Emitter<TransferDetailState> emit,
  ) async {
    if (state is! TransferDetailLoaded) {
      return;
    }

    final currentState = state as TransferDetailLoaded;

    try {
      debugPrint('📡 Refreshing transaction status...');

      final transaction = await _transactionRepository.getTransactionById(
        currentState.transaction.id,
      );

      debugPrint('✅ Status refreshed: ${transaction.status}');

      emit(TransferDetailState.loaded(transaction: transaction));
    } on ApiException catch (e) {
      debugPrint('❌ Refresh status error: ${e.message}');
      // Garder l'état actuel en cas d'erreur
    } catch (e) {
      debugPrint('❌ Unexpected refresh status error: $e');
    }
  }
}
