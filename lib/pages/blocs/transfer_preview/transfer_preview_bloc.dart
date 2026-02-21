import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/api/api_exceptions.dart';
import '../../../data/models/finance_models.dart';
import '../../../data/repositories/transaction_repository.dart';

part 'transfer_preview_event.dart';
part 'transfer_preview_state.dart';
part 'transfer_preview_bloc.freezed.dart';

/// BLoC pour le récapitulatif de transfert.
///
/// ⚠️ Ce BLoC ne crée PLUS la transaction.
/// Il charge uniquement le preview pour affichage.
/// La création se fait dans [TransferConfirmationBloc]
/// quand le user confirme le dépôt.
class TransferPreviewBloc
    extends Bloc<TransferPreviewEvent, TransferPreviewState> {
  final TransactionRepository _transactionRepository;

  TransferPreviewBloc({required TransactionRepository transactionRepository})
    : _transactionRepository = transactionRepository,
      super(const TransferPreviewState.initial()) {
    on<TransferPreviewEvent>((event, emit) async {
      await event.map(
        loadPreview: (e) => _onLoadPreview(e, emit),
        confirmTransfer: (e) => _onConfirmTransfer(e, emit),
        retry: (e) => _onRetry(e, emit),
        reset: (e) async => emit(const TransferPreviewState.initial()),
      );
    });
  }

  /// Charge le preview (calcul côté backend)
  Future<void> _onLoadPreview(
    _LoadPreview event,
    Emitter<TransferPreviewState> emit,
  ) async {
    try {
      emit(const TransferPreviewState.loading());

      final preview = await _transactionRepository.getTransferPreview(
        fromCountryId: event.fromCountryId,
        toCountryId: event.toCountryId,
        amount: event.amount,
        includeFee: event.includeFee,
        paymentTypeId: event.paymentTypeId,
        receivingTypeId: event.receivingTypeId,
        recipientName: event.recipientName,
        recipientPhone: event.recipientPhone,
      );

      debugPrint('✅ Preview loaded: ${preview.transferSummary}');
      emit(TransferPreviewState.loaded(preview: preview));
    } on ApiException catch (e) {
      debugPrint('❌ Load preview error: ${e.message}');
      emit(
        TransferPreviewState.error(
          message: e.message,
          lastRequest: _buildRequest(event),
        ),
      );
    } catch (e) {
      debugPrint('❌ Unexpected error: $e');
      emit(
        TransferPreviewState.error(
          message: 'Impossible de charger le récapitulatif',
          lastRequest: _buildRequest(event),
        ),
      );
    }
  }

  /// ✅ CHANGEMENT PRINCIPAL: On ne crée plus la transaction ici !
  /// On émet juste [confirmed] pour déclencher la navigation
  /// vers la page de succès avec le preview.
  Future<void> _onConfirmTransfer(
    _ConfirmTransfer event,
    Emitter<TransferPreviewState> emit,
  ) async {
    final currentState = state;
    if (currentState is! TransferPreviewLoaded) return;

    final preview = currentState.preview;

    // Validation locale uniquement
    if (!preview.isValid) {
      emit(
        TransferPreviewState.error(
          message: 'Le récapitulatif du transfert est invalide',
          lastRequest: null,
        ),
      );
      return;
    }

    // ✅ Pas d'appel API — juste navigation vers la success page
    emit(TransferPreviewState.confirmed(preview: preview));
  }

  Future<void> _onRetry(
    _Retry event,
    Emitter<TransferPreviewState> emit,
  ) async {
    final currentState = state;
    if (currentState is! TransferPreviewError) return;

    final req = currentState.lastRequest;
    if (req == null) return;

    add(
      TransferPreviewEvent.loadPreview(
        fromCountryId: req.fromCountryId,
        toCountryId: req.toCountryId,
        amount: req.amount,
        includeFee: req.includeFee,
        paymentTypeId: req.paymentTypeId,
        receivingTypeId: req.receivingTypeId,
        recipientName: req.recipientName,
        recipientPhone: req.recipientPhone,
      ),
    );
  }

  _PreviewRequest _buildRequest(_LoadPreview e) => _PreviewRequest(
    fromCountryId: e.fromCountryId,
    toCountryId: e.toCountryId,
    amount: e.amount,
    includeFee: e.includeFee,
    paymentTypeId: e.paymentTypeId,
    receivingTypeId: e.receivingTypeId,
    recipientName: e.recipientName,
    recipientPhone: e.recipientPhone,
  );
}

class _PreviewRequest {
  final String fromCountryId;
  final String toCountryId;
  final double amount;
  final bool includeFee;
  final String paymentTypeId;
  final String receivingTypeId;
  final String recipientName;
  final String recipientPhone;

  const _PreviewRequest({
    required this.fromCountryId,
    required this.toCountryId,
    required this.amount,
    required this.includeFee,
    required this.paymentTypeId,
    required this.receivingTypeId,
    required this.recipientName,
    required this.recipientPhone,
  });
}
