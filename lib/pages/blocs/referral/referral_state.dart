part of 'referral_bloc.dart';

// =============================================================================
// STATE
// =============================================================================

@freezed
class ReferralState with _$ReferralState {
  const factory ReferralState.initial() = _Initial;

  const factory ReferralState.loading() = _Loading;

  const factory ReferralState.loaded({
    required MyReferralCode myCode,
    required ReferralStats stats,
    required List<ReferralReward> availableRewards,
  }) = ReferralLoaded;

  const factory ReferralState.error(String message) = _Error;

  // Pour la vérification de code à l'inscription
  const factory ReferralState.codeChecking() = _CodeChecking;
  const factory ReferralState.codeChecked(ReferralCodeCheck result) =
      _CodeChecked;
}
