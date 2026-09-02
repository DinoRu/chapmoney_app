// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'referral_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ReferralCodeCheck _$ReferralCodeCheckFromJson(Map<String, dynamic> json) {
  return _ReferralCodeCheck.fromJson(json);
}

/// @nodoc
mixin _$ReferralCodeCheck {
  bool get valid => throw _privateConstructorUsedError;
  String? get referrerName => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this ReferralCodeCheck to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReferralCodeCheck
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReferralCodeCheckCopyWith<ReferralCodeCheck> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReferralCodeCheckCopyWith<$Res> {
  factory $ReferralCodeCheckCopyWith(
    ReferralCodeCheck value,
    $Res Function(ReferralCodeCheck) then,
  ) = _$ReferralCodeCheckCopyWithImpl<$Res, ReferralCodeCheck>;
  @useResult
  $Res call({bool valid, String? referrerName, String message});
}

/// @nodoc
class _$ReferralCodeCheckCopyWithImpl<$Res, $Val extends ReferralCodeCheck>
    implements $ReferralCodeCheckCopyWith<$Res> {
  _$ReferralCodeCheckCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReferralCodeCheck
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? valid = null,
    Object? referrerName = freezed,
    Object? message = null,
  }) {
    return _then(
      _value.copyWith(
            valid: null == valid
                ? _value.valid
                : valid // ignore: cast_nullable_to_non_nullable
                      as bool,
            referrerName: freezed == referrerName
                ? _value.referrerName
                : referrerName // ignore: cast_nullable_to_non_nullable
                      as String?,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReferralCodeCheckImplCopyWith<$Res>
    implements $ReferralCodeCheckCopyWith<$Res> {
  factory _$$ReferralCodeCheckImplCopyWith(
    _$ReferralCodeCheckImpl value,
    $Res Function(_$ReferralCodeCheckImpl) then,
  ) = __$$ReferralCodeCheckImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool valid, String? referrerName, String message});
}

/// @nodoc
class __$$ReferralCodeCheckImplCopyWithImpl<$Res>
    extends _$ReferralCodeCheckCopyWithImpl<$Res, _$ReferralCodeCheckImpl>
    implements _$$ReferralCodeCheckImplCopyWith<$Res> {
  __$$ReferralCodeCheckImplCopyWithImpl(
    _$ReferralCodeCheckImpl _value,
    $Res Function(_$ReferralCodeCheckImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReferralCodeCheck
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? valid = null,
    Object? referrerName = freezed,
    Object? message = null,
  }) {
    return _then(
      _$ReferralCodeCheckImpl(
        valid: null == valid
            ? _value.valid
            : valid // ignore: cast_nullable_to_non_nullable
                  as bool,
        referrerName: freezed == referrerName
            ? _value.referrerName
            : referrerName // ignore: cast_nullable_to_non_nullable
                  as String?,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReferralCodeCheckImpl implements _ReferralCodeCheck {
  const _$ReferralCodeCheckImpl({
    required this.valid,
    this.referrerName,
    required this.message,
  });

  factory _$ReferralCodeCheckImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReferralCodeCheckImplFromJson(json);

  @override
  final bool valid;
  @override
  final String? referrerName;
  @override
  final String message;

  @override
  String toString() {
    return 'ReferralCodeCheck(valid: $valid, referrerName: $referrerName, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReferralCodeCheckImpl &&
            (identical(other.valid, valid) || other.valid == valid) &&
            (identical(other.referrerName, referrerName) ||
                other.referrerName == referrerName) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, valid, referrerName, message);

  /// Create a copy of ReferralCodeCheck
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReferralCodeCheckImplCopyWith<_$ReferralCodeCheckImpl> get copyWith =>
      __$$ReferralCodeCheckImplCopyWithImpl<_$ReferralCodeCheckImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ReferralCodeCheckImplToJson(this);
  }
}

abstract class _ReferralCodeCheck implements ReferralCodeCheck {
  const factory _ReferralCodeCheck({
    required final bool valid,
    final String? referrerName,
    required final String message,
  }) = _$ReferralCodeCheckImpl;

  factory _ReferralCodeCheck.fromJson(Map<String, dynamic> json) =
      _$ReferralCodeCheckImpl.fromJson;

  @override
  bool get valid;
  @override
  String? get referrerName;
  @override
  String get message;

  /// Create a copy of ReferralCodeCheck
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReferralCodeCheckImplCopyWith<_$ReferralCodeCheckImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ReferralReward _$ReferralRewardFromJson(Map<String, dynamic> json) {
  return _ReferralReward.fromJson(json);
}

/// @nodoc
mixin _$ReferralReward {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'referral_id')
  String get referralId => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'reward_type')
  String get rewardType => throw _privateConstructorUsedError; // REFERRER ou REFEREE
  @JsonKey(name: 'amount')
  double get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'currency_code')
  String get currencyCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  String get status => throw _privateConstructorUsedError; // PENDING, AVAILABLE, USED, EXPIRED
  @JsonKey(name: 'applied_to_transaction_id')
  String? get appliedToTransactionId => throw _privateConstructorUsedError;
  @JsonKey(name: 'applied_at')
  String? get appliedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'expires_at')
  String? get expiresAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String get createdAt => throw _privateConstructorUsedError;

  /// Serializes this ReferralReward to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReferralReward
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReferralRewardCopyWith<ReferralReward> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReferralRewardCopyWith<$Res> {
  factory $ReferralRewardCopyWith(
    ReferralReward value,
    $Res Function(ReferralReward) then,
  ) = _$ReferralRewardCopyWithImpl<$Res, ReferralReward>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'referral_id') String referralId,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'reward_type') String rewardType,
    @JsonKey(name: 'amount') double amount,
    @JsonKey(name: 'currency_code') String currencyCode,
    @JsonKey(name: 'status') String status,
    @JsonKey(name: 'applied_to_transaction_id') String? appliedToTransactionId,
    @JsonKey(name: 'applied_at') String? appliedAt,
    @JsonKey(name: 'expires_at') String? expiresAt,
    @JsonKey(name: 'created_at') String createdAt,
  });
}

