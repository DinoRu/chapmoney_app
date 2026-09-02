// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referral_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReferralCodeCheckImpl _$$ReferralCodeCheckImplFromJson(
  Map<String, dynamic> json,
) => _$ReferralCodeCheckImpl(
  valid: json['valid'] as bool,
  referrerName: json['referrerName'] as String?,
  message: json['message'] as String,
);

Map<String, dynamic> _$$ReferralCodeCheckImplToJson(
  _$ReferralCodeCheckImpl instance,
) => <String, dynamic>{
  'valid': instance.valid,
  'referrerName': instance.referrerName,
  'message': instance.message,
};

_$ReferralRewardImpl _$$ReferralRewardImplFromJson(Map<String, dynamic> json) =>
    _$ReferralRewardImpl(
      id: json['id'] as String,
      referralId: json['referral_id'] as String,
      userId: json['user_id'] as String,
      rewardType: json['reward_type'] as String,
      amount: (json['amount'] as num).toDouble(),
      currencyCode: json['currency_code'] as String,
      status: json['status'] as String,
      appliedToTransactionId: json['applied_to_transaction_id'] as String?,
      appliedAt: json['applied_at'] as String?,
      expiresAt: json['expires_at'] as String?,
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$$ReferralRewardImplToJson(
  _$ReferralRewardImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'referral_id': instance.referralId,
  'user_id': instance.userId,
  'reward_type': instance.rewardType,
  'amount': instance.amount,
  'currency_code': instance.currencyCode,
  'status': instance.status,
  'applied_to_transaction_id': instance.appliedToTransactionId,
  'applied_at': instance.appliedAt,
  'expires_at': instance.expiresAt,
  'created_at': instance.createdAt,
};

_$ReferralFilleulImpl _$$ReferralFilleulImplFromJson(
  Map<String, dynamic> json,
) => _$ReferralFilleulImpl(
  refereeName: json['refereeName'] as String,
  status: json['status'] as String,
  createdAt: json['createdAt'] as String?,
  qualifiedAt: json['qualifiedAt'] as String?,
);

Map<String, dynamic> _$$ReferralFilleulImplToJson(
  _$ReferralFilleulImpl instance,
) => <String, dynamic>{
  'refereeName': instance.refereeName,
  'status': instance.status,
  'createdAt': instance.createdAt,
  'qualifiedAt': instance.qualifiedAt,
};

_$ReferralRewardsSummaryImpl _$$ReferralRewardsSummaryImplFromJson(
  Map<String, dynamic> json,
) => _$ReferralRewardsSummaryImpl(
  available: (json['available'] as List<dynamic>)
      .map((e) => ReferralRewardItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  totalEarned: (json['total_earned'] as num).toDouble(),
  totalAvailable: (json['total_available'] as num).toDouble(),
);

Map<String, dynamic> _$$ReferralRewardsSummaryImplToJson(
  _$ReferralRewardsSummaryImpl instance,
) => <String, dynamic>{
  'available': instance.available,
  'total_earned': instance.totalEarned,
  'total_available': instance.totalAvailable,
};

_$ReferralRewardItemImpl _$$ReferralRewardItemImplFromJson(
  Map<String, dynamic> json,
) => _$ReferralRewardItemImpl(
  id: json['id'] as String,
  amount: (json['amount'] as num).toDouble(),
  currencyCode: json['currency_code'] as String,
  type: json['reward_type'] as String,
  expiresAt: json['expires_at'] as String?,
);

Map<String, dynamic> _$$ReferralRewardItemImplToJson(
  _$ReferralRewardItemImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'amount': instance.amount,
  'currency_code': instance.currencyCode,
  'reward_type': instance.type,
  'expires_at': instance.expiresAt,
};

_$ReferralStatsImpl _$$ReferralStatsImplFromJson(Map<String, dynamic> json) =>
    _$ReferralStatsImpl(
      referralCode: json['referral_code'] as String,
      totalReferrals: (json['total_referrals'] as num).toInt(),
      pending: (json['pending'] as num).toInt(),
      qualified: (json['qualified'] as num).toInt(),
      rewards: ReferralRewardsSummary.fromJson(
        json['rewards'] as Map<String, dynamic>,
      ),
      filleuls: (json['filleuls'] as List<dynamic>)
          .map((e) => ReferralFilleul.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ReferralStatsImplToJson(_$ReferralStatsImpl instance) =>
    <String, dynamic>{
      'referral_code': instance.referralCode,
      'total_referrals': instance.totalReferrals,
      'pending': instance.pending,
      'qualified': instance.qualified,
      'rewards': instance.rewards,
      'filleuls': instance.filleuls,
    };

_$MyReferralCodeImpl _$$MyReferralCodeImplFromJson(Map<String, dynamic> json) =>
    _$MyReferralCodeImpl(
      referralCode: json['referral_code'] as String,
      shareMessage: json['share_message'] as String,
    );

Map<String, dynamic> _$$MyReferralCodeImplToJson(
  _$MyReferralCodeImpl instance,
) => <String, dynamic>{
  'referral_code': instance.referralCode,
  'share_message': instance.shareMessage,
};
