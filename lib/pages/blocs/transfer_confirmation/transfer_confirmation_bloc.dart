import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../core/events/transfer_event_bus.dart';
import '../../../data/models/finance_models.dart';
import '../../../data/repositories/transaction_repository.dart';

part 'transfer_confirmation_event.dart';
part 'transfer_confirmation_state.dart';
part 'transfer_confirmation_bloc.freezed.dart';

/// BLoC pour la page de confirmation de dépôt avec timer.
///
/// ✅ NOUVEAU FLOW:
/// 1. Page ouverte → timer de 15 min démarre
/// 2. User clique "Dépôt confirmé" → CRÉE la transaction en DB
/// 3. Timer expire → rien en DB (pas de pollution)
///
/// La transaction n'existe PAS en base tant que le user
/// n'a pas confirmé son dépôt.
class TransferConfirmationBloc
    extends Bloc<TransferConfirmationEvent, TransferConfirmationState> {
  final TransactionRepository _transactionRepository;
  Timer? _timer;
  int _remainingSeconds = 0;

  TransferConfirmationBloc({
    required TransactionRepository transactionRepository,
  }) : _transactionRepository = transactionRepository,
       super(const TransferConfirmationState.initial()) {
    on<TransferConfirmationEvent>((event, emit) async {
      await event.map(
        startTimer: (e) => _onStartTimer(e, emit),
        tick: (e) => _onTick(e, emit),
        confirmDeposit: (e) => _onConfirmDeposit(e, emit),
        cancel: (e) => _onCancel(e, emit),
      );
    });
  }

  // ============================================
  // TIMER
  // ============================================

  Future<void> _onStartTimer(
    _StartTimer event,
    Emitter<TransferConfirmationState> emit,
  ) async {
    _remainingSeconds = event.durationMinutes * 60;

    emit(
      TransferConfirmationState.waiting(remainingSeconds: _remainingSeconds),
    );

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      add(const TransferConfirmationEvent.tick());
    });
  }

  Future<void> _onTick(
    _Tick event,
    Emitter<TransferConfirmationState> emit,
  ) async {
    _remainingSeconds--;

    if (_remainingSeconds <= 0) {
      _timer?.cancel();
      debugPrint('⏱️ Timer expiré — aucune transaction créée en DB');

      // ✅ Pas d'appel API ! Rien n'a été créé en base.
      emit(const TransferConfirmationState.expired());
      return;
    }

    emit(
      TransferConfirmationState.waiting(remainingSeconds: _remainingSeconds),
    );
  }

  // ============================================
  // CONFIRM DEPOSIT — CRÉE LA TRANSACTION
  // ============================================

  /// ✅ C'est ICI que la transaction est créée en base.
  /// Le user a confirmé avoir déposé les fonds.
  Future<void> _onConfirmDeposit(
    _ConfirmDeposit event,
    Emitter<TransferConfirmationState> emit,
  ) async {
    try {
      _timer?.cancel();

      emit(const TransferConfirmationState.submitting());

      debugPrint('📡 Création de la transaction (dépôt confirmé)...');

      // ✅ Convertir le preview en données de création
      final transactionData = event.preview.toTransactionCreate();

      // ✅ CRÉATION en DB — statut FUNDS_DEPOSITED côté backend
      final transaction = await _transactionRepository.createTransaction(
        transactionData,
      );

      debugPrint('✅ Transaction créée: ${transaction.reference}');

      // ✅ AJOUTER CETTE LIGNE — Notifie l'historique de se rafraîchir
      TransferEventBus.instance.notifyTransferCompleted();

      emit(TransferConfirmationState.confirmed(transaction: transaction));
    } on ApiException catch (e) {
      debugPrint('❌ Erreur création: ${e.message}');

      // Redémarrer le timer pour laisser le user réessayer
      _restartTimer();

      emit(TransferConfirmationState.error(message: e.message, canRetry: true));

      // Revenir à waiting
      emit(
        TransferConfirmationState.waiting(remainingSeconds: _remainingSeconds),
      );
    } catch (e) {
      debugPrint('❌ Erreur inattendue: $e');

      _restartTimer();

      emit(
        const TransferConfirmationState.error(
          message: 'Impossible de confirmer le dépôt',
          canRetry: true,
        ),
      );

      emit(
        TransferConfirmationState.waiting(remainingSeconds: _remainingSeconds),
      );
    }
  }

  // ============================================
  // CANCEL — Juste fermer, rien en DB
  // ============================================

  Future<void> _onCancel(
    _Cancel event,
    Emitter<TransferConfirmationState> emit,
  ) async {
    _timer?.cancel();
    debugPrint('🚫 Transfert annulé par le user — aucune transaction en DB');

    // ✅ Pas d'appel API ! Rien à annuler puisque rien n'a été créé.
    emit(const TransferConfirmationState.cancelled());
  }

  // ============================================
  // HELPERS
  // ============================================

  void _restartTimer() {
    _timer?.cancel();
    if (_remainingSeconds > 0) {
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        add(const TransferConfirmationEvent.tick());
      });
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
