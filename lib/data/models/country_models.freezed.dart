// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'country_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CountryWithMethods _$CountryWithMethodsFromJson(Map<String, dynamic> json) {
  return _CountryWithMethods.fromJson(json);
}

/// @nodoc
mixin _$CountryWithMethods {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'code_iso')
  String get codeIso => throw _privateConstructorUsedError;
  @JsonKey(name: 'can_send')
  bool get canSend => throw _privateConstructorUsedError;
  @JsonKey(name: 'phone_pattern')
  String? get phonePattern => throw _privateConstructorUsedError; // ← Ajouté !
  Currency? get currency => throw _privateConstructorUsedError;
  @JsonKey(name: 'payment_types')
  List<PaymentType> get paymentTypes => throw _privateConstructorUsedError;
  @JsonKey(name: 'receiving_types')
  List<ReceivingType> get receivingTypes => throw _privateConstructorUsedError;

  /// Serializes this CountryWithMethods to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CountryWithMethods
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CountryWithMethodsCopyWith<CountryWithMethods> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CountryWithMethodsCopyWith<$Res> {
  factory $CountryWithMethodsCopyWith(
    CountryWithMethods value,
    $Res Function(CountryWithMethods) then,
  ) = _$CountryWithMethodsCopyWithImpl<$Res, CountryWithMethods>;
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(name: 'code_iso') String codeIso,
    @JsonKey(name: 'can_send') bool canSend,
    @JsonKey(name: 'phone_pattern') String? phonePattern,
    Currency? currency,
    @JsonKey(name: 'payment_types') List<PaymentType> paymentTypes,
    @JsonKey(name: 'receiving_types') List<ReceivingType> receivingTypes,
  });

  $CurrencyCopyWith<$Res>? get currency;
}

