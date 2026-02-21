// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transfer_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$TransferEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initialize,
    required TResult Function(CountryWithMethods country) updateSendCountry,
    required TResult Function(CountryWithMethods country) updateReceiveCountry,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() toggleIncludeFees,
    required TResult Function(PaymentType paymentMethod) selectPaymentMethod,
    required TResult Function(ReceivingType receivingMethod)
    selectReceivingMethod,
    required TResult Function(String firstName) updateRecipientFirstName,
    required TResult Function(String lastName) updateRecipientLastName,
    required TResult Function(String phone) updateRecipientPhone,
    required TResult Function() validateAndContinue,
    required TResult Function() reset,
    required TResult Function() restoreReady,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initialize,
    TResult? Function(CountryWithMethods country)? updateSendCountry,
    TResult? Function(CountryWithMethods country)? updateReceiveCountry,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? toggleIncludeFees,
    TResult? Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult? Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult? Function(String firstName)? updateRecipientFirstName,
    TResult? Function(String lastName)? updateRecipientLastName,
    TResult? Function(String phone)? updateRecipientPhone,
    TResult? Function()? validateAndContinue,
    TResult? Function()? reset,
    TResult? Function()? restoreReady,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initialize,
    TResult Function(CountryWithMethods country)? updateSendCountry,
    TResult Function(CountryWithMethods country)? updateReceiveCountry,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? toggleIncludeFees,
    TResult Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult Function(String firstName)? updateRecipientFirstName,
    TResult Function(String lastName)? updateRecipientLastName,
    TResult Function(String phone)? updateRecipientPhone,
    TResult Function()? validateAndContinue,
    TResult Function()? reset,
    TResult Function()? restoreReady,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateSendCountry value) updateSendCountry,
    required TResult Function(_UpdateReceiveCountry value) updateReceiveCountry,
    required TResult Function(_UpdateSendAmount value) updateSendAmount,
    required TResult Function(_UpdateReceiveAmount value) updateReceiveAmount,
    required TResult Function(_ToggleIncludeFees value) toggleIncludeFees,
    required TResult Function(_SelectPaymentMethod value) selectPaymentMethod,
    required TResult Function(_SelectReceivingMethod value)
    selectReceivingMethod,
    required TResult Function(_UpdateRecipientFirstName value)
    updateRecipientFirstName,
    required TResult Function(_UpdateRecipientLastName value)
    updateRecipientLastName,
    required TResult Function(_UpdateRecipientPhone value) updateRecipientPhone,
    required TResult Function(_ValidateAndContinue value) validateAndContinue,
    required TResult Function(_Reset value) reset,
    required TResult Function(_RestoreReady value) restoreReady,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateSendCountry value)? updateSendCountry,
    TResult? Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult? Function(_UpdateSendAmount value)? updateSendAmount,
    TResult? Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult? Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult? Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult? Function(_UpdateRecipientFirstName value)?
    updateRecipientFirstName,
    TResult? Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult? Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult? Function(_ValidateAndContinue value)? validateAndContinue,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_RestoreReady value)? restoreReady,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateSendCountry value)? updateSendCountry,
    TResult Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult Function(_UpdateSendAmount value)? updateSendAmount,
    TResult Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult Function(_UpdateRecipientFirstName value)? updateRecipientFirstName,
    TResult Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult Function(_ValidateAndContinue value)? validateAndContinue,
    TResult Function(_Reset value)? reset,
    TResult Function(_RestoreReady value)? restoreReady,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferEventCopyWith<$Res> {
  factory $TransferEventCopyWith(
    TransferEvent value,
    $Res Function(TransferEvent) then,
  ) = _$TransferEventCopyWithImpl<$Res, TransferEvent>;
}

/// @nodoc
class _$TransferEventCopyWithImpl<$Res, $Val extends TransferEvent>
    implements $TransferEventCopyWith<$Res> {
  _$TransferEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitializeImplCopyWith<$Res> {
  factory _$$InitializeImplCopyWith(
    _$InitializeImpl value,
    $Res Function(_$InitializeImpl) then,
  ) = __$$InitializeImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitializeImplCopyWithImpl<$Res>
    extends _$TransferEventCopyWithImpl<$Res, _$InitializeImpl>
    implements _$$InitializeImplCopyWith<$Res> {
  __$$InitializeImplCopyWithImpl(
    _$InitializeImpl _value,
    $Res Function(_$InitializeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitializeImpl implements _Initialize {
  const _$InitializeImpl();

  @override
  String toString() {
    return 'TransferEvent.initialize()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitializeImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initialize,
    required TResult Function(CountryWithMethods country) updateSendCountry,
    required TResult Function(CountryWithMethods country) updateReceiveCountry,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() toggleIncludeFees,
    required TResult Function(PaymentType paymentMethod) selectPaymentMethod,
    required TResult Function(ReceivingType receivingMethod)
    selectReceivingMethod,
    required TResult Function(String firstName) updateRecipientFirstName,
    required TResult Function(String lastName) updateRecipientLastName,
    required TResult Function(String phone) updateRecipientPhone,
    required TResult Function() validateAndContinue,
    required TResult Function() reset,
    required TResult Function() restoreReady,
  }) {
    return initialize();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initialize,
    TResult? Function(CountryWithMethods country)? updateSendCountry,
    TResult? Function(CountryWithMethods country)? updateReceiveCountry,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? toggleIncludeFees,
    TResult? Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult? Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult? Function(String firstName)? updateRecipientFirstName,
    TResult? Function(String lastName)? updateRecipientLastName,
    TResult? Function(String phone)? updateRecipientPhone,
    TResult? Function()? validateAndContinue,
    TResult? Function()? reset,
    TResult? Function()? restoreReady,
  }) {
    return initialize?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initialize,
    TResult Function(CountryWithMethods country)? updateSendCountry,
    TResult Function(CountryWithMethods country)? updateReceiveCountry,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? toggleIncludeFees,
    TResult Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult Function(String firstName)? updateRecipientFirstName,
    TResult Function(String lastName)? updateRecipientLastName,
    TResult Function(String phone)? updateRecipientPhone,
    TResult Function()? validateAndContinue,
    TResult Function()? reset,
    TResult Function()? restoreReady,
    required TResult orElse(),
  }) {
    if (initialize != null) {
      return initialize();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateSendCountry value) updateSendCountry,
    required TResult Function(_UpdateReceiveCountry value) updateReceiveCountry,
    required TResult Function(_UpdateSendAmount value) updateSendAmount,
    required TResult Function(_UpdateReceiveAmount value) updateReceiveAmount,
    required TResult Function(_ToggleIncludeFees value) toggleIncludeFees,
    required TResult Function(_SelectPaymentMethod value) selectPaymentMethod,
    required TResult Function(_SelectReceivingMethod value)
    selectReceivingMethod,
    required TResult Function(_UpdateRecipientFirstName value)
    updateRecipientFirstName,
    required TResult Function(_UpdateRecipientLastName value)
    updateRecipientLastName,
    required TResult Function(_UpdateRecipientPhone value) updateRecipientPhone,
    required TResult Function(_ValidateAndContinue value) validateAndContinue,
    required TResult Function(_Reset value) reset,
    required TResult Function(_RestoreReady value) restoreReady,
  }) {
    return initialize(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateSendCountry value)? updateSendCountry,
    TResult? Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult? Function(_UpdateSendAmount value)? updateSendAmount,
    TResult? Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult? Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult? Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult? Function(_UpdateRecipientFirstName value)?
    updateRecipientFirstName,
    TResult? Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult? Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult? Function(_ValidateAndContinue value)? validateAndContinue,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_RestoreReady value)? restoreReady,
  }) {
    return initialize?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateSendCountry value)? updateSendCountry,
    TResult Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult Function(_UpdateSendAmount value)? updateSendAmount,
    TResult Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult Function(_UpdateRecipientFirstName value)? updateRecipientFirstName,
    TResult Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult Function(_ValidateAndContinue value)? validateAndContinue,
    TResult Function(_Reset value)? reset,
    TResult Function(_RestoreReady value)? restoreReady,
    required TResult orElse(),
  }) {
    if (initialize != null) {
      return initialize(this);
    }
    return orElse();
  }
}

abstract class _Initialize implements TransferEvent {
  const factory _Initialize() = _$InitializeImpl;
}

/// @nodoc
abstract class _$$UpdateSendCountryImplCopyWith<$Res> {
  factory _$$UpdateSendCountryImplCopyWith(
    _$UpdateSendCountryImpl value,
    $Res Function(_$UpdateSendCountryImpl) then,
  ) = __$$UpdateSendCountryImplCopyWithImpl<$Res>;
  @useResult
  $Res call({CountryWithMethods country});

  $CountryWithMethodsCopyWith<$Res> get country;
}

/// @nodoc
class __$$UpdateSendCountryImplCopyWithImpl<$Res>
    extends _$TransferEventCopyWithImpl<$Res, _$UpdateSendCountryImpl>
    implements _$$UpdateSendCountryImplCopyWith<$Res> {
  __$$UpdateSendCountryImplCopyWithImpl(
    _$UpdateSendCountryImpl _value,
    $Res Function(_$UpdateSendCountryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? country = null}) {
    return _then(
      _$UpdateSendCountryImpl(
        null == country
            ? _value.country
            : country // ignore: cast_nullable_to_non_nullable
                  as CountryWithMethods,
      ),
    );
  }

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CountryWithMethodsCopyWith<$Res> get country {
    return $CountryWithMethodsCopyWith<$Res>(_value.country, (value) {
      return _then(_value.copyWith(country: value));
    });
  }
}

/// @nodoc

class _$UpdateSendCountryImpl implements _UpdateSendCountry {
  const _$UpdateSendCountryImpl(this.country);

  @override
  final CountryWithMethods country;

  @override
  String toString() {
    return 'TransferEvent.updateSendCountry(country: $country)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateSendCountryImpl &&
            (identical(other.country, country) || other.country == country));
  }

  @override
  int get hashCode => Object.hash(runtimeType, country);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateSendCountryImplCopyWith<_$UpdateSendCountryImpl> get copyWith =>
      __$$UpdateSendCountryImplCopyWithImpl<_$UpdateSendCountryImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initialize,
    required TResult Function(CountryWithMethods country) updateSendCountry,
    required TResult Function(CountryWithMethods country) updateReceiveCountry,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() toggleIncludeFees,
    required TResult Function(PaymentType paymentMethod) selectPaymentMethod,
    required TResult Function(ReceivingType receivingMethod)
    selectReceivingMethod,
    required TResult Function(String firstName) updateRecipientFirstName,
    required TResult Function(String lastName) updateRecipientLastName,
    required TResult Function(String phone) updateRecipientPhone,
    required TResult Function() validateAndContinue,
    required TResult Function() reset,
    required TResult Function() restoreReady,
  }) {
    return updateSendCountry(country);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initialize,
    TResult? Function(CountryWithMethods country)? updateSendCountry,
    TResult? Function(CountryWithMethods country)? updateReceiveCountry,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? toggleIncludeFees,
    TResult? Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult? Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult? Function(String firstName)? updateRecipientFirstName,
    TResult? Function(String lastName)? updateRecipientLastName,
    TResult? Function(String phone)? updateRecipientPhone,
    TResult? Function()? validateAndContinue,
    TResult? Function()? reset,
    TResult? Function()? restoreReady,
  }) {
    return updateSendCountry?.call(country);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initialize,
    TResult Function(CountryWithMethods country)? updateSendCountry,
    TResult Function(CountryWithMethods country)? updateReceiveCountry,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? toggleIncludeFees,
    TResult Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult Function(String firstName)? updateRecipientFirstName,
    TResult Function(String lastName)? updateRecipientLastName,
    TResult Function(String phone)? updateRecipientPhone,
    TResult Function()? validateAndContinue,
    TResult Function()? reset,
    TResult Function()? restoreReady,
    required TResult orElse(),
  }) {
    if (updateSendCountry != null) {
      return updateSendCountry(country);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateSendCountry value) updateSendCountry,
    required TResult Function(_UpdateReceiveCountry value) updateReceiveCountry,
    required TResult Function(_UpdateSendAmount value) updateSendAmount,
    required TResult Function(_UpdateReceiveAmount value) updateReceiveAmount,
    required TResult Function(_ToggleIncludeFees value) toggleIncludeFees,
    required TResult Function(_SelectPaymentMethod value) selectPaymentMethod,
    required TResult Function(_SelectReceivingMethod value)
    selectReceivingMethod,
    required TResult Function(_UpdateRecipientFirstName value)
    updateRecipientFirstName,
    required TResult Function(_UpdateRecipientLastName value)
    updateRecipientLastName,
    required TResult Function(_UpdateRecipientPhone value) updateRecipientPhone,
    required TResult Function(_ValidateAndContinue value) validateAndContinue,
    required TResult Function(_Reset value) reset,
    required TResult Function(_RestoreReady value) restoreReady,
  }) {
    return updateSendCountry(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateSendCountry value)? updateSendCountry,
    TResult? Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult? Function(_UpdateSendAmount value)? updateSendAmount,
    TResult? Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult? Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult? Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult? Function(_UpdateRecipientFirstName value)?
    updateRecipientFirstName,
    TResult? Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult? Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult? Function(_ValidateAndContinue value)? validateAndContinue,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_RestoreReady value)? restoreReady,
  }) {
    return updateSendCountry?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateSendCountry value)? updateSendCountry,
    TResult Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult Function(_UpdateSendAmount value)? updateSendAmount,
    TResult Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult Function(_UpdateRecipientFirstName value)? updateRecipientFirstName,
    TResult Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult Function(_ValidateAndContinue value)? validateAndContinue,
    TResult Function(_Reset value)? reset,
    TResult Function(_RestoreReady value)? restoreReady,
    required TResult orElse(),
  }) {
    if (updateSendCountry != null) {
      return updateSendCountry(this);
    }
    return orElse();
  }
}