/// @nodoc
class _$ReferralRewardCopyWithImpl<$Res, $Val extends ReferralReward>
    implements $ReferralRewardCopyWith<$Res> {
  _$ReferralRewardCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReferralReward
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? referralId = null,
    Object? userId = null,
    Object? rewardType = null,
    Object? amount = null,
    Object? currencyCode = null,
    Object? status = null,
    Object? appliedToTransactionId = freezed,
    Object? appliedAt = freezed,
    Object? expiresAt = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            referralId: null == referralId
                ? _value.referralId
                : referralId // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            rewardType: null == rewardType
                ? _value.rewardType
                : rewardType // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            currencyCode: null == currencyCode
                ? _value.currencyCode
                : currencyCode // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            appliedToTransactionId: freezed == appliedToTransactionId
                ? _value.appliedToTransactionId
                : appliedToTransactionId // ignore: cast_nullable_to_non_nullable
                      as String?,
            appliedAt: freezed == appliedAt
                ? _value.appliedAt
                : appliedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            expiresAt: freezed == expiresAt
                ? _value.expiresAt
                : expiresAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReferralRewardImplCopyWith<$Res>
    implements $ReferralRewardCopyWith<$Res> {
  factory _$$ReferralRewardImplCopyWith(
    _$ReferralRewardImpl value,
    $Res Function(_$ReferralRewardImpl) then,
  ) = __$$ReferralRewardImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'referral_id') String referralId,
    @JsonKey(name: 'user_id') String userId,
    @JsonKey(name: 'reward_type') String rewardType,
    @JsonKey(name: 'amount') double amount,
    @JsonKey(name: 'currency_code') String currencyCode,
    @JsonKey(name: 'status') String status,
    @JsonKey(name: 'applied_to_transaction_id') String? appliedToTransactionId,
    @JsonKey(name: 'applied_at') String? appliedAt,
    @JsonKey(name: 'expires_at') String? expiresAt,
    @JsonKey(name: 'created_at') String createdAt,
  });
}

/// @nodoc
class __$$ReferralRewardImplCopyWithImpl<$Res>
    extends _$ReferralRewardCopyWithImpl<$Res, _$ReferralRewardImpl>
    implements _$$ReferralRewardImplCopyWith<$Res> {
  __$$ReferralRewardImplCopyWithImpl(
    _$ReferralRewardImpl _value,
    $Res Function(_$ReferralRewardImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReferralReward
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? referralId = null,
    Object? userId = null,
    Object? rewardType = null,
    Object? amount = null,
    Object? currencyCode = null,
    Object? status = null,
    Object? appliedToTransactionId = freezed,
    Object? appliedAt = freezed,
    Object? expiresAt = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _$ReferralRewardImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        referralId: null == referralId
            ? _value.referralId
            : referralId // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        rewardType: null == rewardType
            ? _value.rewardType
            : rewardType // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        currencyCode: null == currencyCode
            ? _value.currencyCode
            : currencyCode // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        appliedToTransactionId: freezed == appliedToTransactionId
            ? _value.appliedToTransactionId
            : appliedToTransactionId // ignore: cast_nullable_to_non_nullable
                  as String?,
        appliedAt: freezed == appliedAt
            ? _value.appliedAt
            : appliedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        expiresAt: freezed == expiresAt
            ? _value.expiresAt
            : expiresAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReferralRewardImpl implements _ReferralReward {
  const _$ReferralRewardImpl({
    required this.id,
    @JsonKey(name: 'referral_id') required this.referralId,
    @JsonKey(name: 'user_id') required this.userId,
    @JsonKey(name: 'reward_type') required this.rewardType,
    @JsonKey(name: 'amount') required this.amount,
    @JsonKey(name: 'currency_code') required this.currencyCode,
    @JsonKey(name: 'status') required this.status,
    @JsonKey(name: 'applied_to_transaction_id') this.appliedToTransactionId,
    @JsonKey(name: 'applied_at') this.appliedAt,
    @JsonKey(name: 'expires_at') this.expiresAt,
    @JsonKey(name: 'created_at') required this.createdAt,
  });

  factory _$ReferralRewardImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReferralRewardImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'referral_id')
  final String referralId;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'reward_type')
  final String rewardType;
  // REFERRER ou REFEREE
  @override
  @JsonKey(name: 'amount')
  final double amount;
  @override
  @JsonKey(name: 'currency_code')
  final String currencyCode;
  @override
  @JsonKey(name: 'status')
  final String status;
  // PENDING, AVAILABLE, USED, EXPIRED
  @override
  @JsonKey(name: 'applied_to_transaction_id')
  final String? appliedToTransactionId;
  @override
  @JsonKey(name: 'applied_at')
  final String? appliedAt;
  @override
  @JsonKey(name: 'expires_at')
  final String? expiresAt;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;

  @override
  String toString() {
    return 'ReferralReward(id: $id, referralId: $referralId, userId: $userId, rewardType: $rewardType, amount: $amount, currencyCode: $currencyCode, status: $status, appliedToTransactionId: $appliedToTransactionId, appliedAt: $appliedAt, expiresAt: $expiresAt, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReferralRewardImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.referralId, referralId) ||
                other.referralId == referralId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.rewardType, rewardType) ||
                other.rewardType == rewardType) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currencyCode, currencyCode) ||
                other.currencyCode == currencyCode) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.appliedToTransactionId, appliedToTransactionId) ||
                other.appliedToTransactionId == appliedToTransactionId) &&
            (identical(other.appliedAt, appliedAt) ||
                other.appliedAt == appliedAt) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    referralId,
    userId,
    rewardType,
    amount,
    currencyCode,
    status,
    appliedToTransactionId,
    appliedAt,
    expiresAt,
    createdAt,
  );

  /// Create a copy of ReferralReward
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReferralRewardImplCopyWith<_$ReferralRewardImpl> get copyWith =>
      __$$ReferralRewardImplCopyWithImpl<_$ReferralRewardImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ReferralRewardImplToJson(this);
  }
}