/// @nodoc
class _$CountryWithMethodsCopyWithImpl<$Res, $Val extends CountryWithMethods>
    implements $CountryWithMethodsCopyWith<$Res> {
  _$CountryWithMethodsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CountryWithMethods
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? codeIso = null,
    Object? canSend = null,
    Object? phonePattern = freezed,
    Object? currency = freezed,
    Object? paymentTypes = null,
    Object? receivingTypes = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            codeIso: null == codeIso
                ? _value.codeIso
                : codeIso // ignore: cast_nullable_to_non_nullable
                      as String,
            canSend: null == canSend
                ? _value.canSend
                : canSend // ignore: cast_nullable_to_non_nullable
                      as bool,
            phonePattern: freezed == phonePattern
                ? _value.phonePattern
                : phonePattern // ignore: cast_nullable_to_non_nullable
                      as String?,
            currency: freezed == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as Currency?,
            paymentTypes: null == paymentTypes
                ? _value.paymentTypes
                : paymentTypes // ignore: cast_nullable_to_non_nullable
                      as List<PaymentType>,
            receivingTypes: null == receivingTypes
                ? _value.receivingTypes
                : receivingTypes // ignore: cast_nullable_to_non_nullable
                      as List<ReceivingType>,
          )
          as $Val,
    );
  }

  /// Create a copy of CountryWithMethods
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CurrencyCopyWith<$Res>? get currency {
    if (_value.currency == null) {
      return null;
    }

    return $CurrencyCopyWith<$Res>(_value.currency!, (value) {
      return _then(_value.copyWith(currency: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CountryWithMethodsImplCopyWith<$Res>
    implements $CountryWithMethodsCopyWith<$Res> {
  factory _$$CountryWithMethodsImplCopyWith(
    _$CountryWithMethodsImpl value,
    $Res Function(_$CountryWithMethodsImpl) then,
  ) = __$$CountryWithMethodsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(name: 'code_iso') String codeIso,
    @JsonKey(name: 'can_send') bool canSend,
    @JsonKey(name: 'phone_pattern') String? phonePattern,
    Currency? currency,
    @JsonKey(name: 'payment_types') List<PaymentType> paymentTypes,
    @JsonKey(name: 'receiving_types') List<ReceivingType> receivingTypes,
  });

  @override
  $CurrencyCopyWith<$Res>? get currency;
}

/// @nodoc
class __$$CountryWithMethodsImplCopyWithImpl<$Res>
    extends _$CountryWithMethodsCopyWithImpl<$Res, _$CountryWithMethodsImpl>
    implements _$$CountryWithMethodsImplCopyWith<$Res> {
  __$$CountryWithMethodsImplCopyWithImpl(
    _$CountryWithMethodsImpl _value,
    $Res Function(_$CountryWithMethodsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CountryWithMethods
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? codeIso = null,
    Object? canSend = null,
    Object? phonePattern = freezed,
    Object? currency = freezed,
    Object? paymentTypes = null,
    Object? receivingTypes = null,
  }) {
    return _then(
      _$CountryWithMethodsImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        codeIso: null == codeIso
            ? _value.codeIso
            : codeIso // ignore: cast_nullable_to_non_nullable
                  as String,
        canSend: null == canSend
            ? _value.canSend
            : canSend // ignore: cast_nullable_to_non_nullable
                  as bool,
        phonePattern: freezed == phonePattern
            ? _value.phonePattern
            : phonePattern // ignore: cast_nullable_to_non_nullable
                  as String?,
        currency: freezed == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as Currency?,
        paymentTypes: null == paymentTypes
            ? _value._paymentTypes
            : paymentTypes // ignore: cast_nullable_to_non_nullable
                  as List<PaymentType>,
        receivingTypes: null == receivingTypes
            ? _value._receivingTypes
            : receivingTypes // ignore: cast_nullable_to_non_nullable
                  as List<ReceivingType>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CountryWithMethodsImpl extends _CountryWithMethods {
  const _$CountryWithMethodsImpl({
    required this.id,
    required this.name,
    @JsonKey(name: 'code_iso') required this.codeIso,
    @JsonKey(name: 'can_send') required this.canSend,
    @JsonKey(name: 'phone_pattern') this.phonePattern,
    this.currency,
    @JsonKey(name: 'payment_types')
    final List<PaymentType> paymentTypes = const [],
    @JsonKey(name: 'receiving_types')
    final List<ReceivingType> receivingTypes = const [],
  }) : _paymentTypes = paymentTypes,
       _receivingTypes = receivingTypes,
       super._();

  factory _$CountryWithMethodsImpl.fromJson(Map<String, dynamic> json) =>
      _$$CountryWithMethodsImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey(name: 'code_iso')
  final String codeIso;
  @override
  @JsonKey(name: 'can_send')
  final bool canSend;
  @override
  @JsonKey(name: 'phone_pattern')
  final String? phonePattern;
  // ← Ajouté !
  @override
  final Currency? currency;
  final List<PaymentType> _paymentTypes;
  @override
  @JsonKey(name: 'payment_types')
  List<PaymentType> get paymentTypes {
    if (_paymentTypes is EqualUnmodifiableListView) return _paymentTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_paymentTypes);
  }

  final List<ReceivingType> _receivingTypes;
  @override
  @JsonKey(name: 'receiving_types')
  List<ReceivingType> get receivingTypes {
    if (_receivingTypes is EqualUnmodifiableListView) return _receivingTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_receivingTypes);
  }

  @override
  String toString() {
    return 'CountryWithMethods(id: $id, name: $name, codeIso: $codeIso, canSend: $canSend, phonePattern: $phonePattern, currency: $currency, paymentTypes: $paymentTypes, receivingTypes: $receivingTypes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CountryWithMethodsImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.codeIso, codeIso) || other.codeIso == codeIso) &&
            (identical(other.canSend, canSend) || other.canSend == canSend) &&
            (identical(other.phonePattern, phonePattern) ||
                other.phonePattern == phonePattern) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            const DeepCollectionEquality().equals(
              other._paymentTypes,
              _paymentTypes,
            ) &&
            const DeepCollectionEquality().equals(
              other._receivingTypes,
              _receivingTypes,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    codeIso,
    canSend,
    phonePattern,
    currency,
    const DeepCollectionEquality().hash(_paymentTypes),
    const DeepCollectionEquality().hash(_receivingTypes),
  );

  /// Create a copy of CountryWithMethods
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CountryWithMethodsImplCopyWith<_$CountryWithMethodsImpl> get copyWith =>
      __$$CountryWithMethodsImplCopyWithImpl<_$CountryWithMethodsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CountryWithMethodsImplToJson(this);
  }
}

abstract class _CountryWithMethods extends CountryWithMethods {
  const factory _CountryWithMethods({
    required final String id,
    required final String name,
    @JsonKey(name: 'code_iso') required final String codeIso,
    @JsonKey(name: 'can_send') required final bool canSend,
    @JsonKey(name: 'phone_pattern') final String? phonePattern,
    final Currency? currency,
    @JsonKey(name: 'payment_types') final List<PaymentType> paymentTypes,
    @JsonKey(name: 'receiving_types') final List<ReceivingType> receivingTypes,
  }) = _$CountryWithMethodsImpl;
  const _CountryWithMethods._() : super._();

  factory _CountryWithMethods.fromJson(Map<String, dynamic> json) =
      _$CountryWithMethodsImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'code_iso')
  String get codeIso;
  @override
  @JsonKey(name: 'can_send')
  bool get canSend;
  @override
  @JsonKey(name: 'phone_pattern')
  String? get phonePattern; // ← Ajouté !
  @override
  Currency? get currency;
  @override
  @JsonKey(name: 'payment_types')
  List<PaymentType> get paymentTypes;
  @override
  @JsonKey(name: 'receiving_types')
  List<ReceivingType> get receivingTypes;

  /// Create a copy of CountryWithMethods
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CountryWithMethodsImplCopyWith<_$CountryWithMethodsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PaymentType _$PaymentTypeFromJson(Map<String, dynamic> json) {
  return _PaymentType.fromJson(json);
}

/// @nodoc
mixin _$PaymentType {
  String get id => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'owner_full_name')
  String get ownerFullName => throw _privateConstructorUsedError;
  @JsonKey(name: 'phone_number')
  String? get phoneNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'account_number')
  String? get accountNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'country_id')
  String get countryId => throw _privateConstructorUsedError;

  /// Serializes this PaymentType to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaymentType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentTypeCopyWith<PaymentType> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentTypeCopyWith<$Res> {
  factory $PaymentTypeCopyWith(
    PaymentType value,
    $Res Function(PaymentType) then,
  ) = _$PaymentTypeCopyWithImpl<$Res, PaymentType>;
  @useResult
  $Res call({
    String id,
    String type,
    @JsonKey(name: 'owner_full_name') String ownerFullName,
    @JsonKey(name: 'phone_number') String? phoneNumber,
    @JsonKey(name: 'account_number') String? accountNumber,
    @JsonKey(name: 'country_id') String countryId,
  });
}

/// @nodoc
class _$PaymentTypeCopyWithImpl<$Res, $Val extends PaymentType>
    implements $PaymentTypeCopyWith<$Res> {
  _$PaymentTypeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentType
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? ownerFullName = null,
    Object? phoneNumber = freezed,
    Object? accountNumber = freezed,
    Object? countryId = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            ownerFullName: null == ownerFullName
                ? _value.ownerFullName
                : ownerFullName // ignore: cast_nullable_to_non_nullable
                      as String,
            phoneNumber: freezed == phoneNumber
                ? _value.phoneNumber
                : phoneNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            accountNumber: freezed == accountNumber
                ? _value.accountNumber
                : accountNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            countryId: null == countryId
                ? _value.countryId
                : countryId // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PaymentTypeImplCopyWith<$Res>
    implements $PaymentTypeCopyWith<$Res> {
  factory _$$PaymentTypeImplCopyWith(
    _$PaymentTypeImpl value,
    $Res Function(_$PaymentTypeImpl) then,
  ) = __$$PaymentTypeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String type,
    @JsonKey(name: 'owner_full_name') String ownerFullName,
    @JsonKey(name: 'phone_number') String? phoneNumber,
    @JsonKey(name: 'account_number') String? accountNumber,
    @JsonKey(name: 'country_id') String countryId,
  });
}