abstract class _UpdateSendCountry implements TransferEvent {
  const factory _UpdateSendCountry(final CountryWithMethods country) =
      _$UpdateSendCountryImpl;

  CountryWithMethods get country;

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateSendCountryImplCopyWith<_$UpdateSendCountryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateReceiveCountryImplCopyWith<$Res> {
  factory _$$UpdateReceiveCountryImplCopyWith(
    _$UpdateReceiveCountryImpl value,
    $Res Function(_$UpdateReceiveCountryImpl) then,
  ) = __$$UpdateReceiveCountryImplCopyWithImpl<$Res>;
  @useResult
  $Res call({CountryWithMethods country});

  $CountryWithMethodsCopyWith<$Res> get country;
}

/// @nodoc
class __$$UpdateReceiveCountryImplCopyWithImpl<$Res>
    extends _$TransferEventCopyWithImpl<$Res, _$UpdateReceiveCountryImpl>
    implements _$$UpdateReceiveCountryImplCopyWith<$Res> {
  __$$UpdateReceiveCountryImplCopyWithImpl(
    _$UpdateReceiveCountryImpl _value,
    $Res Function(_$UpdateReceiveCountryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? country = null}) {
    return _then(
      _$UpdateReceiveCountryImpl(
        null == country
            ? _value.country
            : country // ignore: cast_nullable_to_non_nullable
                  as CountryWithMethods,
      ),
    );
  }

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CountryWithMethodsCopyWith<$Res> get country {
    return $CountryWithMethodsCopyWith<$Res>(_value.country, (value) {
      return _then(_value.copyWith(country: value));
    });
  }
}

/// @nodoc

class _$UpdateReceiveCountryImpl implements _UpdateReceiveCountry {
  const _$UpdateReceiveCountryImpl(this.country);

  @override
  final CountryWithMethods country;

  @override
  String toString() {
    return 'TransferEvent.updateReceiveCountry(country: $country)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateReceiveCountryImpl &&
            (identical(other.country, country) || other.country == country));
  }

  @override
  int get hashCode => Object.hash(runtimeType, country);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateReceiveCountryImplCopyWith<_$UpdateReceiveCountryImpl>
  get copyWith =>
      __$$UpdateReceiveCountryImplCopyWithImpl<_$UpdateReceiveCountryImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initialize,
    required TResult Function(CountryWithMethods country) updateSendCountry,
    required TResult Function(CountryWithMethods country) updateReceiveCountry,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() toggleIncludeFees,
    required TResult Function(PaymentType paymentMethod) selectPaymentMethod,
    required TResult Function(ReceivingType receivingMethod)
    selectReceivingMethod,
    required TResult Function(String firstName) updateRecipientFirstName,
    required TResult Function(String lastName) updateRecipientLastName,
    required TResult Function(String phone) updateRecipientPhone,
    required TResult Function() validateAndContinue,
    required TResult Function() reset,
    required TResult Function() restoreReady,
  }) {
    return updateReceiveCountry(country);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initialize,
    TResult? Function(CountryWithMethods country)? updateSendCountry,
    TResult? Function(CountryWithMethods country)? updateReceiveCountry,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? toggleIncludeFees,
    TResult? Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult? Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult? Function(String firstName)? updateRecipientFirstName,
    TResult? Function(String lastName)? updateRecipientLastName,
    TResult? Function(String phone)? updateRecipientPhone,
    TResult? Function()? validateAndContinue,
    TResult? Function()? reset,
    TResult? Function()? restoreReady,
  }) {
    return updateReceiveCountry?.call(country);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initialize,
    TResult Function(CountryWithMethods country)? updateSendCountry,
    TResult Function(CountryWithMethods country)? updateReceiveCountry,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? toggleIncludeFees,
    TResult Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult Function(String firstName)? updateRecipientFirstName,
    TResult Function(String lastName)? updateRecipientLastName,
    TResult Function(String phone)? updateRecipientPhone,
    TResult Function()? validateAndContinue,
    TResult Function()? reset,
    TResult Function()? restoreReady,
    required TResult orElse(),
  }) {
    if (updateReceiveCountry != null) {
      return updateReceiveCountry(country);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateSendCountry value) updateSendCountry,
    required TResult Function(_UpdateReceiveCountry value) updateReceiveCountry,
    required TResult Function(_UpdateSendAmount value) updateSendAmount,
    required TResult Function(_UpdateReceiveAmount value) updateReceiveAmount,
    required TResult Function(_ToggleIncludeFees value) toggleIncludeFees,
    required TResult Function(_SelectPaymentMethod value) selectPaymentMethod,
    required TResult Function(_SelectReceivingMethod value)
    selectReceivingMethod,
    required TResult Function(_UpdateRecipientFirstName value)
    updateRecipientFirstName,
    required TResult Function(_UpdateRecipientLastName value)
    updateRecipientLastName,
    required TResult Function(_UpdateRecipientPhone value) updateRecipientPhone,
    required TResult Function(_ValidateAndContinue value) validateAndContinue,
    required TResult Function(_Reset value) reset,
    required TResult Function(_RestoreReady value) restoreReady,
  }) {
    return updateReceiveCountry(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateSendCountry value)? updateSendCountry,
    TResult? Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult? Function(_UpdateSendAmount value)? updateSendAmount,
    TResult? Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult? Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult? Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult? Function(_UpdateRecipientFirstName value)?
    updateRecipientFirstName,
    TResult? Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult? Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult? Function(_ValidateAndContinue value)? validateAndContinue,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_RestoreReady value)? restoreReady,
  }) {
    return updateReceiveCountry?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateSendCountry value)? updateSendCountry,
    TResult Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult Function(_UpdateSendAmount value)? updateSendAmount,
    TResult Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult Function(_UpdateRecipientFirstName value)? updateRecipientFirstName,
    TResult Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult Function(_ValidateAndContinue value)? validateAndContinue,
    TResult Function(_Reset value)? reset,
    TResult Function(_RestoreReady value)? restoreReady,
    required TResult orElse(),
  }) {
    if (updateReceiveCountry != null) {
      return updateReceiveCountry(this);
    }
    return orElse();
  }
}

abstract class _UpdateReceiveCountry implements TransferEvent {
  const factory _UpdateReceiveCountry(final CountryWithMethods country) =
      _$UpdateReceiveCountryImpl;

  CountryWithMethods get country;

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateReceiveCountryImplCopyWith<_$UpdateReceiveCountryImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateSendAmountImplCopyWith<$Res> {
  factory _$$UpdateSendAmountImplCopyWith(
    _$UpdateSendAmountImpl value,
    $Res Function(_$UpdateSendAmountImpl) then,
  ) = __$$UpdateSendAmountImplCopyWithImpl<$Res>;
  @useResult
  $Res call({double amount});
}

/// @nodoc
class __$$UpdateSendAmountImplCopyWithImpl<$Res>
    extends _$TransferEventCopyWithImpl<$Res, _$UpdateSendAmountImpl>
    implements _$$UpdateSendAmountImplCopyWith<$Res> {
  __$$UpdateSendAmountImplCopyWithImpl(
    _$UpdateSendAmountImpl _value,
    $Res Function(_$UpdateSendAmountImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? amount = null}) {
    return _then(
      _$UpdateSendAmountImpl(
        null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc

class _$UpdateSendAmountImpl implements _UpdateSendAmount {
  const _$UpdateSendAmountImpl(this.amount);

  @override
  final double amount;

  @override
  String toString() {
    return 'TransferEvent.updateSendAmount(amount: $amount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateSendAmountImpl &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @override
  int get hashCode => Object.hash(runtimeType, amount);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateSendAmountImplCopyWith<_$UpdateSendAmountImpl> get copyWith =>
      __$$UpdateSendAmountImplCopyWithImpl<_$UpdateSendAmountImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initialize,
    required TResult Function(CountryWithMethods country) updateSendCountry,
    required TResult Function(CountryWithMethods country) updateReceiveCountry,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() toggleIncludeFees,
    required TResult Function(PaymentType paymentMethod) selectPaymentMethod,
    required TResult Function(ReceivingType receivingMethod)
    selectReceivingMethod,
    required TResult Function(String firstName) updateRecipientFirstName,
    required TResult Function(String lastName) updateRecipientLastName,
    required TResult Function(String phone) updateRecipientPhone,
    required TResult Function() validateAndContinue,
    required TResult Function() reset,
    required TResult Function() restoreReady,
  }) {
    return updateSendAmount(amount);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initialize,
    TResult? Function(CountryWithMethods country)? updateSendCountry,
    TResult? Function(CountryWithMethods country)? updateReceiveCountry,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? toggleIncludeFees,
    TResult? Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult? Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult? Function(String firstName)? updateRecipientFirstName,
    TResult? Function(String lastName)? updateRecipientLastName,
    TResult? Function(String phone)? updateRecipientPhone,
    TResult? Function()? validateAndContinue,
    TResult? Function()? reset,
    TResult? Function()? restoreReady,
  }) {
    return updateSendAmount?.call(amount);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initialize,
    TResult Function(CountryWithMethods country)? updateSendCountry,
    TResult Function(CountryWithMethods country)? updateReceiveCountry,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? toggleIncludeFees,
    TResult Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult Function(String firstName)? updateRecipientFirstName,
    TResult Function(String lastName)? updateRecipientLastName,
    TResult Function(String phone)? updateRecipientPhone,
    TResult Function()? validateAndContinue,
    TResult Function()? reset,
    TResult Function()? restoreReady,
    required TResult orElse(),
  }) {
    if (updateSendAmount != null) {
      return updateSendAmount(amount);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateSendCountry value) updateSendCountry,
    required TResult Function(_UpdateReceiveCountry value) updateReceiveCountry,
    required TResult Function(_UpdateSendAmount value) updateSendAmount,
    required TResult Function(_UpdateReceiveAmount value) updateReceiveAmount,
    required TResult Function(_ToggleIncludeFees value) toggleIncludeFees,
    required TResult Function(_SelectPaymentMethod value) selectPaymentMethod,
    required TResult Function(_SelectReceivingMethod value)
    selectReceivingMethod,
    required TResult Function(_UpdateRecipientFirstName value)
    updateRecipientFirstName,
    required TResult Function(_UpdateRecipientLastName value)
    updateRecipientLastName,
    required TResult Function(_UpdateRecipientPhone value) updateRecipientPhone,
    required TResult Function(_ValidateAndContinue value) validateAndContinue,
    required TResult Function(_Reset value) reset,
    required TResult Function(_RestoreReady value) restoreReady,
  }) {
    return updateSendAmount(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateSendCountry value)? updateSendCountry,
    TResult? Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult? Function(_UpdateSendAmount value)? updateSendAmount,
    TResult? Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult? Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult? Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult? Function(_UpdateRecipientFirstName value)?
    updateRecipientFirstName,
    TResult? Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult? Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult? Function(_ValidateAndContinue value)? validateAndContinue,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_RestoreReady value)? restoreReady,
  }) {
    return updateSendAmount?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateSendCountry value)? updateSendCountry,
    TResult Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult Function(_UpdateSendAmount value)? updateSendAmount,
    TResult Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult Function(_UpdateRecipientFirstName value)? updateRecipientFirstName,
    TResult Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult Function(_ValidateAndContinue value)? validateAndContinue,
    TResult Function(_Reset value)? reset,
    TResult Function(_RestoreReady value)? restoreReady,
    required TResult orElse(),
  }) {
    if (updateSendAmount != null) {
      return updateSendAmount(this);
    }
    return orElse();
  }
}

abstract class _UpdateSendAmount implements TransferEvent {
  const factory _UpdateSendAmount(final double amount) = _$UpdateSendAmountImpl;

