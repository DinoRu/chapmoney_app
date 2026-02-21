import 'dart:async';

/// Bus d'événements global pour notifier les BLoCs entre eux.
///
/// Utilisé pour déclencher un refresh de l'historique
/// quand un transfert est complété, sans coupler les BLoCs.
///
/// Usage:
///    Émettre (dans TransferConfirmationBloc)
///   TransferEventBus.instance.notifyTransferCompleted();
///
///    Écouter (dans TransferHistoryBloc)
///   TransferEventBus.instance.onTransferCompleted.listen((_) => refresh());
///
///
class TransferEventBus {
  TransferEventBus._();
  static final TransferEventBus instance = TransferEventBus._();

  final _transferCompletedController = StreamController<void>.broadcast();

  /// Stream écouté par TransferHistoryBloc
  Stream<void> get onTransferCompleted => _transferCompletedController.stream;

  /// Appelé quand un transfert est confirmé avec succès
  void notifyTransferCompleted() {
    _transferCompletedController.add(null);
  }

  void dispose() {
    _transferCompletedController.close();
  }
}