abstract class _ReferralReward implements ReferralReward {
  const factory _ReferralReward({
    required final String id,
    @JsonKey(name: 'referral_id') required final String referralId,
    @JsonKey(name: 'user_id') required final String userId,
    @JsonKey(name: 'reward_type') required final String rewardType,
    @JsonKey(name: 'amount') required final double amount,
    @JsonKey(name: 'currency_code') required final String currencyCode,
    @JsonKey(name: 'status') required final String status,
    @JsonKey(name: 'applied_to_transaction_id')
    final String? appliedToTransactionId,
    @JsonKey(name: 'applied_at') final String? appliedAt,
    @JsonKey(name: 'expires_at') final String? expiresAt,
    @JsonKey(name: 'created_at') required final String createdAt,
  }) = _$ReferralRewardImpl;

  factory _ReferralReward.fromJson(Map<String, dynamic> json) =
      _$ReferralRewardImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'referral_id')
  String get referralId;
  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'reward_type')
  String get rewardType; // REFERRER ou REFEREE
  @override
  @JsonKey(name: 'amount')
  double get amount;
  @override
  @JsonKey(name: 'currency_code')
  String get currencyCode;
  @override
  @JsonKey(name: 'status')
  String get status; // PENDING, AVAILABLE, USED, EXPIRED
  @override
  @JsonKey(name: 'applied_to_transaction_id')
  String? get appliedToTransactionId;
  @override
  @JsonKey(name: 'applied_at')
  String? get appliedAt;
  @override
  @JsonKey(name: 'expires_at')
  String? get expiresAt;
  @override
  @JsonKey(name: 'created_at')
  String get createdAt;

  /// Create a copy of ReferralReward
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReferralRewardImplCopyWith<_$ReferralRewardImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ReferralFilleul _$ReferralFilleulFromJson(Map<String, dynamic> json) {
  return _ReferralFilleul.fromJson(json);
}

/// @nodoc
mixin _$ReferralFilleul {
  String get refereeName => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get qualifiedAt => throw _privateConstructorUsedError;

  /// Serializes this ReferralFilleul to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReferralFilleul
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReferralFilleulCopyWith<ReferralFilleul> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReferralFilleulCopyWith<$Res> {
  factory $ReferralFilleulCopyWith(
    ReferralFilleul value,
    $Res Function(ReferralFilleul) then,
  ) = _$ReferralFilleulCopyWithImpl<$Res, ReferralFilleul>;
  @useResult
  $Res call({
    String refereeName,
    String status,
    String? createdAt,
    String? qualifiedAt,
  });
}

/// @nodoc
class _$ReferralFilleulCopyWithImpl<$Res, $Val extends ReferralFilleul>
    implements $ReferralFilleulCopyWith<$Res> {
  _$ReferralFilleulCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReferralFilleul
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? refereeName = null,
    Object? status = null,
    Object? createdAt = freezed,
    Object? qualifiedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            refereeName: null == refereeName
                ? _value.refereeName
                : refereeName // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            qualifiedAt: freezed == qualifiedAt
                ? _value.qualifiedAt
                : qualifiedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReferralFilleulImplCopyWith<$Res>
    implements $ReferralFilleulCopyWith<$Res> {
  factory _$$ReferralFilleulImplCopyWith(
    _$ReferralFilleulImpl value,
    $Res Function(_$ReferralFilleulImpl) then,
  ) = __$$ReferralFilleulImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String refereeName,
    String status,
    String? createdAt,
    String? qualifiedAt,
  });
}