  double get amount;

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateSendAmountImplCopyWith<_$UpdateSendAmountImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateReceiveAmountImplCopyWith<$Res> {
  factory _$$UpdateReceiveAmountImplCopyWith(
    _$UpdateReceiveAmountImpl value,
    $Res Function(_$UpdateReceiveAmountImpl) then,
  ) = __$$UpdateReceiveAmountImplCopyWithImpl<$Res>;
  @useResult
  $Res call({double amount});
}

/// @nodoc
class __$$UpdateReceiveAmountImplCopyWithImpl<$Res>
    extends _$TransferEventCopyWithImpl<$Res, _$UpdateReceiveAmountImpl>
    implements _$$UpdateReceiveAmountImplCopyWith<$Res> {
  __$$UpdateReceiveAmountImplCopyWithImpl(
    _$UpdateReceiveAmountImpl _value,
    $Res Function(_$UpdateReceiveAmountImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? amount = null}) {
    return _then(
      _$UpdateReceiveAmountImpl(
        null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc

class _$UpdateReceiveAmountImpl implements _UpdateReceiveAmount {
  const _$UpdateReceiveAmountImpl(this.amount);

  @override
  final double amount;

  @override
  String toString() {
    return 'TransferEvent.updateReceiveAmount(amount: $amount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateReceiveAmountImpl &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @override
  int get hashCode => Object.hash(runtimeType, amount);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateReceiveAmountImplCopyWith<_$UpdateReceiveAmountImpl> get copyWith =>
      __$$UpdateReceiveAmountImplCopyWithImpl<_$UpdateReceiveAmountImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initialize,
    required TResult Function(CountryWithMethods country) updateSendCountry,
    required TResult Function(CountryWithMethods country) updateReceiveCountry,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() toggleIncludeFees,
    required TResult Function(PaymentType paymentMethod) selectPaymentMethod,
    required TResult Function(ReceivingType receivingMethod)
    selectReceivingMethod,
    required TResult Function(String firstName) updateRecipientFirstName,
    required TResult Function(String lastName) updateRecipientLastName,
    required TResult Function(String phone) updateRecipientPhone,
    required TResult Function() validateAndContinue,
    required TResult Function() reset,
    required TResult Function() restoreReady,
  }) {
    return updateReceiveAmount(amount);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initialize,
    TResult? Function(CountryWithMethods country)? updateSendCountry,
    TResult? Function(CountryWithMethods country)? updateReceiveCountry,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? toggleIncludeFees,
    TResult? Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult? Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult? Function(String firstName)? updateRecipientFirstName,
    TResult? Function(String lastName)? updateRecipientLastName,
    TResult? Function(String phone)? updateRecipientPhone,
    TResult? Function()? validateAndContinue,
    TResult? Function()? reset,
    TResult? Function()? restoreReady,
  }) {
    return updateReceiveAmount?.call(amount);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initialize,
    TResult Function(CountryWithMethods country)? updateSendCountry,
    TResult Function(CountryWithMethods country)? updateReceiveCountry,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? toggleIncludeFees,
    TResult Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult Function(String firstName)? updateRecipientFirstName,
    TResult Function(String lastName)? updateRecipientLastName,
    TResult Function(String phone)? updateRecipientPhone,
    TResult Function()? validateAndContinue,
    TResult Function()? reset,
    TResult Function()? restoreReady,
    required TResult orElse(),
  }) {
    if (updateReceiveAmount != null) {
      return updateReceiveAmount(amount);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateSendCountry value) updateSendCountry,
    required TResult Function(_UpdateReceiveCountry value) updateReceiveCountry,
    required TResult Function(_UpdateSendAmount value) updateSendAmount,
    required TResult Function(_UpdateReceiveAmount value) updateReceiveAmount,
    required TResult Function(_ToggleIncludeFees value) toggleIncludeFees,
    required TResult Function(_SelectPaymentMethod value) selectPaymentMethod,
    required TResult Function(_SelectReceivingMethod value)
    selectReceivingMethod,
    required TResult Function(_UpdateRecipientFirstName value)
    updateRecipientFirstName,
    required TResult Function(_UpdateRecipientLastName value)
    updateRecipientLastName,
    required TResult Function(_UpdateRecipientPhone value) updateRecipientPhone,
    required TResult Function(_ValidateAndContinue value) validateAndContinue,
    required TResult Function(_Reset value) reset,
    required TResult Function(_RestoreReady value) restoreReady,
  }) {
    return updateReceiveAmount(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateSendCountry value)? updateSendCountry,
    TResult? Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult? Function(_UpdateSendAmount value)? updateSendAmount,
    TResult? Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult? Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult? Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult? Function(_UpdateRecipientFirstName value)?
    updateRecipientFirstName,
    TResult? Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult? Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult? Function(_ValidateAndContinue value)? validateAndContinue,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_RestoreReady value)? restoreReady,
  }) {
    return updateReceiveAmount?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateSendCountry value)? updateSendCountry,
    TResult Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult Function(_UpdateSendAmount value)? updateSendAmount,
    TResult Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult Function(_UpdateRecipientFirstName value)? updateRecipientFirstName,
    TResult Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult Function(_ValidateAndContinue value)? validateAndContinue,
    TResult Function(_Reset value)? reset,
    TResult Function(_RestoreReady value)? restoreReady,
    required TResult orElse(),
  }) {
    if (updateReceiveAmount != null) {
      return updateReceiveAmount(this);
    }
    return orElse();
  }
}

abstract class _UpdateReceiveAmount implements TransferEvent {
  const factory _UpdateReceiveAmount(final double amount) =
      _$UpdateReceiveAmountImpl;

  double get amount;

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateReceiveAmountImplCopyWith<_$UpdateReceiveAmountImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ToggleIncludeFeesImplCopyWith<$Res> {
  factory _$$ToggleIncludeFeesImplCopyWith(
    _$ToggleIncludeFeesImpl value,
    $Res Function(_$ToggleIncludeFeesImpl) then,
  ) = __$$ToggleIncludeFeesImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ToggleIncludeFeesImplCopyWithImpl<$Res>
    extends _$TransferEventCopyWithImpl<$Res, _$ToggleIncludeFeesImpl>
    implements _$$ToggleIncludeFeesImplCopyWith<$Res> {
  __$$ToggleIncludeFeesImplCopyWithImpl(
    _$ToggleIncludeFeesImpl _value,
    $Res Function(_$ToggleIncludeFeesImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ToggleIncludeFeesImpl implements _ToggleIncludeFees {
  const _$ToggleIncludeFeesImpl();

  @override
  String toString() {
    return 'TransferEvent.toggleIncludeFees()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ToggleIncludeFeesImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initialize,
    required TResult Function(CountryWithMethods country) updateSendCountry,
    required TResult Function(CountryWithMethods country) updateReceiveCountry,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() toggleIncludeFees,
    required TResult Function(PaymentType paymentMethod) selectPaymentMethod,
    required TResult Function(ReceivingType receivingMethod)
    selectReceivingMethod,
    required TResult Function(String firstName) updateRecipientFirstName,
    required TResult Function(String lastName) updateRecipientLastName,
    required TResult Function(String phone) updateRecipientPhone,
    required TResult Function() validateAndContinue,
    required TResult Function() reset,
    required TResult Function() restoreReady,
  }) {
    return toggleIncludeFees();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initialize,
    TResult? Function(CountryWithMethods country)? updateSendCountry,
    TResult? Function(CountryWithMethods country)? updateReceiveCountry,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? toggleIncludeFees,
    TResult? Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult? Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult? Function(String firstName)? updateRecipientFirstName,
    TResult? Function(String lastName)? updateRecipientLastName,
    TResult? Function(String phone)? updateRecipientPhone,
    TResult? Function()? validateAndContinue,
    TResult? Function()? reset,
    TResult? Function()? restoreReady,
  }) {
    return toggleIncludeFees?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initialize,
    TResult Function(CountryWithMethods country)? updateSendCountry,
    TResult Function(CountryWithMethods country)? updateReceiveCountry,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? toggleIncludeFees,
    TResult Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult Function(String firstName)? updateRecipientFirstName,
    TResult Function(String lastName)? updateRecipientLastName,
    TResult Function(String phone)? updateRecipientPhone,
    TResult Function()? validateAndContinue,
    TResult Function()? reset,
    TResult Function()? restoreReady,
    required TResult orElse(),
  }) {
    if (toggleIncludeFees != null) {
      return toggleIncludeFees();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateSendCountry value) updateSendCountry,
    required TResult Function(_UpdateReceiveCountry value) updateReceiveCountry,
    required TResult Function(_UpdateSendAmount value) updateSendAmount,
    required TResult Function(_UpdateReceiveAmount value) updateReceiveAmount,
    required TResult Function(_ToggleIncludeFees value) toggleIncludeFees,
    required TResult Function(_SelectPaymentMethod value) selectPaymentMethod,
    required TResult Function(_SelectReceivingMethod value)
    selectReceivingMethod,
    required TResult Function(_UpdateRecipientFirstName value)
    updateRecipientFirstName,
    required TResult Function(_UpdateRecipientLastName value)
    updateRecipientLastName,
    required TResult Function(_UpdateRecipientPhone value) updateRecipientPhone,
    required TResult Function(_ValidateAndContinue value) validateAndContinue,
    required TResult Function(_Reset value) reset,
    required TResult Function(_RestoreReady value) restoreReady,
  }) {
    return toggleIncludeFees(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateSendCountry value)? updateSendCountry,
    TResult? Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult? Function(_UpdateSendAmount value)? updateSendAmount,
    TResult? Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult? Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult? Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult? Function(_UpdateRecipientFirstName value)?
    updateRecipientFirstName,
    TResult? Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult? Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult? Function(_ValidateAndContinue value)? validateAndContinue,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_RestoreReady value)? restoreReady,
  }) {
    return toggleIncludeFees?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateSendCountry value)? updateSendCountry,
    TResult Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult Function(_UpdateSendAmount value)? updateSendAmount,
    TResult Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult Function(_UpdateRecipientFirstName value)? updateRecipientFirstName,
    TResult Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult Function(_ValidateAndContinue value)? validateAndContinue,
    TResult Function(_Reset value)? reset,
    TResult Function(_RestoreReady value)? restoreReady,
    required TResult orElse(),
  }) {
    if (toggleIncludeFees != null) {
      return toggleIncludeFees(this);
    }
    return orElse();
  }
}

abstract class _ToggleIncludeFees implements TransferEvent {
  const factory _ToggleIncludeFees() = _$ToggleIncludeFeesImpl;
}

/// @nodoc
abstract class _$$SelectPaymentMethodImplCopyWith<$Res> {
  factory _$$SelectPaymentMethodImplCopyWith(
    _$SelectPaymentMethodImpl value,
    $Res Function(_$SelectPaymentMethodImpl) then,
  ) = __$$SelectPaymentMethodImplCopyWithImpl<$Res>;
  @useResult
  $Res call({PaymentType paymentMethod});

  $PaymentTypeCopyWith<$Res> get paymentMethod;
}

/// @nodoc
class __$$SelectPaymentMethodImplCopyWithImpl<$Res>
    extends _$TransferEventCopyWithImpl<$Res, _$SelectPaymentMethodImpl>
    implements _$$SelectPaymentMethodImplCopyWith<$Res> {
  __$$SelectPaymentMethodImplCopyWithImpl(
    _$SelectPaymentMethodImpl _value,
    $Res Function(_$SelectPaymentMethodImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? paymentMethod = null}) {
    return _then(
      _$SelectPaymentMethodImpl(
        null == paymentMethod
            ? _value.paymentMethod
            : paymentMethod // ignore: cast_nullable_to_non_nullable
                  as PaymentType,
      ),
    );
  }

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaymentTypeCopyWith<$Res> get paymentMethod {
    return $PaymentTypeCopyWith<$Res>(_value.paymentMethod, (value) {
      return _then(_value.copyWith(paymentMethod: value));
    });
  }
}

/// @nodoc

class _$SelectPaymentMethodImpl implements _SelectPaymentMethod {
  const _$SelectPaymentMethodImpl(this.paymentMethod);

  @override
  final PaymentType paymentMethod;

  @override
  String toString() {
    return 'TransferEvent.selectPaymentMethod(paymentMethod: $paymentMethod)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectPaymentMethodImpl &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod));
  }

  @override
  int get hashCode => Object.hash(runtimeType, paymentMethod);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectPaymentMethodImplCopyWith<_$SelectPaymentMethodImpl> get copyWith =>
      __$$SelectPaymentMethodImplCopyWithImpl<_$SelectPaymentMethodImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initialize,
    required TResult Function(CountryWithMethods country) updateSendCountry,
    required TResult Function(CountryWithMethods country) updateReceiveCountry,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() toggleIncludeFees,
    required TResult Function(PaymentType paymentMethod) selectPaymentMethod,
    required TResult Function(ReceivingType receivingMethod)
    selectReceivingMethod,
    required TResult Function(String firstName) updateRecipientFirstName,
    required TResult Function(String lastName) updateRecipientLastName,
    required TResult Function(String phone) updateRecipientPhone,
    required TResult Function() validateAndContinue,
    required TResult Function() reset,
    required TResult Function() restoreReady,
  }) {
    return selectPaymentMethod(paymentMethod);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initialize,
    TResult? Function(CountryWithMethods country)? updateSendCountry,
    TResult? Function(CountryWithMethods country)? updateReceiveCountry,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? toggleIncludeFees,
    TResult? Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult? Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult? Function(String firstName)? updateRecipientFirstName,
    TResult? Function(String lastName)? updateRecipientLastName,
    TResult? Function(String phone)? updateRecipientPhone,
    TResult? Function()? validateAndContinue,
    TResult? Function()? reset,
    TResult? Function()? restoreReady,
  }) {
    return selectPaymentMethod?.call(paymentMethod);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initialize,
    TResult Function(CountryWithMethods country)? updateSendCountry,
    TResult Function(CountryWithMethods country)? updateReceiveCountry,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? toggleIncludeFees,
    TResult Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult Function(String firstName)? updateRecipientFirstName,
    TResult Function(String lastName)? updateRecipientLastName,
    TResult Function(String phone)? updateRecipientPhone,
    TResult Function()? validateAndContinue,
    TResult Function()? reset,
    TResult Function()? restoreReady,
    required TResult orElse(),
  }) {
    if (selectPaymentMethod != null) {
      return selectPaymentMethod(paymentMethod);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateSendCountry value) updateSendCountry,
    required TResult Function(_UpdateReceiveCountry value) updateReceiveCountry,
    required TResult Function(_UpdateSendAmount value) updateSendAmount,
    required TResult Function(_UpdateReceiveAmount value) updateReceiveAmount,
    required TResult Function(_ToggleIncludeFees value) toggleIncludeFees,
    required TResult Function(_SelectPaymentMethod value) selectPaymentMethod,
    required TResult Function(_SelectReceivingMethod value)
    selectReceivingMethod,
    required TResult Function(_UpdateRecipientFirstName value)
    updateRecipientFirstName,
    required TResult Function(_UpdateRecipientLastName value)
    updateRecipientLastName,
    required TResult Function(_UpdateRecipientPhone value) updateRecipientPhone,
    required TResult Function(_ValidateAndContinue value) validateAndContinue,
    required TResult Function(_Reset value) reset,
    required TResult Function(_RestoreReady value) restoreReady,
  }) {
    return selectPaymentMethod(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateSendCountry value)? updateSendCountry,
    TResult? Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult? Function(_UpdateSendAmount value)? updateSendAmount,
    TResult? Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult? Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult? Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult? Function(_UpdateRecipientFirstName value)?
    updateRecipientFirstName,
    TResult? Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult? Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult? Function(_ValidateAndContinue value)? validateAndContinue,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_RestoreReady value)? restoreReady,
  }) {
    return selectPaymentMethod?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateSendCountry value)? updateSendCountry,
    TResult Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult Function(_UpdateSendAmount value)? updateSendAmount,
    TResult Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult Function(_UpdateRecipientFirstName value)? updateRecipientFirstName,
    TResult Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult Function(_ValidateAndContinue value)? validateAndContinue,
    TResult Function(_Reset value)? reset,
    TResult Function(_RestoreReady value)? restoreReady,
    required TResult orElse(),
  }) {
    if (selectPaymentMethod != null) {
      return selectPaymentMethod(this);
    }
    return orElse();
  }
}