/// @nodoc
class __$$PaymentTypeImplCopyWithImpl<$Res>
    extends _$PaymentTypeCopyWithImpl<$Res, _$PaymentTypeImpl>
    implements _$$PaymentTypeImplCopyWith<$Res> {
  __$$PaymentTypeImplCopyWithImpl(
    _$PaymentTypeImpl _value,
    $Res Function(_$PaymentTypeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PaymentType
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? ownerFullName = null,
    Object? phoneNumber = freezed,
    Object? accountNumber = freezed,
    Object? countryId = null,
  }) {
    return _then(
      _$PaymentTypeImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        ownerFullName: null == ownerFullName
            ? _value.ownerFullName
            : ownerFullName // ignore: cast_nullable_to_non_nullable
                  as String,
        phoneNumber: freezed == phoneNumber
            ? _value.phoneNumber
            : phoneNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        accountNumber: freezed == accountNumber
            ? _value.accountNumber
            : accountNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        countryId: null == countryId
            ? _value.countryId
            : countryId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentTypeImpl implements _PaymentType {
  const _$PaymentTypeImpl({
    required this.id,
    required this.type,
    @JsonKey(name: 'owner_full_name') required this.ownerFullName,
    @JsonKey(name: 'phone_number') this.phoneNumber,
    @JsonKey(name: 'account_number') this.accountNumber,
    @JsonKey(name: 'country_id') required this.countryId,
  });

  factory _$PaymentTypeImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentTypeImplFromJson(json);

  @override
  final String id;
  @override
  final String type;
  @override
  @JsonKey(name: 'owner_full_name')
  final String ownerFullName;
  @override
  @JsonKey(name: 'phone_number')
  final String? phoneNumber;
  @override
  @JsonKey(name: 'account_number')
  final String? accountNumber;
  @override
  @JsonKey(name: 'country_id')
  final String countryId;

  @override
  String toString() {
    return 'PaymentType(id: $id, type: $type, ownerFullName: $ownerFullName, phoneNumber: $phoneNumber, accountNumber: $accountNumber, countryId: $countryId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentTypeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.ownerFullName, ownerFullName) ||
                other.ownerFullName == ownerFullName) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.accountNumber, accountNumber) ||
                other.accountNumber == accountNumber) &&
            (identical(other.countryId, countryId) ||
                other.countryId == countryId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    type,
    ownerFullName,
    phoneNumber,
    accountNumber,
    countryId,
  );

  /// Create a copy of PaymentType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentTypeImplCopyWith<_$PaymentTypeImpl> get copyWith =>
      __$$PaymentTypeImplCopyWithImpl<_$PaymentTypeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentTypeImplToJson(this);
  }
}