/// @nodoc
class __$$ReferralFilleulImplCopyWithImpl<$Res>
    extends _$ReferralFilleulCopyWithImpl<$Res, _$ReferralFilleulImpl>
    implements _$$ReferralFilleulImplCopyWith<$Res> {
  __$$ReferralFilleulImplCopyWithImpl(
    _$ReferralFilleulImpl _value,
    $Res Function(_$ReferralFilleulImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReferralFilleul
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? refereeName = null,
    Object? status = null,
    Object? createdAt = freezed,
    Object? qualifiedAt = freezed,
  }) {
    return _then(
      _$ReferralFilleulImpl(
        refereeName: null == refereeName
            ? _value.refereeName
            : refereeName // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        qualifiedAt: freezed == qualifiedAt
            ? _value.qualifiedAt
            : qualifiedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReferralFilleulImpl implements _ReferralFilleul {
  const _$ReferralFilleulImpl({
    required this.refereeName,
    required this.status,
    this.createdAt,
    this.qualifiedAt,
  });

  factory _$ReferralFilleulImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReferralFilleulImplFromJson(json);

  @override
  final String refereeName;
  @override
  final String status;
  @override
  final String? createdAt;
  @override
  final String? qualifiedAt;

  @override
  String toString() {
    return 'ReferralFilleul(refereeName: $refereeName, status: $status, createdAt: $createdAt, qualifiedAt: $qualifiedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReferralFilleulImpl &&
            (identical(other.refereeName, refereeName) ||
                other.refereeName == refereeName) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.qualifiedAt, qualifiedAt) ||
                other.qualifiedAt == qualifiedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, refereeName, status, createdAt, qualifiedAt);

  /// Create a copy of ReferralFilleul
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReferralFilleulImplCopyWith<_$ReferralFilleulImpl> get copyWith =>
      __$$ReferralFilleulImplCopyWithImpl<_$ReferralFilleulImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ReferralFilleulImplToJson(this);
  }
}

abstract class _ReferralFilleul implements ReferralFilleul {
  const factory _ReferralFilleul({
    required final String refereeName,
    required final String status,
    final String? createdAt,
    final String? qualifiedAt,
  }) = _$ReferralFilleulImpl;

  factory _ReferralFilleul.fromJson(Map<String, dynamic> json) =
      _$ReferralFilleulImpl.fromJson;

  @override
  String get refereeName;
  @override
  String get status;
  @override
  String? get createdAt;
  @override
  String? get qualifiedAt;

  /// Create a copy of ReferralFilleul
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReferralFilleulImplCopyWith<_$ReferralFilleulImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ReferralRewardsSummary _$ReferralRewardsSummaryFromJson(
  Map<String, dynamic> json,
) {
  return _ReferralRewardsSummary.fromJson(json);
}

/// @nodoc
mixin _$ReferralRewardsSummary {
  @JsonKey(name: 'available')
  List<ReferralRewardItem> get available => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_earned')
  double get totalEarned => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_available')
  double get totalAvailable => throw _privateConstructorUsedError;

  /// Serializes this ReferralRewardsSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReferralRewardsSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReferralRewardsSummaryCopyWith<ReferralRewardsSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReferralRewardsSummaryCopyWith<$Res> {
  factory $ReferralRewardsSummaryCopyWith(
    ReferralRewardsSummary value,
    $Res Function(ReferralRewardsSummary) then,
  ) = _$ReferralRewardsSummaryCopyWithImpl<$Res, ReferralRewardsSummary>;
  @useResult
  $Res call({
    @JsonKey(name: 'available') List<ReferralRewardItem> available,
    @JsonKey(name: 'total_earned') double totalEarned,
    @JsonKey(name: 'total_available') double totalAvailable,
  });
}

/// @nodoc
class _$ReferralRewardsSummaryCopyWithImpl<
  $Res,
  $Val extends ReferralRewardsSummary
>
    implements $ReferralRewardsSummaryCopyWith<$Res> {
  _$ReferralRewardsSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReferralRewardsSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? available = null,
    Object? totalEarned = null,
    Object? totalAvailable = null,
  }) {
    return _then(
      _value.copyWith(
            available: null == available
                ? _value.available
                : available // ignore: cast_nullable_to_non_nullable
                      as List<ReferralRewardItem>,
            totalEarned: null == totalEarned
                ? _value.totalEarned
                : totalEarned // ignore: cast_nullable_to_non_nullable
                      as double,
            totalAvailable: null == totalAvailable
                ? _value.totalAvailable
                : totalAvailable // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReferralRewardsSummaryImplCopyWith<$Res>
    implements $ReferralRewardsSummaryCopyWith<$Res> {
  factory _$$ReferralRewardsSummaryImplCopyWith(
    _$ReferralRewardsSummaryImpl value,
    $Res Function(_$ReferralRewardsSummaryImpl) then,
  ) = __$$ReferralRewardsSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'available') List<ReferralRewardItem> available,
    @JsonKey(name: 'total_earned') double totalEarned,
    @JsonKey(name: 'total_available') double totalAvailable,
  });
}

/// @nodoc
class __$$ReferralRewardsSummaryImplCopyWithImpl<$Res>
    extends
        _$ReferralRewardsSummaryCopyWithImpl<$Res, _$ReferralRewardsSummaryImpl>
    implements _$$ReferralRewardsSummaryImplCopyWith<$Res> {
  __$$ReferralRewardsSummaryImplCopyWithImpl(
    _$ReferralRewardsSummaryImpl _value,
    $Res Function(_$ReferralRewardsSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReferralRewardsSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? available = null,
    Object? totalEarned = null,
    Object? totalAvailable = null,
  }) {
    return _then(
      _$ReferralRewardsSummaryImpl(
        available: null == available
            ? _value._available
            : available // ignore: cast_nullable_to_non_nullable
                  as List<ReferralRewardItem>,
        totalEarned: null == totalEarned
            ? _value.totalEarned
            : totalEarned // ignore: cast_nullable_to_non_nullable
                  as double,
        totalAvailable: null == totalAvailable
            ? _value.totalAvailable
            : totalAvailable // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReferralRewardsSummaryImpl implements _ReferralRewardsSummary {
  const _$ReferralRewardsSummaryImpl({
    @JsonKey(name: 'available')
    required final List<ReferralRewardItem> available,
    @JsonKey(name: 'total_earned') required this.totalEarned,
    @JsonKey(name: 'total_available') required this.totalAvailable,
  }) : _available = available;

  factory _$ReferralRewardsSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReferralRewardsSummaryImplFromJson(json);

  final List<ReferralRewardItem> _available;
  @override
  @JsonKey(name: 'available')
  List<ReferralRewardItem> get available {
    if (_available is EqualUnmodifiableListView) return _available;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_available);
  }

  @override
  @JsonKey(name: 'total_earned')
  final double totalEarned;
  @override
  @JsonKey(name: 'total_available')
  final double totalAvailable;

  @override
  String toString() {
    return 'ReferralRewardsSummary(available: $available, totalEarned: $totalEarned, totalAvailable: $totalAvailable)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReferralRewardsSummaryImpl &&
            const DeepCollectionEquality().equals(
              other._available,
              _available,
            ) &&
            (identical(other.totalEarned, totalEarned) ||
                other.totalEarned == totalEarned) &&
            (identical(other.totalAvailable, totalAvailable) ||
                other.totalAvailable == totalAvailable));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_available),
    totalEarned,
    totalAvailable,
  );

  /// Create a copy of ReferralRewardsSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReferralRewardsSummaryImplCopyWith<_$ReferralRewardsSummaryImpl>
  get copyWith =>
      __$$ReferralRewardsSummaryImplCopyWithImpl<_$ReferralRewardsSummaryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ReferralRewardsSummaryImplToJson(this);
  }
}

abstract class _ReferralRewardsSummary implements ReferralRewardsSummary {
  const factory _ReferralRewardsSummary({
    @JsonKey(name: 'available')
    required final List<ReferralRewardItem> available,
    @JsonKey(name: 'total_earned') required final double totalEarned,
    @JsonKey(name: 'total_available') required final double totalAvailable,
  }) = _$ReferralRewardsSummaryImpl;

  factory _ReferralRewardsSummary.fromJson(Map<String, dynamic> json) =
      _$ReferralRewardsSummaryImpl.fromJson;

  @override
  @JsonKey(name: 'available')
  List<ReferralRewardItem> get available;
  @override
  @JsonKey(name: 'total_earned')
  double get totalEarned;
  @override
  @JsonKey(name: 'total_available')
  double get totalAvailable;

  /// Create a copy of ReferralRewardsSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReferralRewardsSummaryImplCopyWith<_$ReferralRewardsSummaryImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ReferralRewardItem _$ReferralRewardItemFromJson(Map<String, dynamic> json) {
  return _ReferralRewardItem.fromJson(json);
}

/// @nodoc
mixin _$ReferralRewardItem {
  String get id => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'currency_code')
  String get currencyCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'reward_type')
  String get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'expires_at')
  String? get expiresAt => throw _privateConstructorUsedError;

  /// Serializes this ReferralRewardItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReferralRewardItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReferralRewardItemCopyWith<ReferralRewardItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReferralRewardItemCopyWith<$Res> {
  factory $ReferralRewardItemCopyWith(
    ReferralRewardItem value,
    $Res Function(ReferralRewardItem) then,
  ) = _$ReferralRewardItemCopyWithImpl<$Res, ReferralRewardItem>;
  @useResult
  $Res call({
    String id,
    double amount,
    @JsonKey(name: 'currency_code') String currencyCode,
    @JsonKey(name: 'reward_type') String type,
    @JsonKey(name: 'expires_at') String? expiresAt,
  });
}