abstract class _SelectPaymentMethod implements TransferEvent {
  const factory _SelectPaymentMethod(final PaymentType paymentMethod) =
      _$SelectPaymentMethodImpl;

  PaymentType get paymentMethod;

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelectPaymentMethodImplCopyWith<_$SelectPaymentMethodImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SelectReceivingMethodImplCopyWith<$Res> {
  factory _$$SelectReceivingMethodImplCopyWith(
    _$SelectReceivingMethodImpl value,
    $Res Function(_$SelectReceivingMethodImpl) then,
  ) = __$$SelectReceivingMethodImplCopyWithImpl<$Res>;
  @useResult
  $Res call({ReceivingType receivingMethod});

  $ReceivingTypeCopyWith<$Res> get receivingMethod;
}

/// @nodoc
class __$$SelectReceivingMethodImplCopyWithImpl<$Res>
    extends _$TransferEventCopyWithImpl<$Res, _$SelectReceivingMethodImpl>
    implements _$$SelectReceivingMethodImplCopyWith<$Res> {
  __$$SelectReceivingMethodImplCopyWithImpl(
    _$SelectReceivingMethodImpl _value,
    $Res Function(_$SelectReceivingMethodImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? receivingMethod = null}) {
    return _then(
      _$SelectReceivingMethodImpl(
        null == receivingMethod
            ? _value.receivingMethod
            : receivingMethod // ignore: cast_nullable_to_non_nullable
                  as ReceivingType,
      ),
    );
  }

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReceivingTypeCopyWith<$Res> get receivingMethod {
    return $ReceivingTypeCopyWith<$Res>(_value.receivingMethod, (value) {
      return _then(_value.copyWith(receivingMethod: value));
    });
  }
}

/// @nodoc

class _$SelectReceivingMethodImpl implements _SelectReceivingMethod {
  const _$SelectReceivingMethodImpl(this.receivingMethod);

  @override
  final ReceivingType receivingMethod;

  @override
  String toString() {
    return 'TransferEvent.selectReceivingMethod(receivingMethod: $receivingMethod)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectReceivingMethodImpl &&
            (identical(other.receivingMethod, receivingMethod) ||
                other.receivingMethod == receivingMethod));
  }

  @override
  int get hashCode => Object.hash(runtimeType, receivingMethod);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectReceivingMethodImplCopyWith<_$SelectReceivingMethodImpl>
  get copyWith =>
      __$$SelectReceivingMethodImplCopyWithImpl<_$SelectReceivingMethodImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initialize,
    required TResult Function(CountryWithMethods country) updateSendCountry,
    required TResult Function(CountryWithMethods country) updateReceiveCountry,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() toggleIncludeFees,
    required TResult Function(PaymentType paymentMethod) selectPaymentMethod,
    required TResult Function(ReceivingType receivingMethod)
    selectReceivingMethod,
    required TResult Function(String firstName) updateRecipientFirstName,
    required TResult Function(String lastName) updateRecipientLastName,
    required TResult Function(String phone) updateRecipientPhone,
    required TResult Function() validateAndContinue,
    required TResult Function() reset,
    required TResult Function() restoreReady,
  }) {
    return selectReceivingMethod(receivingMethod);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initialize,
    TResult? Function(CountryWithMethods country)? updateSendCountry,
    TResult? Function(CountryWithMethods country)? updateReceiveCountry,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? toggleIncludeFees,
    TResult? Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult? Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult? Function(String firstName)? updateRecipientFirstName,
    TResult? Function(String lastName)? updateRecipientLastName,
    TResult? Function(String phone)? updateRecipientPhone,
    TResult? Function()? validateAndContinue,
    TResult? Function()? reset,
    TResult? Function()? restoreReady,
  }) {
    return selectReceivingMethod?.call(receivingMethod);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initialize,
    TResult Function(CountryWithMethods country)? updateSendCountry,
    TResult Function(CountryWithMethods country)? updateReceiveCountry,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? toggleIncludeFees,
    TResult Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult Function(String firstName)? updateRecipientFirstName,
    TResult Function(String lastName)? updateRecipientLastName,
    TResult Function(String phone)? updateRecipientPhone,
    TResult Function()? validateAndContinue,
    TResult Function()? reset,
    TResult Function()? restoreReady,
    required TResult orElse(),
  }) {
    if (selectReceivingMethod != null) {
      return selectReceivingMethod(receivingMethod);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateSendCountry value) updateSendCountry,
    required TResult Function(_UpdateReceiveCountry value) updateReceiveCountry,
    required TResult Function(_UpdateSendAmount value) updateSendAmount,
    required TResult Function(_UpdateReceiveAmount value) updateReceiveAmount,
    required TResult Function(_ToggleIncludeFees value) toggleIncludeFees,
    required TResult Function(_SelectPaymentMethod value) selectPaymentMethod,
    required TResult Function(_SelectReceivingMethod value)
    selectReceivingMethod,
    required TResult Function(_UpdateRecipientFirstName value)
    updateRecipientFirstName,
    required TResult Function(_UpdateRecipientLastName value)
    updateRecipientLastName,
    required TResult Function(_UpdateRecipientPhone value) updateRecipientPhone,
    required TResult Function(_ValidateAndContinue value) validateAndContinue,
    required TResult Function(_Reset value) reset,
    required TResult Function(_RestoreReady value) restoreReady,
  }) {
    return selectReceivingMethod(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateSendCountry value)? updateSendCountry,
    TResult? Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult? Function(_UpdateSendAmount value)? updateSendAmount,
    TResult? Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult? Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult? Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult? Function(_UpdateRecipientFirstName value)?
    updateRecipientFirstName,
    TResult? Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult? Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult? Function(_ValidateAndContinue value)? validateAndContinue,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_RestoreReady value)? restoreReady,
  }) {
    return selectReceivingMethod?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateSendCountry value)? updateSendCountry,
    TResult Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult Function(_UpdateSendAmount value)? updateSendAmount,
    TResult Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult Function(_UpdateRecipientFirstName value)? updateRecipientFirstName,
    TResult Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult Function(_ValidateAndContinue value)? validateAndContinue,
    TResult Function(_Reset value)? reset,
    TResult Function(_RestoreReady value)? restoreReady,
    required TResult orElse(),
  }) {
    if (selectReceivingMethod != null) {
      return selectReceivingMethod(this);
    }
    return orElse();
  }
}

abstract class _SelectReceivingMethod implements TransferEvent {
  const factory _SelectReceivingMethod(final ReceivingType receivingMethod) =
      _$SelectReceivingMethodImpl;

  ReceivingType get receivingMethod;

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelectReceivingMethodImplCopyWith<_$SelectReceivingMethodImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateRecipientFirstNameImplCopyWith<$Res> {
  factory _$$UpdateRecipientFirstNameImplCopyWith(
    _$UpdateRecipientFirstNameImpl value,
    $Res Function(_$UpdateRecipientFirstNameImpl) then,
  ) = __$$UpdateRecipientFirstNameImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String firstName});
}

/// @nodoc
class __$$UpdateRecipientFirstNameImplCopyWithImpl<$Res>
    extends _$TransferEventCopyWithImpl<$Res, _$UpdateRecipientFirstNameImpl>
    implements _$$UpdateRecipientFirstNameImplCopyWith<$Res> {
  __$$UpdateRecipientFirstNameImplCopyWithImpl(
    _$UpdateRecipientFirstNameImpl _value,
    $Res Function(_$UpdateRecipientFirstNameImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? firstName = null}) {
    return _then(
      _$UpdateRecipientFirstNameImpl(
        null == firstName
            ? _value.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$UpdateRecipientFirstNameImpl implements _UpdateRecipientFirstName {
  const _$UpdateRecipientFirstNameImpl(this.firstName);

  @override
  final String firstName;

  @override
  String toString() {
    return 'TransferEvent.updateRecipientFirstName(firstName: $firstName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateRecipientFirstNameImpl &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName));
  }

  @override
  int get hashCode => Object.hash(runtimeType, firstName);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateRecipientFirstNameImplCopyWith<_$UpdateRecipientFirstNameImpl>
  get copyWith =>
      __$$UpdateRecipientFirstNameImplCopyWithImpl<
        _$UpdateRecipientFirstNameImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initialize,
    required TResult Function(CountryWithMethods country) updateSendCountry,
    required TResult Function(CountryWithMethods country) updateReceiveCountry,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() toggleIncludeFees,
    required TResult Function(PaymentType paymentMethod) selectPaymentMethod,
    required TResult Function(ReceivingType receivingMethod)
    selectReceivingMethod,
    required TResult Function(String firstName) updateRecipientFirstName,
    required TResult Function(String lastName) updateRecipientLastName,
    required TResult Function(String phone) updateRecipientPhone,
    required TResult Function() validateAndContinue,
    required TResult Function() reset,
    required TResult Function() restoreReady,
  }) {
    return updateRecipientFirstName(firstName);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initialize,
    TResult? Function(CountryWithMethods country)? updateSendCountry,
    TResult? Function(CountryWithMethods country)? updateReceiveCountry,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? toggleIncludeFees,
    TResult? Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult? Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult? Function(String firstName)? updateRecipientFirstName,
    TResult? Function(String lastName)? updateRecipientLastName,
    TResult? Function(String phone)? updateRecipientPhone,
    TResult? Function()? validateAndContinue,
    TResult? Function()? reset,
    TResult? Function()? restoreReady,
  }) {
    return updateRecipientFirstName?.call(firstName);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initialize,
    TResult Function(CountryWithMethods country)? updateSendCountry,
    TResult Function(CountryWithMethods country)? updateReceiveCountry,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? toggleIncludeFees,
    TResult Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult Function(String firstName)? updateRecipientFirstName,
    TResult Function(String lastName)? updateRecipientLastName,
    TResult Function(String phone)? updateRecipientPhone,
    TResult Function()? validateAndContinue,
    TResult Function()? reset,
    TResult Function()? restoreReady,
    required TResult orElse(),
  }) {
    if (updateRecipientFirstName != null) {
      return updateRecipientFirstName(firstName);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateSendCountry value) updateSendCountry,
    required TResult Function(_UpdateReceiveCountry value) updateReceiveCountry,
    required TResult Function(_UpdateSendAmount value) updateSendAmount,
    required TResult Function(_UpdateReceiveAmount value) updateReceiveAmount,
    required TResult Function(_ToggleIncludeFees value) toggleIncludeFees,
    required TResult Function(_SelectPaymentMethod value) selectPaymentMethod,
    required TResult Function(_SelectReceivingMethod value)
    selectReceivingMethod,
    required TResult Function(_UpdateRecipientFirstName value)
    updateRecipientFirstName,
    required TResult Function(_UpdateRecipientLastName value)
    updateRecipientLastName,
    required TResult Function(_UpdateRecipientPhone value) updateRecipientPhone,
    required TResult Function(_ValidateAndContinue value) validateAndContinue,
    required TResult Function(_Reset value) reset,
    required TResult Function(_RestoreReady value) restoreReady,
  }) {
    return updateRecipientFirstName(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateSendCountry value)? updateSendCountry,
    TResult? Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult? Function(_UpdateSendAmount value)? updateSendAmount,
    TResult? Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult? Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult? Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult? Function(_UpdateRecipientFirstName value)?
    updateRecipientFirstName,
    TResult? Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult? Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult? Function(_ValidateAndContinue value)? validateAndContinue,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_RestoreReady value)? restoreReady,
  }) {
    return updateRecipientFirstName?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateSendCountry value)? updateSendCountry,
    TResult Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult Function(_UpdateSendAmount value)? updateSendAmount,
    TResult Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult Function(_UpdateRecipientFirstName value)? updateRecipientFirstName,
    TResult Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult Function(_ValidateAndContinue value)? validateAndContinue,
    TResult Function(_Reset value)? reset,
    TResult Function(_RestoreReady value)? restoreReady,
    required TResult orElse(),
  }) {
    if (updateRecipientFirstName != null) {
      return updateRecipientFirstName(this);
    }
    return orElse();
  }
}

abstract class _UpdateRecipientFirstName implements TransferEvent {
  const factory _UpdateRecipientFirstName(final String firstName) =
      _$UpdateRecipientFirstNameImpl;

  String get firstName;

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateRecipientFirstNameImplCopyWith<_$UpdateRecipientFirstNameImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateRecipientLastNameImplCopyWith<$Res> {
  factory _$$UpdateRecipientLastNameImplCopyWith(
    _$UpdateRecipientLastNameImpl value,
    $Res Function(_$UpdateRecipientLastNameImpl) then,
  ) = __$$UpdateRecipientLastNameImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String lastName});
}

