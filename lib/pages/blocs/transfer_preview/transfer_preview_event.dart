part of 'transfer_preview_bloc.dart';

// ============================================
// EVENTS
// ============================================

@freezed
class TransferPreviewEvent with _$TransferPreviewEvent {
  /// Charge le preview complet du transfert
  ///
  /// Cet événement est déclenché quand l'utilisateur arrive sur
  /// l'écran de récapitulatif avec toutes les informations nécessaires
  const factory TransferPreviewEvent.loadPreview({
    required String fromCountryId,
    required String toCountryId,
    required double amount,
    required bool includeFee,
    required String paymentTypeId,
    required String receivingTypeId,
    required String recipientName,
    required String recipientPhone,
  }) = _LoadPreview;

  /// Confirme le transfert et crée la transaction
  ///
  /// User confirme le recap -> navigation (Pas de creation en DB)
  const factory TransferPreviewEvent.confirmTransfer() = _ConfirmTransfer;

  /// Réessaye de charger le preview en cas d'erreur
  ///
  /// Utilise les paramètres de la dernière requête pour réessayer
  const factory TransferPreviewEvent.retry() = _Retry;

  /// Réinitialise le BLoC à son état initial
  ///
  /// Utile pour nettoyer l'état après un transfert réussi
  /// ou quand l'utilisateur quitte l'écran
  const factory TransferPreviewEvent.reset() = _Reset;
}