/// @nodoc
class _$ReferralRewardItemCopyWithImpl<$Res, $Val extends ReferralRewardItem>
    implements $ReferralRewardItemCopyWith<$Res> {
  _$ReferralRewardItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReferralRewardItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? amount = null,
    Object? currencyCode = null,
    Object? type = null,
    Object? expiresAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            currencyCode: null == currencyCode
                ? _value.currencyCode
                : currencyCode // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            expiresAt: freezed == expiresAt
                ? _value.expiresAt
                : expiresAt // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReferralRewardItemImplCopyWith<$Res>
    implements $ReferralRewardItemCopyWith<$Res> {
  factory _$$ReferralRewardItemImplCopyWith(
    _$ReferralRewardItemImpl value,
    $Res Function(_$ReferralRewardItemImpl) then,
  ) = __$$ReferralRewardItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    double amount,
    @JsonKey(name: 'currency_code') String currencyCode,
    @JsonKey(name: 'reward_type') String type,
    @JsonKey(name: 'expires_at') String? expiresAt,
  });
}

/// @nodoc
class __$$ReferralRewardItemImplCopyWithImpl<$Res>
    extends _$ReferralRewardItemCopyWithImpl<$Res, _$ReferralRewardItemImpl>
    implements _$$ReferralRewardItemImplCopyWith<$Res> {
  __$$ReferralRewardItemImplCopyWithImpl(
    _$ReferralRewardItemImpl _value,
    $Res Function(_$ReferralRewardItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReferralRewardItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? amount = null,
    Object? currencyCode = null,
    Object? type = null,
    Object? expiresAt = freezed,
  }) {
    return _then(
      _$ReferralRewardItemImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        currencyCode: null == currencyCode
            ? _value.currencyCode
            : currencyCode // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        expiresAt: freezed == expiresAt
            ? _value.expiresAt
            : expiresAt // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReferralRewardItemImpl implements _ReferralRewardItem {
  const _$ReferralRewardItemImpl({
    required this.id,
    required this.amount,
    @JsonKey(name: 'currency_code') required this.currencyCode,
    @JsonKey(name: 'reward_type') required this.type,
    @JsonKey(name: 'expires_at') this.expiresAt,
  });

  factory _$ReferralRewardItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReferralRewardItemImplFromJson(json);

  @override
  final String id;
  @override
  final double amount;
  @override
  @JsonKey(name: 'currency_code')
  final String currencyCode;
  @override
  @JsonKey(name: 'reward_type')
  final String type;
  @override
  @JsonKey(name: 'expires_at')
  final String? expiresAt;

  @override
  String toString() {
    return 'ReferralRewardItem(id: $id, amount: $amount, currencyCode: $currencyCode, type: $type, expiresAt: $expiresAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReferralRewardItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currencyCode, currencyCode) ||
                other.currencyCode == currencyCode) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, amount, currencyCode, type, expiresAt);

  /// Create a copy of ReferralRewardItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReferralRewardItemImplCopyWith<_$ReferralRewardItemImpl> get copyWith =>
      __$$ReferralRewardItemImplCopyWithImpl<_$ReferralRewardItemImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ReferralRewardItemImplToJson(this);
  }
}