/// @nodoc
class __$$UpdateRecipientLastNameImplCopyWithImpl<$Res>
    extends _$TransferEventCopyWithImpl<$Res, _$UpdateRecipientLastNameImpl>
    implements _$$UpdateRecipientLastNameImplCopyWith<$Res> {
  __$$UpdateRecipientLastNameImplCopyWithImpl(
    _$UpdateRecipientLastNameImpl _value,
    $Res Function(_$UpdateRecipientLastNameImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? lastName = null}) {
    return _then(
      _$UpdateRecipientLastNameImpl(
        null == lastName
            ? _value.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$UpdateRecipientLastNameImpl implements _UpdateRecipientLastName {
  const _$UpdateRecipientLastNameImpl(this.lastName);

  @override
  final String lastName;

  @override
  String toString() {
    return 'TransferEvent.updateRecipientLastName(lastName: $lastName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateRecipientLastNameImpl &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName));
  }

  @override
  int get hashCode => Object.hash(runtimeType, lastName);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateRecipientLastNameImplCopyWith<_$UpdateRecipientLastNameImpl>
  get copyWith =>
      __$$UpdateRecipientLastNameImplCopyWithImpl<
        _$UpdateRecipientLastNameImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initialize,
    required TResult Function(CountryWithMethods country) updateSendCountry,
    required TResult Function(CountryWithMethods country) updateReceiveCountry,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() toggleIncludeFees,
    required TResult Function(PaymentType paymentMethod) selectPaymentMethod,
    required TResult Function(ReceivingType receivingMethod)
    selectReceivingMethod,
    required TResult Function(String firstName) updateRecipientFirstName,
    required TResult Function(String lastName) updateRecipientLastName,
    required TResult Function(String phone) updateRecipientPhone,
    required TResult Function() validateAndContinue,
    required TResult Function() reset,
    required TResult Function() restoreReady,
  }) {
    return updateRecipientLastName(lastName);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initialize,
    TResult? Function(CountryWithMethods country)? updateSendCountry,
    TResult? Function(CountryWithMethods country)? updateReceiveCountry,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? toggleIncludeFees,
    TResult? Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult? Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult? Function(String firstName)? updateRecipientFirstName,
    TResult? Function(String lastName)? updateRecipientLastName,
    TResult? Function(String phone)? updateRecipientPhone,
    TResult? Function()? validateAndContinue,
    TResult? Function()? reset,
    TResult? Function()? restoreReady,
  }) {
    return updateRecipientLastName?.call(lastName);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initialize,
    TResult Function(CountryWithMethods country)? updateSendCountry,
    TResult Function(CountryWithMethods country)? updateReceiveCountry,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? toggleIncludeFees,
    TResult Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult Function(String firstName)? updateRecipientFirstName,
    TResult Function(String lastName)? updateRecipientLastName,
    TResult Function(String phone)? updateRecipientPhone,
    TResult Function()? validateAndContinue,
    TResult Function()? reset,
    TResult Function()? restoreReady,
    required TResult orElse(),
  }) {
    if (updateRecipientLastName != null) {
      return updateRecipientLastName(lastName);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateSendCountry value) updateSendCountry,
    required TResult Function(_UpdateReceiveCountry value) updateReceiveCountry,
    required TResult Function(_UpdateSendAmount value) updateSendAmount,
    required TResult Function(_UpdateReceiveAmount value) updateReceiveAmount,
    required TResult Function(_ToggleIncludeFees value) toggleIncludeFees,
    required TResult Function(_SelectPaymentMethod value) selectPaymentMethod,
    required TResult Function(_SelectReceivingMethod value)
    selectReceivingMethod,
    required TResult Function(_UpdateRecipientFirstName value)
    updateRecipientFirstName,
    required TResult Function(_UpdateRecipientLastName value)
    updateRecipientLastName,
    required TResult Function(_UpdateRecipientPhone value) updateRecipientPhone,
    required TResult Function(_ValidateAndContinue value) validateAndContinue,
    required TResult Function(_Reset value) reset,
    required TResult Function(_RestoreReady value) restoreReady,
  }) {
    return updateRecipientLastName(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateSendCountry value)? updateSendCountry,
    TResult? Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult? Function(_UpdateSendAmount value)? updateSendAmount,
    TResult? Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult? Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult? Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult? Function(_UpdateRecipientFirstName value)?
    updateRecipientFirstName,
    TResult? Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult? Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult? Function(_ValidateAndContinue value)? validateAndContinue,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_RestoreReady value)? restoreReady,
  }) {
    return updateRecipientLastName?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateSendCountry value)? updateSendCountry,
    TResult Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult Function(_UpdateSendAmount value)? updateSendAmount,
    TResult Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult Function(_UpdateRecipientFirstName value)? updateRecipientFirstName,
    TResult Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult Function(_ValidateAndContinue value)? validateAndContinue,
    TResult Function(_Reset value)? reset,
    TResult Function(_RestoreReady value)? restoreReady,
    required TResult orElse(),
  }) {
    if (updateRecipientLastName != null) {
      return updateRecipientLastName(this);
    }
    return orElse();
  }
}

abstract class _UpdateRecipientLastName implements TransferEvent {
  const factory _UpdateRecipientLastName(final String lastName) =
      _$UpdateRecipientLastNameImpl;

  String get lastName;

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateRecipientLastNameImplCopyWith<_$UpdateRecipientLastNameImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateRecipientPhoneImplCopyWith<$Res> {
  factory _$$UpdateRecipientPhoneImplCopyWith(
    _$UpdateRecipientPhoneImpl value,
    $Res Function(_$UpdateRecipientPhoneImpl) then,
  ) = __$$UpdateRecipientPhoneImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String phone});
}

/// @nodoc
class __$$UpdateRecipientPhoneImplCopyWithImpl<$Res>
    extends _$TransferEventCopyWithImpl<$Res, _$UpdateRecipientPhoneImpl>
    implements _$$UpdateRecipientPhoneImplCopyWith<$Res> {
  __$$UpdateRecipientPhoneImplCopyWithImpl(
    _$UpdateRecipientPhoneImpl _value,
    $Res Function(_$UpdateRecipientPhoneImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? phone = null}) {
    return _then(
      _$UpdateRecipientPhoneImpl(
        null == phone
            ? _value.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$UpdateRecipientPhoneImpl implements _UpdateRecipientPhone {
  const _$UpdateRecipientPhoneImpl(this.phone);

  @override
  final String phone;

  @override
  String toString() {
    return 'TransferEvent.updateRecipientPhone(phone: $phone)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateRecipientPhoneImpl &&
            (identical(other.phone, phone) || other.phone == phone));
  }

  @override
  int get hashCode => Object.hash(runtimeType, phone);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateRecipientPhoneImplCopyWith<_$UpdateRecipientPhoneImpl>
  get copyWith =>
      __$$UpdateRecipientPhoneImplCopyWithImpl<_$UpdateRecipientPhoneImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initialize,
    required TResult Function(CountryWithMethods country) updateSendCountry,
    required TResult Function(CountryWithMethods country) updateReceiveCountry,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() toggleIncludeFees,
    required TResult Function(PaymentType paymentMethod) selectPaymentMethod,
    required TResult Function(ReceivingType receivingMethod)
    selectReceivingMethod,
    required TResult Function(String firstName) updateRecipientFirstName,
    required TResult Function(String lastName) updateRecipientLastName,
    required TResult Function(String phone) updateRecipientPhone,
    required TResult Function() validateAndContinue,
    required TResult Function() reset,
    required TResult Function() restoreReady,
  }) {
    return updateRecipientPhone(phone);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initialize,
    TResult? Function(CountryWithMethods country)? updateSendCountry,
    TResult? Function(CountryWithMethods country)? updateReceiveCountry,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? toggleIncludeFees,
    TResult? Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult? Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult? Function(String firstName)? updateRecipientFirstName,
    TResult? Function(String lastName)? updateRecipientLastName,
    TResult? Function(String phone)? updateRecipientPhone,
    TResult? Function()? validateAndContinue,
    TResult? Function()? reset,
    TResult? Function()? restoreReady,
  }) {
    return updateRecipientPhone?.call(phone);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initialize,
    TResult Function(CountryWithMethods country)? updateSendCountry,
    TResult Function(CountryWithMethods country)? updateReceiveCountry,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? toggleIncludeFees,
    TResult Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult Function(String firstName)? updateRecipientFirstName,
    TResult Function(String lastName)? updateRecipientLastName,
    TResult Function(String phone)? updateRecipientPhone,
    TResult Function()? validateAndContinue,
    TResult Function()? reset,
    TResult Function()? restoreReady,
    required TResult orElse(),
  }) {
    if (updateRecipientPhone != null) {
      return updateRecipientPhone(phone);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateSendCountry value) updateSendCountry,
    required TResult Function(_UpdateReceiveCountry value) updateReceiveCountry,
    required TResult Function(_UpdateSendAmount value) updateSendAmount,
    required TResult Function(_UpdateReceiveAmount value) updateReceiveAmount,
    required TResult Function(_ToggleIncludeFees value) toggleIncludeFees,
    required TResult Function(_SelectPaymentMethod value) selectPaymentMethod,
    required TResult Function(_SelectReceivingMethod value)
    selectReceivingMethod,
    required TResult Function(_UpdateRecipientFirstName value)
    updateRecipientFirstName,
    required TResult Function(_UpdateRecipientLastName value)
    updateRecipientLastName,
    required TResult Function(_UpdateRecipientPhone value) updateRecipientPhone,
    required TResult Function(_ValidateAndContinue value) validateAndContinue,
    required TResult Function(_Reset value) reset,
    required TResult Function(_RestoreReady value) restoreReady,
  }) {
    return updateRecipientPhone(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateSendCountry value)? updateSendCountry,
    TResult? Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult? Function(_UpdateSendAmount value)? updateSendAmount,
    TResult? Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult? Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult? Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult? Function(_UpdateRecipientFirstName value)?
    updateRecipientFirstName,
    TResult? Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult? Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult? Function(_ValidateAndContinue value)? validateAndContinue,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_RestoreReady value)? restoreReady,
  }) {
    return updateRecipientPhone?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateSendCountry value)? updateSendCountry,
    TResult Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult Function(_UpdateSendAmount value)? updateSendAmount,
    TResult Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult Function(_UpdateRecipientFirstName value)? updateRecipientFirstName,
    TResult Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult Function(_ValidateAndContinue value)? validateAndContinue,
    TResult Function(_Reset value)? reset,
    TResult Function(_RestoreReady value)? restoreReady,
    required TResult orElse(),
  }) {
    if (updateRecipientPhone != null) {
      return updateRecipientPhone(this);
    }
    return orElse();
  }
}

abstract class _UpdateRecipientPhone implements TransferEvent {
  const factory _UpdateRecipientPhone(final String phone) =
      _$UpdateRecipientPhoneImpl;

  String get phone;

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateRecipientPhoneImplCopyWith<_$UpdateRecipientPhoneImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ValidateAndContinueImplCopyWith<$Res> {
  factory _$$ValidateAndContinueImplCopyWith(
    _$ValidateAndContinueImpl value,
    $Res Function(_$ValidateAndContinueImpl) then,
  ) = __$$ValidateAndContinueImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ValidateAndContinueImplCopyWithImpl<$Res>
    extends _$TransferEventCopyWithImpl<$Res, _$ValidateAndContinueImpl>
    implements _$$ValidateAndContinueImplCopyWith<$Res> {
  __$$ValidateAndContinueImplCopyWithImpl(
    _$ValidateAndContinueImpl _value,
    $Res Function(_$ValidateAndContinueImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ValidateAndContinueImpl implements _ValidateAndContinue {
  const _$ValidateAndContinueImpl();

  @override
  String toString() {
    return 'TransferEvent.validateAndContinue()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ValidateAndContinueImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initialize,
    required TResult Function(CountryWithMethods country) updateSendCountry,
    required TResult Function(CountryWithMethods country) updateReceiveCountry,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() toggleIncludeFees,
    required TResult Function(PaymentType paymentMethod) selectPaymentMethod,
    required TResult Function(ReceivingType receivingMethod)
    selectReceivingMethod,
    required TResult Function(String firstName) updateRecipientFirstName,
    required TResult Function(String lastName) updateRecipientLastName,
    required TResult Function(String phone) updateRecipientPhone,
    required TResult Function() validateAndContinue,
    required TResult Function() reset,
    required TResult Function() restoreReady,
  }) {
    return validateAndContinue();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initialize,
    TResult? Function(CountryWithMethods country)? updateSendCountry,
    TResult? Function(CountryWithMethods country)? updateReceiveCountry,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? toggleIncludeFees,
    TResult? Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult? Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult? Function(String firstName)? updateRecipientFirstName,
    TResult? Function(String lastName)? updateRecipientLastName,
    TResult? Function(String phone)? updateRecipientPhone,
    TResult? Function()? validateAndContinue,
    TResult? Function()? reset,
    TResult? Function()? restoreReady,
  }) {
    return validateAndContinue?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initialize,
    TResult Function(CountryWithMethods country)? updateSendCountry,
    TResult Function(CountryWithMethods country)? updateReceiveCountry,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? toggleIncludeFees,
    TResult Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult Function(String firstName)? updateRecipientFirstName,
    TResult Function(String lastName)? updateRecipientLastName,
    TResult Function(String phone)? updateRecipientPhone,
    TResult Function()? validateAndContinue,
    TResult Function()? reset,
    TResult Function()? restoreReady,
    required TResult orElse(),
  }) {
    if (validateAndContinue != null) {
      return validateAndContinue();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateSendCountry value) updateSendCountry,
    required TResult Function(_UpdateReceiveCountry value) updateReceiveCountry,
    required TResult Function(_UpdateSendAmount value) updateSendAmount,
    required TResult Function(_UpdateReceiveAmount value) updateReceiveAmount,
    required TResult Function(_ToggleIncludeFees value) toggleIncludeFees,
    required TResult Function(_SelectPaymentMethod value) selectPaymentMethod,
    required TResult Function(_SelectReceivingMethod value)
    selectReceivingMethod,
    required TResult Function(_UpdateRecipientFirstName value)
    updateRecipientFirstName,
    required TResult Function(_UpdateRecipientLastName value)
    updateRecipientLastName,
    required TResult Function(_UpdateRecipientPhone value) updateRecipientPhone,
    required TResult Function(_ValidateAndContinue value) validateAndContinue,
    required TResult Function(_Reset value) reset,
    required TResult Function(_RestoreReady value) restoreReady,
  }) {
    return validateAndContinue(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateSendCountry value)? updateSendCountry,
    TResult? Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult? Function(_UpdateSendAmount value)? updateSendAmount,
    TResult? Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult? Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult? Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult? Function(_UpdateRecipientFirstName value)?
    updateRecipientFirstName,
    TResult? Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult? Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult? Function(_ValidateAndContinue value)? validateAndContinue,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_RestoreReady value)? restoreReady,
  }) {
    return validateAndContinue?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateSendCountry value)? updateSendCountry,
    TResult Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult Function(_UpdateSendAmount value)? updateSendAmount,
    TResult Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult Function(_UpdateRecipientFirstName value)? updateRecipientFirstName,
    TResult Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult Function(_ValidateAndContinue value)? validateAndContinue,
    TResult Function(_Reset value)? reset,
    TResult Function(_RestoreReady value)? restoreReady,
    required TResult orElse(),
  }) {
    if (validateAndContinue != null) {
      return validateAndContinue(this);
    }
    return orElse();
  }
}

