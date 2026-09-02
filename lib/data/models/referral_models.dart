import 'package:freezed_annotation/freezed_annotation.dart';

part 'referral_models.freezed.dart';
part 'referral_models.g.dart';

// =============================================================================
// REFERRAL CODE CHECK
// =============================================================================

@freezed
class ReferralCodeCheck with _$ReferralCodeCheck {
  const factory ReferralCodeCheck({
    required bool valid,
    String? referrerName,
    required String message,
  }) = _ReferralCodeCheck;

  factory ReferralCodeCheck.fromJson(Map<String, dynamic> json) =>
      _$ReferralCodeCheckFromJson(json);
}

// =============================================================================
// REFERRAL REWARD
// =============================================================================

@freezed
class ReferralReward with _$ReferralReward {
  const factory ReferralReward({
    required String id,
    @JsonKey(name: 'referral_id') required String referralId,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'reward_type')
    required String rewardType, // REFERRER ou REFEREE
    @JsonKey(name: 'amount') required double amount,
    @JsonKey(name: 'currency_code') required String currencyCode,
    @JsonKey(name: 'status')
    required String status, // PENDING, AVAILABLE, USED, EXPIRED
    @JsonKey(name: 'applied_to_transaction_id') String? appliedToTransactionId,
    @JsonKey(name: 'applied_at') String? appliedAt,
    @JsonKey(name: 'expires_at') String? expiresAt,
    @JsonKey(name: 'created_at') required String createdAt,
  }) = _ReferralReward;

  factory ReferralReward.fromJson(Map<String, dynamic> json) =>
      _$ReferralRewardFromJson(json);
}

// =============================================================================
// REFERRAL FILLEUL (dans les stats)
// =============================================================================

@freezed
class ReferralFilleul with _$ReferralFilleul {
  const factory ReferralFilleul({
    required String refereeName,
    required String status,
    String? createdAt,
    String? qualifiedAt,
  }) = _ReferralFilleul;

  factory ReferralFilleul.fromJson(Map<String, dynamic> json) =>
      _$ReferralFilleulFromJson(json);
}

// =============================================================================
// REFERRAL REWARDS SUMMARY (nested in stats)
// =============================================================================

@freezed
class ReferralRewardsSummary with _$ReferralRewardsSummary {
  const factory ReferralRewardsSummary({
    @JsonKey(name: 'available') required List<ReferralRewardItem> available,
    @JsonKey(name: 'total_earned') required double totalEarned,
    @JsonKey(name: 'total_available') required double totalAvailable,
  }) = _ReferralRewardsSummary;

  factory ReferralRewardsSummary.fromJson(Map<String, dynamic> json) =>
      _$ReferralRewardsSummaryFromJson(json);
}

@freezed
class ReferralRewardItem with _$ReferralRewardItem {
  const factory ReferralRewardItem({
    required String id,
    required double amount,
    @JsonKey(name: 'currency_code') required String currencyCode,
    @JsonKey(name: 'reward_type') required String type,
    @JsonKey(name: 'expires_at') String? expiresAt,
  }) = _ReferralRewardItem;

  factory ReferralRewardItem.fromJson(Map<String, dynamic> json) =>
      _$ReferralRewardItemFromJson(json);
}

// =============================================================================
// REFERRAL STATS (page profil)
// =============================================================================

@freezed
class ReferralStats with _$ReferralStats {
  const factory ReferralStats({
    @JsonKey(name: 'referral_code') required String referralCode,
    @JsonKey(name: 'total_referrals') required int totalReferrals,
    @JsonKey(name: 'pending') required int pending,
    @JsonKey(name: 'qualified') required int qualified,
    @JsonKey(name: 'rewards') required ReferralRewardsSummary rewards,
    @JsonKey(name: 'filleuls') required List<ReferralFilleul> filleuls,
  }) = _ReferralStats;

  factory ReferralStats.fromJson(Map<String, dynamic> json) =>
      _$ReferralStatsFromJson(json);
}

// =============================================================================
// MY REFERRAL CODE RESPONSE
// =============================================================================

@freezed
class MyReferralCode with _$MyReferralCode {
  const factory MyReferralCode({
    @JsonKey(name: 'referral_code') required String referralCode,
    @JsonKey(name: 'share_message') required String shareMessage,
  }) = _MyReferralCode;

  factory MyReferralCode.fromJson(Map<String, dynamic> json) =>
      _$MyReferralCodeFromJson(json);
}