abstract class _ReferralRewardItem implements ReferralRewardItem {
  const factory _ReferralRewardItem({
    required final String id,
    required final double amount,
    @JsonKey(name: 'currency_code') required final String currencyCode,
    @JsonKey(name: 'reward_type') required final String type,
    @JsonKey(name: 'expires_at') final String? expiresAt,
  }) = _$ReferralRewardItemImpl;

  factory _ReferralRewardItem.fromJson(Map<String, dynamic> json) =
      _$ReferralRewardItemImpl.fromJson;

  @override
  String get id;
  @override
  double get amount;
  @override
  @JsonKey(name: 'currency_code')
  String get currencyCode;
  @override
  @JsonKey(name: 'reward_type')
  String get type;
  @override
  @JsonKey(name: 'expires_at')
  String? get expiresAt;

  /// Create a copy of ReferralRewardItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReferralRewardItemImplCopyWith<_$ReferralRewardItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ReferralStats _$ReferralStatsFromJson(Map<String, dynamic> json) {
  return _ReferralStats.fromJson(json);
}

/// @nodoc
mixin _$ReferralStats {
  @JsonKey(name: 'referral_code')
  String get referralCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_referrals')
  int get totalReferrals => throw _privateConstructorUsedError;
  @JsonKey(name: 'pending')
  int get pending => throw _privateConstructorUsedError;
  @JsonKey(name: 'qualified')
  int get qualified => throw _privateConstructorUsedError;
  @JsonKey(name: 'rewards')
  ReferralRewardsSummary get rewards => throw _privateConstructorUsedError;
  @JsonKey(name: 'filleuls')
  List<ReferralFilleul> get filleuls => throw _privateConstructorUsedError;

  /// Serializes this ReferralStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReferralStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReferralStatsCopyWith<ReferralStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReferralStatsCopyWith<$Res> {
  factory $ReferralStatsCopyWith(
    ReferralStats value,
    $Res Function(ReferralStats) then,
  ) = _$ReferralStatsCopyWithImpl<$Res, ReferralStats>;
  @useResult
  $Res call({
    @JsonKey(name: 'referral_code') String referralCode,
    @JsonKey(name: 'total_referrals') int totalReferrals,
    @JsonKey(name: 'pending') int pending,
    @JsonKey(name: 'qualified') int qualified,
    @JsonKey(name: 'rewards') ReferralRewardsSummary rewards,
    @JsonKey(name: 'filleuls') List<ReferralFilleul> filleuls,
  });

  $ReferralRewardsSummaryCopyWith<$Res> get rewards;
}