abstract class _ValidateAndContinue implements TransferEvent {
  const factory _ValidateAndContinue() = _$ValidateAndContinueImpl;
}

/// @nodoc
abstract class _$$ResetImplCopyWith<$Res> {
  factory _$$ResetImplCopyWith(
    _$ResetImpl value,
    $Res Function(_$ResetImpl) then,
  ) = __$$ResetImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ResetImplCopyWithImpl<$Res>
    extends _$TransferEventCopyWithImpl<$Res, _$ResetImpl>
    implements _$$ResetImplCopyWith<$Res> {
  __$$ResetImplCopyWithImpl(
    _$ResetImpl _value,
    $Res Function(_$ResetImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ResetImpl implements _Reset {
  const _$ResetImpl();

  @override
  String toString() {
    return 'TransferEvent.reset()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ResetImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initialize,
    required TResult Function(CountryWithMethods country) updateSendCountry,
    required TResult Function(CountryWithMethods country) updateReceiveCountry,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() toggleIncludeFees,
    required TResult Function(PaymentType paymentMethod) selectPaymentMethod,
    required TResult Function(ReceivingType receivingMethod)
    selectReceivingMethod,
    required TResult Function(String firstName) updateRecipientFirstName,
    required TResult Function(String lastName) updateRecipientLastName,
    required TResult Function(String phone) updateRecipientPhone,
    required TResult Function() validateAndContinue,
    required TResult Function() reset,
    required TResult Function() restoreReady,
  }) {
    return reset();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initialize,
    TResult? Function(CountryWithMethods country)? updateSendCountry,
    TResult? Function(CountryWithMethods country)? updateReceiveCountry,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? toggleIncludeFees,
    TResult? Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult? Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult? Function(String firstName)? updateRecipientFirstName,
    TResult? Function(String lastName)? updateRecipientLastName,
    TResult? Function(String phone)? updateRecipientPhone,
    TResult? Function()? validateAndContinue,
    TResult? Function()? reset,
    TResult? Function()? restoreReady,
  }) {
    return reset?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initialize,
    TResult Function(CountryWithMethods country)? updateSendCountry,
    TResult Function(CountryWithMethods country)? updateReceiveCountry,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? toggleIncludeFees,
    TResult Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult Function(String firstName)? updateRecipientFirstName,
    TResult Function(String lastName)? updateRecipientLastName,
    TResult Function(String phone)? updateRecipientPhone,
    TResult Function()? validateAndContinue,
    TResult Function()? reset,
    TResult Function()? restoreReady,
    required TResult orElse(),
  }) {
    if (reset != null) {
      return reset();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateSendCountry value) updateSendCountry,
    required TResult Function(_UpdateReceiveCountry value) updateReceiveCountry,
    required TResult Function(_UpdateSendAmount value) updateSendAmount,
    required TResult Function(_UpdateReceiveAmount value) updateReceiveAmount,
    required TResult Function(_ToggleIncludeFees value) toggleIncludeFees,
    required TResult Function(_SelectPaymentMethod value) selectPaymentMethod,
    required TResult Function(_SelectReceivingMethod value)
    selectReceivingMethod,
    required TResult Function(_UpdateRecipientFirstName value)
    updateRecipientFirstName,
    required TResult Function(_UpdateRecipientLastName value)
    updateRecipientLastName,
    required TResult Function(_UpdateRecipientPhone value) updateRecipientPhone,
    required TResult Function(_ValidateAndContinue value) validateAndContinue,
    required TResult Function(_Reset value) reset,
    required TResult Function(_RestoreReady value) restoreReady,
  }) {
    return reset(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateSendCountry value)? updateSendCountry,
    TResult? Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult? Function(_UpdateSendAmount value)? updateSendAmount,
    TResult? Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult? Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult? Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult? Function(_UpdateRecipientFirstName value)?
    updateRecipientFirstName,
    TResult? Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult? Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult? Function(_ValidateAndContinue value)? validateAndContinue,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_RestoreReady value)? restoreReady,
  }) {
    return reset?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateSendCountry value)? updateSendCountry,
    TResult Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult Function(_UpdateSendAmount value)? updateSendAmount,
    TResult Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult Function(_UpdateRecipientFirstName value)? updateRecipientFirstName,
    TResult Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult Function(_ValidateAndContinue value)? validateAndContinue,
    TResult Function(_Reset value)? reset,
    TResult Function(_RestoreReady value)? restoreReady,
    required TResult orElse(),
  }) {
    if (reset != null) {
      return reset(this);
    }
    return orElse();
  }
}

abstract class _Reset implements TransferEvent {
  const factory _Reset() = _$ResetImpl;
}

/// @nodoc
abstract class _$$RestoreReadyImplCopyWith<$Res> {
  factory _$$RestoreReadyImplCopyWith(
    _$RestoreReadyImpl value,
    $Res Function(_$RestoreReadyImpl) then,
  ) = __$$RestoreReadyImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RestoreReadyImplCopyWithImpl<$Res>
    extends _$TransferEventCopyWithImpl<$Res, _$RestoreReadyImpl>
    implements _$$RestoreReadyImplCopyWith<$Res> {
  __$$RestoreReadyImplCopyWithImpl(
    _$RestoreReadyImpl _value,
    $Res Function(_$RestoreReadyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$RestoreReadyImpl implements _RestoreReady {
  const _$RestoreReadyImpl();

  @override
  String toString() {
    return 'TransferEvent.restoreReady()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$RestoreReadyImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initialize,
    required TResult Function(CountryWithMethods country) updateSendCountry,
    required TResult Function(CountryWithMethods country) updateReceiveCountry,
    required TResult Function(double amount) updateSendAmount,
    required TResult Function(double amount) updateReceiveAmount,
    required TResult Function() toggleIncludeFees,
    required TResult Function(PaymentType paymentMethod) selectPaymentMethod,
    required TResult Function(ReceivingType receivingMethod)
    selectReceivingMethod,
    required TResult Function(String firstName) updateRecipientFirstName,
    required TResult Function(String lastName) updateRecipientLastName,
    required TResult Function(String phone) updateRecipientPhone,
    required TResult Function() validateAndContinue,
    required TResult Function() reset,
    required TResult Function() restoreReady,
  }) {
    return restoreReady();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initialize,
    TResult? Function(CountryWithMethods country)? updateSendCountry,
    TResult? Function(CountryWithMethods country)? updateReceiveCountry,
    TResult? Function(double amount)? updateSendAmount,
    TResult? Function(double amount)? updateReceiveAmount,
    TResult? Function()? toggleIncludeFees,
    TResult? Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult? Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult? Function(String firstName)? updateRecipientFirstName,
    TResult? Function(String lastName)? updateRecipientLastName,
    TResult? Function(String phone)? updateRecipientPhone,
    TResult? Function()? validateAndContinue,
    TResult? Function()? reset,
    TResult? Function()? restoreReady,
  }) {
    return restoreReady?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initialize,
    TResult Function(CountryWithMethods country)? updateSendCountry,
    TResult Function(CountryWithMethods country)? updateReceiveCountry,
    TResult Function(double amount)? updateSendAmount,
    TResult Function(double amount)? updateReceiveAmount,
    TResult Function()? toggleIncludeFees,
    TResult Function(PaymentType paymentMethod)? selectPaymentMethod,
    TResult Function(ReceivingType receivingMethod)? selectReceivingMethod,
    TResult Function(String firstName)? updateRecipientFirstName,
    TResult Function(String lastName)? updateRecipientLastName,
    TResult Function(String phone)? updateRecipientPhone,
    TResult Function()? validateAndContinue,
    TResult Function()? reset,
    TResult Function()? restoreReady,
    required TResult orElse(),
  }) {
    if (restoreReady != null) {
      return restoreReady();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initialize value) initialize,
    required TResult Function(_UpdateSendCountry value) updateSendCountry,
    required TResult Function(_UpdateReceiveCountry value) updateReceiveCountry,
    required TResult Function(_UpdateSendAmount value) updateSendAmount,
    required TResult Function(_UpdateReceiveAmount value) updateReceiveAmount,
    required TResult Function(_ToggleIncludeFees value) toggleIncludeFees,
    required TResult Function(_SelectPaymentMethod value) selectPaymentMethod,
    required TResult Function(_SelectReceivingMethod value)
    selectReceivingMethod,
    required TResult Function(_UpdateRecipientFirstName value)
    updateRecipientFirstName,
    required TResult Function(_UpdateRecipientLastName value)
    updateRecipientLastName,
    required TResult Function(_UpdateRecipientPhone value) updateRecipientPhone,
    required TResult Function(_ValidateAndContinue value) validateAndContinue,
    required TResult Function(_Reset value) reset,
    required TResult Function(_RestoreReady value) restoreReady,
  }) {
    return restoreReady(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initialize value)? initialize,
    TResult? Function(_UpdateSendCountry value)? updateSendCountry,
    TResult? Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult? Function(_UpdateSendAmount value)? updateSendAmount,
    TResult? Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult? Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult? Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult? Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult? Function(_UpdateRecipientFirstName value)?
    updateRecipientFirstName,
    TResult? Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult? Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult? Function(_ValidateAndContinue value)? validateAndContinue,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_RestoreReady value)? restoreReady,
  }) {
    return restoreReady?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initialize value)? initialize,
    TResult Function(_UpdateSendCountry value)? updateSendCountry,
    TResult Function(_UpdateReceiveCountry value)? updateReceiveCountry,
    TResult Function(_UpdateSendAmount value)? updateSendAmount,
    TResult Function(_UpdateReceiveAmount value)? updateReceiveAmount,
    TResult Function(_ToggleIncludeFees value)? toggleIncludeFees,
    TResult Function(_SelectPaymentMethod value)? selectPaymentMethod,
    TResult Function(_SelectReceivingMethod value)? selectReceivingMethod,
    TResult Function(_UpdateRecipientFirstName value)? updateRecipientFirstName,
    TResult Function(_UpdateRecipientLastName value)? updateRecipientLastName,
    TResult Function(_UpdateRecipientPhone value)? updateRecipientPhone,
    TResult Function(_ValidateAndContinue value)? validateAndContinue,
    TResult Function(_Reset value)? reset,
    TResult Function(_RestoreReady value)? restoreReady,
    required TResult orElse(),
  }) {
    if (restoreReady != null) {
      return restoreReady(this);
    }
    return orElse();
  }
}

abstract class _RestoreReady implements TransferEvent {
  const factory _RestoreReady() = _$RestoreReadyImpl;
}

/// @nodoc
mixin _$TransferState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      List<CountryWithMethods> countries,
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType? selectedPaymentMethod,
      ReceivingType? selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
      String? errorMessage,
    )
    ready,
    required TResult Function(
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType selectedPaymentMethod,
      ReceivingType selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
    )
    validated,
    required TResult Function(String message) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      List<CountryWithMethods> countries,
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType? selectedPaymentMethod,
      ReceivingType? selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
      String? errorMessage,
    )?
    ready,
    TResult? Function(
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType selectedPaymentMethod,
      ReceivingType selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
    )?
    validated,
    TResult? Function(String message)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      List<CountryWithMethods> countries,
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType? selectedPaymentMethod,
      ReceivingType? selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
      String? errorMessage,
    )?
    ready,
    TResult Function(
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType selectedPaymentMethod,
      ReceivingType selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
    )?
    validated,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Ready value) ready,
    required TResult Function(Validated value) validated,
    required TResult Function(Error value) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Ready value)? ready,
    TResult? Function(Validated value)? validated,
    TResult? Function(Error value)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Ready value)? ready,
    TResult Function(Validated value)? validated,
    TResult Function(Error value)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferStateCopyWith<$Res> {
  factory $TransferStateCopyWith(
    TransferState value,
    $Res Function(TransferState) then,
  ) = _$TransferStateCopyWithImpl<$Res, TransferState>;
}

