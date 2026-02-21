part of 'transfer_preview_bloc.dart';

// ============================================
// STATES
// ============================================

@freezed
class TransferPreviewState with _$TransferPreviewState {
  /// État initial - Aucun preview chargé
  const factory TransferPreviewState.initial() = TransferPreviewInitial;

  /// Chargement du preview en cours
  const factory TransferPreviewState.loading() = TransferPreviewLoading;

  /// Preview chargé avec succès
  ///
  /// Contient toutes les informations du transfert:
  /// - Montants calculés
  /// - Informations du destinataire
  /// - Méthodes de paiement/réception
  /// - Breakdown détaillé
  const factory TransferPreviewState.loaded({
    required TransferPreviewResponse preview,
  }) = TransferPreviewLoaded;

  /// Confirmation du transfert en cours
  ///
  /// ✅ User a validé le recap -> naviguer vers success page
  /// Pas de transaction ici ! Elle sera créée plus tard
  const factory TransferPreviewState.confirmed({
    required TransferPreviewResponse preview,
  }) = TransferPreviewConfirmed;

  /// Transfert confirmé avec succès
  ///
  /// La transaction a été créée avec succès
  //   const factory TransferPreviewState.success({
  //     required TransferPreviewResponse preview,
  //     required Transaction transaction,
  //   }) = TransferPreviewSuccess;

  /// Erreur lors du chargement ou de la confirmation
  ///
  /// [message] Le message d'erreur à afficher
  /// [lastRequest] Les paramètres de la dernière requête (pour retry)
  const factory TransferPreviewState.error({
    required String message,
    _PreviewRequest? lastRequest,
  }) = TransferPreviewError;
}