abstract class _PaymentType implements PaymentType {
  const factory _PaymentType({
    required final String id,
    required final String type,
    @JsonKey(name: 'owner_full_name') required final String ownerFullName,
    @JsonKey(name: 'phone_number') final String? phoneNumber,
    @JsonKey(name: 'account_number') final String? accountNumber,
    @JsonKey(name: 'country_id') required final String countryId,
  }) = _$PaymentTypeImpl;

  factory _PaymentType.fromJson(Map<String, dynamic> json) =
      _$PaymentTypeImpl.fromJson;

  @override
  String get id;
  @override
  String get type;
  @override
  @JsonKey(name: 'owner_full_name')
  String get ownerFullName;
  @override
  @JsonKey(name: 'phone_number')
  String? get phoneNumber;
  @override
  @JsonKey(name: 'account_number')
  String? get accountNumber;
  @override
  @JsonKey(name: 'country_id')
  String get countryId;

  /// Create a copy of PaymentType
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentTypeImplCopyWith<_$PaymentTypeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ReceivingType _$ReceivingTypeFromJson(Map<String, dynamic> json) {
  return _ReceivingType.fromJson(json);
}

/// @nodoc
mixin _$ReceivingType {
  String get id => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'country_id')
  String get countryId => throw _privateConstructorUsedError;