/// @nodoc
class _$TransferStateCopyWithImpl<$Res, $Val extends TransferState>
    implements $TransferStateCopyWith<$Res> {
  _$TransferStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
    _$InitialImpl value,
    $Res Function(_$InitialImpl) then,
  ) = __$$InitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$TransferStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
    _$InitialImpl _value,
    $Res Function(_$InitialImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl extends Initial {
  const _$InitialImpl() : super._();

  @override
  String toString() {
    return 'TransferState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      List<CountryWithMethods> countries,
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType? selectedPaymentMethod,
      ReceivingType? selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
      String? errorMessage,
    )
    ready,
    required TResult Function(
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType selectedPaymentMethod,
      ReceivingType selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
    )
    validated,
    required TResult Function(String message) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      List<CountryWithMethods> countries,
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType? selectedPaymentMethod,
      ReceivingType? selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
      String? errorMessage,
    )?
    ready,
    TResult? Function(
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType selectedPaymentMethod,
      ReceivingType selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
    )?
    validated,
    TResult? Function(String message)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      List<CountryWithMethods> countries,
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType? selectedPaymentMethod,
      ReceivingType? selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
      String? errorMessage,
    )?
    ready,
    TResult Function(
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType selectedPaymentMethod,
      ReceivingType selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
    )?
    validated,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Ready value) ready,
    required TResult Function(Validated value) validated,
    required TResult Function(Error value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Ready value)? ready,
    TResult? Function(Validated value)? validated,
    TResult? Function(Error value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Ready value)? ready,
    TResult Function(Validated value)? validated,
    TResult Function(Error value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class Initial extends TransferState {
  const factory Initial() = _$InitialImpl;
  const Initial._() : super._();
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
    _$LoadingImpl value,
    $Res Function(_$LoadingImpl) then,
  ) = __$$LoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$TransferStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
    _$LoadingImpl _value,
    $Res Function(_$LoadingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl extends Loading {
  const _$LoadingImpl() : super._();

  @override
  String toString() {
    return 'TransferState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      List<CountryWithMethods> countries,
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType? selectedPaymentMethod,
      ReceivingType? selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
      String? errorMessage,
    )
    ready,
    required TResult Function(
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType selectedPaymentMethod,
      ReceivingType selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
    )
    validated,
    required TResult Function(String message) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      List<CountryWithMethods> countries,
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType? selectedPaymentMethod,
      ReceivingType? selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
      String? errorMessage,
    )?
    ready,
    TResult? Function(
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType selectedPaymentMethod,
      ReceivingType selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
    )?
    validated,
    TResult? Function(String message)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      List<CountryWithMethods> countries,
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType? selectedPaymentMethod,
      ReceivingType? selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
      String? errorMessage,
    )?
    ready,
    TResult Function(
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType selectedPaymentMethod,
      ReceivingType selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
    )?
    validated,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Ready value) ready,
    required TResult Function(Validated value) validated,
    required TResult Function(Error value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Ready value)? ready,
    TResult? Function(Validated value)? validated,
    TResult? Function(Error value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Ready value)? ready,
    TResult Function(Validated value)? validated,
    TResult Function(Error value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class Loading extends TransferState {
  const factory Loading() = _$LoadingImpl;
  const Loading._() : super._();
}

/// @nodoc
abstract class _$$ReadyImplCopyWith<$Res> {
  factory _$$ReadyImplCopyWith(
    _$ReadyImpl value,
    $Res Function(_$ReadyImpl) then,
  ) = __$$ReadyImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    List<CountryWithMethods> countries,
    CountryWithMethods sendCountry,
    CountryWithMethods receiveCountry,
    double sendAmount,
    double receiveAmount,
    bool includeFees,
    double fees,
    double exchangeRate,
    PaymentType? selectedPaymentMethod,
    ReceivingType? selectedReceivingMethod,
    String recipientFirstName,
    String recipientLastName,
    String recipientPhone,
    String? errorMessage,
  });

  $CountryWithMethodsCopyWith<$Res> get sendCountry;
  $CountryWithMethodsCopyWith<$Res> get receiveCountry;
  $PaymentTypeCopyWith<$Res>? get selectedPaymentMethod;
  $ReceivingTypeCopyWith<$Res>? get selectedReceivingMethod;
}

/// @nodoc
class __$$ReadyImplCopyWithImpl<$Res>
    extends _$TransferStateCopyWithImpl<$Res, _$ReadyImpl>
    implements _$$ReadyImplCopyWith<$Res> {
  __$$ReadyImplCopyWithImpl(
    _$ReadyImpl _value,
    $Res Function(_$ReadyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? countries = null,
    Object? sendCountry = null,
    Object? receiveCountry = null,
    Object? sendAmount = null,
    Object? receiveAmount = null,
    Object? includeFees = null,
    Object? fees = null,
    Object? exchangeRate = null,
    Object? selectedPaymentMethod = freezed,
    Object? selectedReceivingMethod = freezed,
    Object? recipientFirstName = null,
    Object? recipientLastName = null,
    Object? recipientPhone = null,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _$ReadyImpl(
        countries: null == countries
            ? _value._countries
            : countries // ignore: cast_nullable_to_non_nullable
                  as List<CountryWithMethods>,
        sendCountry: null == sendCountry
            ? _value.sendCountry
            : sendCountry // ignore: cast_nullable_to_non_nullable
                  as CountryWithMethods,
        receiveCountry: null == receiveCountry
            ? _value.receiveCountry
            : receiveCountry // ignore: cast_nullable_to_non_nullable
                  as CountryWithMethods,
        sendAmount: null == sendAmount
            ? _value.sendAmount
            : sendAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        receiveAmount: null == receiveAmount
            ? _value.receiveAmount
            : receiveAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        includeFees: null == includeFees
            ? _value.includeFees
            : includeFees // ignore: cast_nullable_to_non_nullable
                  as bool,
        fees: null == fees
            ? _value.fees
            : fees // ignore: cast_nullable_to_non_nullable
                  as double,
        exchangeRate: null == exchangeRate
            ? _value.exchangeRate
            : exchangeRate // ignore: cast_nullable_to_non_nullable
                  as double,
        selectedPaymentMethod: freezed == selectedPaymentMethod
            ? _value.selectedPaymentMethod
            : selectedPaymentMethod // ignore: cast_nullable_to_non_nullable
                  as PaymentType?,
        selectedReceivingMethod: freezed == selectedReceivingMethod
            ? _value.selectedReceivingMethod
            : selectedReceivingMethod // ignore: cast_nullable_to_non_nullable
                  as ReceivingType?,
        recipientFirstName: null == recipientFirstName
            ? _value.recipientFirstName
            : recipientFirstName // ignore: cast_nullable_to_non_nullable
                  as String,
        recipientLastName: null == recipientLastName
            ? _value.recipientLastName
            : recipientLastName // ignore: cast_nullable_to_non_nullable
                  as String,
        recipientPhone: null == recipientPhone
            ? _value.recipientPhone
            : recipientPhone // ignore: cast_nullable_to_non_nullable
                  as String,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CountryWithMethodsCopyWith<$Res> get sendCountry {
    return $CountryWithMethodsCopyWith<$Res>(_value.sendCountry, (value) {
      return _then(_value.copyWith(sendCountry: value));
    });
  }

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CountryWithMethodsCopyWith<$Res> get receiveCountry {
    return $CountryWithMethodsCopyWith<$Res>(_value.receiveCountry, (value) {
      return _then(_value.copyWith(receiveCountry: value));
    });
  }

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaymentTypeCopyWith<$Res>? get selectedPaymentMethod {
    if (_value.selectedPaymentMethod == null) {
      return null;
    }

    return $PaymentTypeCopyWith<$Res>(_value.selectedPaymentMethod!, (value) {
      return _then(_value.copyWith(selectedPaymentMethod: value));
    });
  }

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReceivingTypeCopyWith<$Res>? get selectedReceivingMethod {
    if (_value.selectedReceivingMethod == null) {
      return null;
    }

    return $ReceivingTypeCopyWith<$Res>(_value.selectedReceivingMethod!, (
      value,
    ) {
      return _then(_value.copyWith(selectedReceivingMethod: value));
    });
  }
}

/// @nodoc

class _$ReadyImpl extends Ready {
  const _$ReadyImpl({
    required final List<CountryWithMethods> countries,
    required this.sendCountry,
    required this.receiveCountry,
    required this.sendAmount,
    required this.receiveAmount,
    required this.includeFees,
    required this.fees,
    required this.exchangeRate,
    this.selectedPaymentMethod,
    this.selectedReceivingMethod,
    this.recipientFirstName = '',
    this.recipientLastName = '',
    this.recipientPhone = '',
    this.errorMessage,
  }) : _countries = countries,
       super._();

  final List<CountryWithMethods> _countries;
  @override
  List<CountryWithMethods> get countries {
    if (_countries is EqualUnmodifiableListView) return _countries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_countries);
  }

  @override
  final CountryWithMethods sendCountry;
  @override
  final CountryWithMethods receiveCountry;
  @override
  final double sendAmount;
  @override
  final double receiveAmount;
  @override
  final bool includeFees;
  @override
  final double fees;
  @override
  final double exchangeRate;
  @override
  final PaymentType? selectedPaymentMethod;
  @override
  final ReceivingType? selectedReceivingMethod;
  @override
  @JsonKey()
  final String recipientFirstName;
  @override
  @JsonKey()
  final String recipientLastName;
  @override
  @JsonKey()
  final String recipientPhone;
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'TransferState.ready(countries: $countries, sendCountry: $sendCountry, receiveCountry: $receiveCountry, sendAmount: $sendAmount, receiveAmount: $receiveAmount, includeFees: $includeFees, fees: $fees, exchangeRate: $exchangeRate, selectedPaymentMethod: $selectedPaymentMethod, selectedReceivingMethod: $selectedReceivingMethod, recipientFirstName: $recipientFirstName, recipientLastName: $recipientLastName, recipientPhone: $recipientPhone, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReadyImpl &&
            const DeepCollectionEquality().equals(
              other._countries,
              _countries,
            ) &&
            (identical(other.sendCountry, sendCountry) ||
                other.sendCountry == sendCountry) &&
            (identical(other.receiveCountry, receiveCountry) ||
                other.receiveCountry == receiveCountry) &&
            (identical(other.sendAmount, sendAmount) ||
                other.sendAmount == sendAmount) &&
            (identical(other.receiveAmount, receiveAmount) ||
                other.receiveAmount == receiveAmount) &&
            (identical(other.includeFees, includeFees) ||
                other.includeFees == includeFees) &&
            (identical(other.fees, fees) || other.fees == fees) &&
            (identical(other.exchangeRate, exchangeRate) ||
                other.exchangeRate == exchangeRate) &&
            (identical(other.selectedPaymentMethod, selectedPaymentMethod) ||
                other.selectedPaymentMethod == selectedPaymentMethod) &&
            (identical(
                  other.selectedReceivingMethod,
                  selectedReceivingMethod,
                ) ||
                other.selectedReceivingMethod == selectedReceivingMethod) &&
            (identical(other.recipientFirstName, recipientFirstName) ||
                other.recipientFirstName == recipientFirstName) &&
            (identical(other.recipientLastName, recipientLastName) ||
                other.recipientLastName == recipientLastName) &&
            (identical(other.recipientPhone, recipientPhone) ||
                other.recipientPhone == recipientPhone) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_countries),
    sendCountry,
    receiveCountry,
    sendAmount,
    receiveAmount,
    includeFees,
    fees,
    exchangeRate,
    selectedPaymentMethod,
    selectedReceivingMethod,
    recipientFirstName,
    recipientLastName,
    recipientPhone,
    errorMessage,
  );

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReadyImplCopyWith<_$ReadyImpl> get copyWith =>
      __$$ReadyImplCopyWithImpl<_$ReadyImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      List<CountryWithMethods> countries,
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType? selectedPaymentMethod,
      ReceivingType? selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
      String? errorMessage,
    )
    ready,
    required TResult Function(
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType selectedPaymentMethod,
      ReceivingType selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
    )
    validated,
    required TResult Function(String message) error,
  }) {
    return ready(
      countries,
      sendCountry,
      receiveCountry,
      sendAmount,
      receiveAmount,
      includeFees,
      fees,
      exchangeRate,
      selectedPaymentMethod,
      selectedReceivingMethod,
      recipientFirstName,
      recipientLastName,
      recipientPhone,
      errorMessage,
    );
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      List<CountryWithMethods> countries,
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType? selectedPaymentMethod,
      ReceivingType? selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
      String? errorMessage,
    )?
    ready,
    TResult? Function(
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType selectedPaymentMethod,
      ReceivingType selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
    )?
    validated,
    TResult? Function(String message)? error,
  }) {
    return ready?.call(
      countries,
      sendCountry,
      receiveCountry,
      sendAmount,
      receiveAmount,
      includeFees,
      fees,
      exchangeRate,
      selectedPaymentMethod,
      selectedReceivingMethod,
      recipientFirstName,
      recipientLastName,
      recipientPhone,
      errorMessage,
    );
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      List<CountryWithMethods> countries,
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType? selectedPaymentMethod,
      ReceivingType? selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
      String? errorMessage,
    )?
    ready,
    TResult Function(
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType selectedPaymentMethod,
      ReceivingType selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
    )?
    validated,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (ready != null) {
      return ready(
        countries,
        sendCountry,
        receiveCountry,
        sendAmount,
        receiveAmount,
        includeFees,
        fees,
        exchangeRate,
        selectedPaymentMethod,
        selectedReceivingMethod,
        recipientFirstName,
        recipientLastName,
        recipientPhone,
        errorMessage,
      );
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Ready value) ready,
    required TResult Function(Validated value) validated,
    required TResult Function(Error value) error,
  }) {
    return ready(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Ready value)? ready,
    TResult? Function(Validated value)? validated,
    TResult? Function(Error value)? error,
  }) {
    return ready?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Ready value)? ready,
    TResult Function(Validated value)? validated,
    TResult Function(Error value)? error,
    required TResult orElse(),
  }) {
    if (ready != null) {
      return ready(this);
    }
    return orElse();
  }
}

abstract class Ready extends TransferState {
  const factory Ready({
    required final List<CountryWithMethods> countries,
    required final CountryWithMethods sendCountry,
    required final CountryWithMethods receiveCountry,
    required final double sendAmount,
    required final double receiveAmount,
    required final bool includeFees,
    required final double fees,
    required final double exchangeRate,
    final PaymentType? selectedPaymentMethod,
    final ReceivingType? selectedReceivingMethod,
    final String recipientFirstName,
    final String recipientLastName,
    final String recipientPhone,
    final String? errorMessage,
  }) = _$ReadyImpl;
  const Ready._() : super._();