/// @nodoc
class _$ReferralStatsCopyWithImpl<$Res, $Val extends ReferralStats>
    implements $ReferralStatsCopyWith<$Res> {
  _$ReferralStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReferralStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? referralCode = null,
    Object? totalReferrals = null,
    Object? pending = null,
    Object? qualified = null,
    Object? rewards = null,
    Object? filleuls = null,
  }) {
    return _then(
      _value.copyWith(
            referralCode: null == referralCode
                ? _value.referralCode
                : referralCode // ignore: cast_nullable_to_non_nullable
                      as String,
            totalReferrals: null == totalReferrals
                ? _value.totalReferrals
                : totalReferrals // ignore: cast_nullable_to_non_nullable
                      as int,
            pending: null == pending
                ? _value.pending
                : pending // ignore: cast_nullable_to_non_nullable
                      as int,
            qualified: null == qualified
                ? _value.qualified
                : qualified // ignore: cast_nullable_to_non_nullable
                      as int,
            rewards: null == rewards
                ? _value.rewards
                : rewards // ignore: cast_nullable_to_non_nullable
                      as ReferralRewardsSummary,
            filleuls: null == filleuls
                ? _value.filleuls
                : filleuls // ignore: cast_nullable_to_non_nullable
                      as List<ReferralFilleul>,
          )
          as $Val,
    );
  }

  /// Create a copy of ReferralStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReferralRewardsSummaryCopyWith<$Res> get rewards {
    return $ReferralRewardsSummaryCopyWith<$Res>(_value.rewards, (value) {
      return _then(_value.copyWith(rewards: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ReferralStatsImplCopyWith<$Res>
    implements $ReferralStatsCopyWith<$Res> {
  factory _$$ReferralStatsImplCopyWith(
    _$ReferralStatsImpl value,
    $Res Function(_$ReferralStatsImpl) then,
  ) = __$$ReferralStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'referral_code') String referralCode,
    @JsonKey(name: 'total_referrals') int totalReferrals,
    @JsonKey(name: 'pending') int pending,
    @JsonKey(name: 'qualified') int qualified,
    @JsonKey(name: 'rewards') ReferralRewardsSummary rewards,
    @JsonKey(name: 'filleuls') List<ReferralFilleul> filleuls,
  });

  @override
  $ReferralRewardsSummaryCopyWith<$Res> get rewards;
}

/// @nodoc
class __$$ReferralStatsImplCopyWithImpl<$Res>
    extends _$ReferralStatsCopyWithImpl<$Res, _$ReferralStatsImpl>
    implements _$$ReferralStatsImplCopyWith<$Res> {
  __$$ReferralStatsImplCopyWithImpl(
    _$ReferralStatsImpl _value,
    $Res Function(_$ReferralStatsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReferralStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? referralCode = null,
    Object? totalReferrals = null,
    Object? pending = null,
    Object? qualified = null,
    Object? rewards = null,
    Object? filleuls = null,
  }) {
    return _then(
      _$ReferralStatsImpl(
        referralCode: null == referralCode
            ? _value.referralCode
            : referralCode // ignore: cast_nullable_to_non_nullable
                  as String,
        totalReferrals: null == totalReferrals
            ? _value.totalReferrals
            : totalReferrals // ignore: cast_nullable_to_non_nullable
                  as int,
        pending: null == pending
            ? _value.pending
            : pending // ignore: cast_nullable_to_non_nullable
                  as int,
        qualified: null == qualified
            ? _value.qualified
            : qualified // ignore: cast_nullable_to_non_nullable
                  as int,
        rewards: null == rewards
            ? _value.rewards
            : rewards // ignore: cast_nullable_to_non_nullable
                  as ReferralRewardsSummary,
        filleuls: null == filleuls
            ? _value._filleuls
            : filleuls // ignore: cast_nullable_to_non_nullable
                  as List<ReferralFilleul>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReferralStatsImpl implements _ReferralStats {
  const _$ReferralStatsImpl({
    @JsonKey(name: 'referral_code') required this.referralCode,
    @JsonKey(name: 'total_referrals') required this.totalReferrals,
    @JsonKey(name: 'pending') required this.pending,
    @JsonKey(name: 'qualified') required this.qualified,
    @JsonKey(name: 'rewards') required this.rewards,
    @JsonKey(name: 'filleuls') required final List<ReferralFilleul> filleuls,
  }) : _filleuls = filleuls;

  factory _$ReferralStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReferralStatsImplFromJson(json);

  @override
  @JsonKey(name: 'referral_code')
  final String referralCode;
  @override
  @JsonKey(name: 'total_referrals')
  final int totalReferrals;
  @override
  @JsonKey(name: 'pending')
  final int pending;
  @override
  @JsonKey(name: 'qualified')
  final int qualified;
  @override
  @JsonKey(name: 'rewards')
  final ReferralRewardsSummary rewards;
  final List<ReferralFilleul> _filleuls;
  @override
  @JsonKey(name: 'filleuls')
  List<ReferralFilleul> get filleuls {
    if (_filleuls is EqualUnmodifiableListView) return _filleuls;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filleuls);
  }

  @override
  String toString() {
    return 'ReferralStats(referralCode: $referralCode, totalReferrals: $totalReferrals, pending: $pending, qualified: $qualified, rewards: $rewards, filleuls: $filleuls)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReferralStatsImpl &&
            (identical(other.referralCode, referralCode) ||
                other.referralCode == referralCode) &&
            (identical(other.totalReferrals, totalReferrals) ||
                other.totalReferrals == totalReferrals) &&
            (identical(other.pending, pending) || other.pending == pending) &&
            (identical(other.qualified, qualified) ||
                other.qualified == qualified) &&
            (identical(other.rewards, rewards) || other.rewards == rewards) &&
            const DeepCollectionEquality().equals(other._filleuls, _filleuls));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    referralCode,
    totalReferrals,
    pending,
    qualified,
    rewards,
    const DeepCollectionEquality().hash(_filleuls),
  );

  /// Create a copy of ReferralStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReferralStatsImplCopyWith<_$ReferralStatsImpl> get copyWith =>
      __$$ReferralStatsImplCopyWithImpl<_$ReferralStatsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReferralStatsImplToJson(this);
  }
}

abstract class _ReferralStats implements ReferralStats {
  const factory _ReferralStats({
    @JsonKey(name: 'referral_code') required final String referralCode,
    @JsonKey(name: 'total_referrals') required final int totalReferrals,
    @JsonKey(name: 'pending') required final int pending,
    @JsonKey(name: 'qualified') required final int qualified,
    @JsonKey(name: 'rewards') required final ReferralRewardsSummary rewards,
    @JsonKey(name: 'filleuls') required final List<ReferralFilleul> filleuls,
  }) = _$ReferralStatsImpl;

  factory _ReferralStats.fromJson(Map<String, dynamic> json) =
      _$ReferralStatsImpl.fromJson;

  @override
  @JsonKey(name: 'referral_code')
  String get referralCode;
  @override
  @JsonKey(name: 'total_referrals')
  int get totalReferrals;
  @override
  @JsonKey(name: 'pending')
  int get pending;
  @override
  @JsonKey(name: 'qualified')
  int get qualified;
  @override
  @JsonKey(name: 'rewards')
  ReferralRewardsSummary get rewards;
  @override
  @JsonKey(name: 'filleuls')
  List<ReferralFilleul> get filleuls;

  /// Create a copy of ReferralStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReferralStatsImplCopyWith<_$ReferralStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MyReferralCode _$MyReferralCodeFromJson(Map<String, dynamic> json) {
  return _MyReferralCode.fromJson(json);
}

/// @nodoc
mixin _$MyReferralCode {
  @JsonKey(name: 'referral_code')
  String get referralCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'share_message')
  String get shareMessage => throw _privateConstructorUsedError;

  /// Serializes this MyReferralCode to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MyReferralCode
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MyReferralCodeCopyWith<MyReferralCode> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MyReferralCodeCopyWith<$Res> {
  factory $MyReferralCodeCopyWith(
    MyReferralCode value,
    $Res Function(MyReferralCode) then,
  ) = _$MyReferralCodeCopyWithImpl<$Res, MyReferralCode>;
  @useResult
  $Res call({
    @JsonKey(name: 'referral_code') String referralCode,
    @JsonKey(name: 'share_message') String shareMessage,
  });
}

/// @nodoc
class _$MyReferralCodeCopyWithImpl<$Res, $Val extends MyReferralCode>
    implements $MyReferralCodeCopyWith<$Res> {
  _$MyReferralCodeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MyReferralCode
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? referralCode = null, Object? shareMessage = null}) {
    return _then(
      _value.copyWith(
            referralCode: null == referralCode
                ? _value.referralCode
                : referralCode // ignore: cast_nullable_to_non_nullable
                      as String,
            shareMessage: null == shareMessage
                ? _value.shareMessage
                : shareMessage // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MyReferralCodeImplCopyWith<$Res>
    implements $MyReferralCodeCopyWith<$Res> {
  factory _$$MyReferralCodeImplCopyWith(
    _$MyReferralCodeImpl value,
    $Res Function(_$MyReferralCodeImpl) then,
  ) = __$$MyReferralCodeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'referral_code') String referralCode,
    @JsonKey(name: 'share_message') String shareMessage,
  });
}

/// @nodoc
class __$$MyReferralCodeImplCopyWithImpl<$Res>
    extends _$MyReferralCodeCopyWithImpl<$Res, _$MyReferralCodeImpl>
    implements _$$MyReferralCodeImplCopyWith<$Res> {
  __$$MyReferralCodeImplCopyWithImpl(
    _$MyReferralCodeImpl _value,
    $Res Function(_$MyReferralCodeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MyReferralCode
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? referralCode = null, Object? shareMessage = null}) {
    return _then(
      _$MyReferralCodeImpl(
        referralCode: null == referralCode
            ? _value.referralCode
            : referralCode // ignore: cast_nullable_to_non_nullable
                  as String,
        shareMessage: null == shareMessage
            ? _value.shareMessage
            : shareMessage // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MyReferralCodeImpl implements _MyReferralCode {
  const _$MyReferralCodeImpl({
    @JsonKey(name: 'referral_code') required this.referralCode,
    @JsonKey(name: 'share_message') required this.shareMessage,
  });

  factory _$MyReferralCodeImpl.fromJson(Map<String, dynamic> json) =>
      _$$MyReferralCodeImplFromJson(json);

  @override
  @JsonKey(name: 'referral_code')
  final String referralCode;
  @override
  @JsonKey(name: 'share_message')
  final String shareMessage;

  @override
  String toString() {
    return 'MyReferralCode(referralCode: $referralCode, shareMessage: $shareMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MyReferralCodeImpl &&
            (identical(other.referralCode, referralCode) ||
                other.referralCode == referralCode) &&
            (identical(other.shareMessage, shareMessage) ||
                other.shareMessage == shareMessage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, referralCode, shareMessage);

  /// Create a copy of MyReferralCode
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MyReferralCodeImplCopyWith<_$MyReferralCodeImpl> get copyWith =>
      __$$MyReferralCodeImplCopyWithImpl<_$MyReferralCodeImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MyReferralCodeImplToJson(this);
  }
}

abstract class _MyReferralCode implements MyReferralCode {
  const factory _MyReferralCode({
    @JsonKey(name: 'referral_code') required final String referralCode,
    @JsonKey(name: 'share_message') required final String shareMessage,
  }) = _$MyReferralCodeImpl;

  factory _MyReferralCode.fromJson(Map<String, dynamic> json) =
      _$MyReferralCodeImpl.fromJson;

  @override
  @JsonKey(name: 'referral_code')
  String get referralCode;
  @override
  @JsonKey(name: 'share_message')
  String get shareMessage;

  /// Create a copy of MyReferralCode
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MyReferralCodeImplCopyWith<_$MyReferralCodeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
