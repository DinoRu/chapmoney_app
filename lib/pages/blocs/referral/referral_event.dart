part of 'referral_bloc.dart';

// =============================================================================
// EVENTS
// =============================================================================

@freezed
class ReferralEvent with _$ReferralEvent {
  /// Charger le code + stats + rewards
  const factory ReferralEvent.load() = _Load;

  /// Rafraîchir les stats
  const factory ReferralEvent.refresh() = _Refresh;

  /// Vérifier un code (formulaire inscription)
  const factory ReferralEvent.checkCode(String code) = _CheckCode;

  /// Reset la vérification de code
  const factory ReferralEvent.resetCodeCheck() = _ResetCodeCheck;
}