  /// Serializes this ReceivingType to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReceivingType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReceivingTypeCopyWith<ReceivingType> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReceivingTypeCopyWith<$Res> {
  factory $ReceivingTypeCopyWith(
    ReceivingType value,
    $Res Function(ReceivingType) then,
  ) = _$ReceivingTypeCopyWithImpl<$Res, ReceivingType>;
  @useResult
  $Res call({
    String id,
    String type,
    @JsonKey(name: 'country_id') String countryId,
  });
}

/// @nodoc
class _$ReceivingTypeCopyWithImpl<$Res, $Val extends ReceivingType>
    implements $ReceivingTypeCopyWith<$Res> {
  _$ReceivingTypeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReceivingType
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? countryId = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            countryId: null == countryId
                ? _value.countryId
                : countryId // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReceivingTypeImplCopyWith<$Res>
    implements $ReceivingTypeCopyWith<$Res> {
  factory _$$ReceivingTypeImplCopyWith(
    _$ReceivingTypeImpl value,
    $Res Function(_$ReceivingTypeImpl) then,
  ) = __$$ReceivingTypeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String type,
    @JsonKey(name: 'country_id') String countryId,
  });
}

/// @nodoc
class __$$ReceivingTypeImplCopyWithImpl<$Res>
    extends _$ReceivingTypeCopyWithImpl<$Res, _$ReceivingTypeImpl>
    implements _$$ReceivingTypeImplCopyWith<$Res> {
  __$$ReceivingTypeImplCopyWithImpl(
    _$ReceivingTypeImpl _value,
    $Res Function(_$ReceivingTypeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReceivingType
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? countryId = null,
  }) {
    return _then(
      _$ReceivingTypeImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        countryId: null == countryId
            ? _value.countryId
            : countryId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReceivingTypeImpl implements _ReceivingType {
  const _$ReceivingTypeImpl({
    required this.id,
    required this.type,
    @JsonKey(name: 'country_id') required this.countryId,
  });

  factory _$ReceivingTypeImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReceivingTypeImplFromJson(json);

  @override
  final String id;
  @override
  final String type;
  @override
  @JsonKey(name: 'country_id')
  final String countryId;

  @override
  String toString() {
    return 'ReceivingType(id: $id, type: $type, countryId: $countryId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReceivingTypeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.countryId, countryId) ||
                other.countryId == countryId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, type, countryId);

  /// Create a copy of ReceivingType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReceivingTypeImplCopyWith<_$ReceivingTypeImpl> get copyWith =>
      __$$ReceivingTypeImplCopyWithImpl<_$ReceivingTypeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReceivingTypeImplToJson(this);
  }
}

abstract class _ReceivingType implements ReceivingType {
  const factory _ReceivingType({
    required final String id,
    required final String type,
    @JsonKey(name: 'country_id') required final String countryId,
  }) = _$ReceivingTypeImpl;

  factory _ReceivingType.fromJson(Map<String, dynamic> json) =
      _$ReceivingTypeImpl.fromJson;

  @override
  String get id;
  @override
  String get type;
  @override
  @JsonKey(name: 'country_id')
  String get countryId;

  /// Create a copy of ReceivingType
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReceivingTypeImplCopyWith<_$ReceivingTypeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