  List<CountryWithMethods> get countries;
  CountryWithMethods get sendCountry;
  CountryWithMethods get receiveCountry;
  double get sendAmount;
  double get receiveAmount;
  bool get includeFees;
  double get fees;
  double get exchangeRate;
  PaymentType? get selectedPaymentMethod;
  ReceivingType? get selectedReceivingMethod;
  String get recipientFirstName;
  String get recipientLastName;
  String get recipientPhone;
  String? get errorMessage;

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReadyImplCopyWith<_$ReadyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ValidatedImplCopyWith<$Res> {
  factory _$$ValidatedImplCopyWith(
    _$ValidatedImpl value,
    $Res Function(_$ValidatedImpl) then,
  ) = __$$ValidatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    CountryWithMethods sendCountry,
    CountryWithMethods receiveCountry,
    double sendAmount,
    double receiveAmount,
    bool includeFees,
    double fees,
    double exchangeRate,
    PaymentType selectedPaymentMethod,
    ReceivingType selectedReceivingMethod,
    String recipientFirstName,
    String recipientLastName,
    String recipientPhone,
  });

  $CountryWithMethodsCopyWith<$Res> get sendCountry;
  $CountryWithMethodsCopyWith<$Res> get receiveCountry;
  $PaymentTypeCopyWith<$Res> get selectedPaymentMethod;
  $ReceivingTypeCopyWith<$Res> get selectedReceivingMethod;
}

/// @nodoc
class __$$ValidatedImplCopyWithImpl<$Res>
    extends _$TransferStateCopyWithImpl<$Res, _$ValidatedImpl>
    implements _$$ValidatedImplCopyWith<$Res> {
  __$$ValidatedImplCopyWithImpl(
    _$ValidatedImpl _value,
    $Res Function(_$ValidatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sendCountry = null,
    Object? receiveCountry = null,
    Object? sendAmount = null,
    Object? receiveAmount = null,
    Object? includeFees = null,
    Object? fees = null,
    Object? exchangeRate = null,
    Object? selectedPaymentMethod = null,
    Object? selectedReceivingMethod = null,
    Object? recipientFirstName = null,
    Object? recipientLastName = null,
    Object? recipientPhone = null,
  }) {
    return _then(
      _$ValidatedImpl(
        sendCountry: null == sendCountry
            ? _value.sendCountry
            : sendCountry // ignore: cast_nullable_to_non_nullable
                  as CountryWithMethods,
        receiveCountry: null == receiveCountry
            ? _value.receiveCountry
            : receiveCountry // ignore: cast_nullable_to_non_nullable
                  as CountryWithMethods,
        sendAmount: null == sendAmount
            ? _value.sendAmount
            : sendAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        receiveAmount: null == receiveAmount
            ? _value.receiveAmount
            : receiveAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        includeFees: null == includeFees
            ? _value.includeFees
            : includeFees // ignore: cast_nullable_to_non_nullable
                  as bool,
        fees: null == fees
            ? _value.fees
            : fees // ignore: cast_nullable_to_non_nullable
                  as double,
        exchangeRate: null == exchangeRate
            ? _value.exchangeRate
            : exchangeRate // ignore: cast_nullable_to_non_nullable
                  as double,
        selectedPaymentMethod: null == selectedPaymentMethod
            ? _value.selectedPaymentMethod
            : selectedPaymentMethod // ignore: cast_nullable_to_non_nullable
                  as PaymentType,
        selectedReceivingMethod: null == selectedReceivingMethod
            ? _value.selectedReceivingMethod
            : selectedReceivingMethod // ignore: cast_nullable_to_non_nullable
                  as ReceivingType,
        recipientFirstName: null == recipientFirstName
            ? _value.recipientFirstName
            : recipientFirstName // ignore: cast_nullable_to_non_nullable
                  as String,
        recipientLastName: null == recipientLastName
            ? _value.recipientLastName
            : recipientLastName // ignore: cast_nullable_to_non_nullable
                  as String,
        recipientPhone: null == recipientPhone
            ? _value.recipientPhone
            : recipientPhone // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CountryWithMethodsCopyWith<$Res> get sendCountry {
    return $CountryWithMethodsCopyWith<$Res>(_value.sendCountry, (value) {
      return _then(_value.copyWith(sendCountry: value));
    });
  }

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CountryWithMethodsCopyWith<$Res> get receiveCountry {
    return $CountryWithMethodsCopyWith<$Res>(_value.receiveCountry, (value) {
      return _then(_value.copyWith(receiveCountry: value));
    });
  }

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaymentTypeCopyWith<$Res> get selectedPaymentMethod {
    return $PaymentTypeCopyWith<$Res>(_value.selectedPaymentMethod, (value) {
      return _then(_value.copyWith(selectedPaymentMethod: value));
    });
  }

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReceivingTypeCopyWith<$Res> get selectedReceivingMethod {
    return $ReceivingTypeCopyWith<$Res>(_value.selectedReceivingMethod, (
      value,
    ) {
      return _then(_value.copyWith(selectedReceivingMethod: value));
    });
  }
}

/// @nodoc

class _$ValidatedImpl extends Validated {
  const _$ValidatedImpl({
    required this.sendCountry,
    required this.receiveCountry,
    required this.sendAmount,
    required this.receiveAmount,
    required this.includeFees,
    required this.fees,
    required this.exchangeRate,
    required this.selectedPaymentMethod,
    required this.selectedReceivingMethod,
    required this.recipientFirstName,
    required this.recipientLastName,
    required this.recipientPhone,
  }) : super._();

  @override
  final CountryWithMethods sendCountry;
  @override
  final CountryWithMethods receiveCountry;
  @override
  final double sendAmount;
  @override
  final double receiveAmount;
  @override
  final bool includeFees;
  @override
  final double fees;
  @override
  final double exchangeRate;
  @override
  final PaymentType selectedPaymentMethod;
  @override
  final ReceivingType selectedReceivingMethod;
  @override
  final String recipientFirstName;
  @override
  final String recipientLastName;
  @override
  final String recipientPhone;

  @override
  String toString() {
    return 'TransferState.validated(sendCountry: $sendCountry, receiveCountry: $receiveCountry, sendAmount: $sendAmount, receiveAmount: $receiveAmount, includeFees: $includeFees, fees: $fees, exchangeRate: $exchangeRate, selectedPaymentMethod: $selectedPaymentMethod, selectedReceivingMethod: $selectedReceivingMethod, recipientFirstName: $recipientFirstName, recipientLastName: $recipientLastName, recipientPhone: $recipientPhone)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ValidatedImpl &&
            (identical(other.sendCountry, sendCountry) ||
                other.sendCountry == sendCountry) &&
            (identical(other.receiveCountry, receiveCountry) ||
                other.receiveCountry == receiveCountry) &&
            (identical(other.sendAmount, sendAmount) ||
                other.sendAmount == sendAmount) &&
            (identical(other.receiveAmount, receiveAmount) ||
                other.receiveAmount == receiveAmount) &&
            (identical(other.includeFees, includeFees) ||
                other.includeFees == includeFees) &&
            (identical(other.fees, fees) || other.fees == fees) &&
            (identical(other.exchangeRate, exchangeRate) ||
                other.exchangeRate == exchangeRate) &&
            (identical(other.selectedPaymentMethod, selectedPaymentMethod) ||
                other.selectedPaymentMethod == selectedPaymentMethod) &&
            (identical(
                  other.selectedReceivingMethod,
                  selectedReceivingMethod,
                ) ||
                other.selectedReceivingMethod == selectedReceivingMethod) &&
            (identical(other.recipientFirstName, recipientFirstName) ||
                other.recipientFirstName == recipientFirstName) &&
            (identical(other.recipientLastName, recipientLastName) ||
                other.recipientLastName == recipientLastName) &&
            (identical(other.recipientPhone, recipientPhone) ||
                other.recipientPhone == recipientPhone));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    sendCountry,
    receiveCountry,
    sendAmount,
    receiveAmount,
    includeFees,
    fees,
    exchangeRate,
    selectedPaymentMethod,
    selectedReceivingMethod,
    recipientFirstName,
    recipientLastName,
    recipientPhone,
  );

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ValidatedImplCopyWith<_$ValidatedImpl> get copyWith =>
      __$$ValidatedImplCopyWithImpl<_$ValidatedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      List<CountryWithMethods> countries,
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType? selectedPaymentMethod,
      ReceivingType? selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
      String? errorMessage,
    )
    ready,
    required TResult Function(
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType selectedPaymentMethod,
      ReceivingType selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
    )
    validated,
    required TResult Function(String message) error,
  }) {
    return validated(
      sendCountry,
      receiveCountry,
      sendAmount,
      receiveAmount,
      includeFees,
      fees,
      exchangeRate,
      selectedPaymentMethod,
      selectedReceivingMethod,
      recipientFirstName,
      recipientLastName,
      recipientPhone,
    );
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      List<CountryWithMethods> countries,
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType? selectedPaymentMethod,
      ReceivingType? selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
      String? errorMessage,
    )?
    ready,
    TResult? Function(
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType selectedPaymentMethod,
      ReceivingType selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
    )?
    validated,
    TResult? Function(String message)? error,
  }) {
    return validated?.call(
      sendCountry,
      receiveCountry,
      sendAmount,
      receiveAmount,
      includeFees,
      fees,
      exchangeRate,
      selectedPaymentMethod,
      selectedReceivingMethod,
      recipientFirstName,
      recipientLastName,
      recipientPhone,
    );
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      List<CountryWithMethods> countries,
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType? selectedPaymentMethod,
      ReceivingType? selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
      String? errorMessage,
    )?
    ready,
    TResult Function(
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType selectedPaymentMethod,
      ReceivingType selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
    )?
    validated,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (validated != null) {
      return validated(
        sendCountry,
        receiveCountry,
        sendAmount,
        receiveAmount,
        includeFees,
        fees,
        exchangeRate,
        selectedPaymentMethod,
        selectedReceivingMethod,
        recipientFirstName,
        recipientLastName,
        recipientPhone,
      );
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Ready value) ready,
    required TResult Function(Validated value) validated,
    required TResult Function(Error value) error,
  }) {
    return validated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Ready value)? ready,
    TResult? Function(Validated value)? validated,
    TResult? Function(Error value)? error,
  }) {
    return validated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Ready value)? ready,
    TResult Function(Validated value)? validated,
    TResult Function(Error value)? error,
    required TResult orElse(),
  }) {
    if (validated != null) {
      return validated(this);
    }
    return orElse();
  }
}

abstract class Validated extends TransferState {
  const factory Validated({
    required final CountryWithMethods sendCountry,
    required final CountryWithMethods receiveCountry,
    required final double sendAmount,
    required final double receiveAmount,
    required final bool includeFees,
    required final double fees,
    required final double exchangeRate,
    required final PaymentType selectedPaymentMethod,
    required final ReceivingType selectedReceivingMethod,
    required final String recipientFirstName,
    required final String recipientLastName,
    required final String recipientPhone,
  }) = _$ValidatedImpl;
  const Validated._() : super._();

  CountryWithMethods get sendCountry;
  CountryWithMethods get receiveCountry;
  double get sendAmount;
  double get receiveAmount;
  bool get includeFees;
  double get fees;
  double get exchangeRate;
  PaymentType get selectedPaymentMethod;
  ReceivingType get selectedReceivingMethod;
  String get recipientFirstName;
  String get recipientLastName;
  String get recipientPhone;

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ValidatedImplCopyWith<_$ValidatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(
    _$ErrorImpl value,
    $Res Function(_$ErrorImpl) then,
  ) = __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$ErrorImplCopyWithImpl<$Res>
    extends _$TransferStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
    _$ErrorImpl _value,
    $Res Function(_$ErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null}) {
    return _then(
      _$ErrorImpl(
        null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$ErrorImpl extends Error {
  const _$ErrorImpl(this.message) : super._();

  @override
  final String message;

  @override
  String toString() {
    return 'TransferState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      __$$ErrorImplCopyWithImpl<_$ErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      List<CountryWithMethods> countries,
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType? selectedPaymentMethod,
      ReceivingType? selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
      String? errorMessage,
    )
    ready,
    required TResult Function(
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType selectedPaymentMethod,
      ReceivingType selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
    )
    validated,
    required TResult Function(String message) error,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      List<CountryWithMethods> countries,
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType? selectedPaymentMethod,
      ReceivingType? selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
      String? errorMessage,
    )?
    ready,
    TResult? Function(
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType selectedPaymentMethod,
      ReceivingType selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
    )?
    validated,
    TResult? Function(String message)? error,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      List<CountryWithMethods> countries,
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType? selectedPaymentMethod,
      ReceivingType? selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
      String? errorMessage,
    )?
    ready,
    TResult Function(
      CountryWithMethods sendCountry,
      CountryWithMethods receiveCountry,
      double sendAmount,
      double receiveAmount,
      bool includeFees,
      double fees,
      double exchangeRate,
      PaymentType selectedPaymentMethod,
      ReceivingType selectedReceivingMethod,
      String recipientFirstName,
      String recipientLastName,
      String recipientPhone,
    )?
    validated,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Ready value) ready,
    required TResult Function(Validated value) validated,
    required TResult Function(Error value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Ready value)? ready,
    TResult? Function(Validated value)? validated,
    TResult? Function(Error value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Ready value)? ready,
    TResult Function(Validated value)? validated,
    TResult Function(Error value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class Error extends TransferState {
  const factory Error(final String message) = _$ErrorImpl;
  const Error._() : super._();

  String get message;

  /// Create a copy of TransferState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
