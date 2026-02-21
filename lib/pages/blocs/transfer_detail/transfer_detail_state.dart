part of 'transfer_detail_bloc.dart';

// ============================================
// STATES
// ============================================

@freezed
class TransferDetailState with _$TransferDetailState {
  /// État initial
  const factory TransferDetailState.initial() = _Initial;

  /// Chargement en cours
  const factory TransferDetailState.loading() = _Loading;

  /// Transaction chargée
  const factory TransferDetailState.loaded({required Transaction transaction}) =
      TransferDetailLoaded;

  /// Erreur
  const factory TransferDetailState.error({required String message}) = _Error;
}
