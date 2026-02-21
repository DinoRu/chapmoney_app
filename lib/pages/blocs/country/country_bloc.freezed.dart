// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'country_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$CountryEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int limit, int offset) loadCountries,
    required TResult Function(String currencyId) loadCountriesByCurrency,
    required TResult Function(String query) searchCountries,
    required TResult Function(CountryWithMethods country) selectCountry,
    required TResult Function() refreshCountries,
    required TResult Function() clearSelection,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int limit, int offset)? loadCountries,
    TResult? Function(String currencyId)? loadCountriesByCurrency,
    TResult? Function(String query)? searchCountries,
    TResult? Function(CountryWithMethods country)? selectCountry,
    TResult? Function()? refreshCountries,
    TResult? Function()? clearSelection,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int limit, int offset)? loadCountries,
    TResult Function(String currencyId)? loadCountriesByCurrency,
    TResult Function(String query)? searchCountries,
    TResult Function(CountryWithMethods country)? selectCountry,
    TResult Function()? refreshCountries,
    TResult Function()? clearSelection,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadCountries value) loadCountries,
    required TResult Function(_LoadCountriesByCurrency value)
    loadCountriesByCurrency,
    required TResult Function(_SearchCountries value) searchCountries,
    required TResult Function(_SelectCountry value) selectCountry,
    required TResult Function(_RefreshCountries value) refreshCountries,
    required TResult Function(_ClearSelection value) clearSelection,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadCountries value)? loadCountries,
    TResult? Function(_LoadCountriesByCurrency value)? loadCountriesByCurrency,
    TResult? Function(_SearchCountries value)? searchCountries,
    TResult? Function(_SelectCountry value)? selectCountry,
    TResult? Function(_RefreshCountries value)? refreshCountries,
    TResult? Function(_ClearSelection value)? clearSelection,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadCountries value)? loadCountries,
    TResult Function(_LoadCountriesByCurrency value)? loadCountriesByCurrency,
    TResult Function(_SearchCountries value)? searchCountries,
    TResult Function(_SelectCountry value)? selectCountry,
    TResult Function(_RefreshCountries value)? refreshCountries,
    TResult Function(_ClearSelection value)? clearSelection,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CountryEventCopyWith<$Res> {
  factory $CountryEventCopyWith(
    CountryEvent value,
    $Res Function(CountryEvent) then,
  ) = _$CountryEventCopyWithImpl<$Res, CountryEvent>;
}

/// @nodoc
class _$CountryEventCopyWithImpl<$Res, $Val extends CountryEvent>
    implements $CountryEventCopyWith<$Res> {
  _$CountryEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CountryEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$LoadCountriesImplCopyWith<$Res> {
  factory _$$LoadCountriesImplCopyWith(
    _$LoadCountriesImpl value,
    $Res Function(_$LoadCountriesImpl) then,
  ) = __$$LoadCountriesImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int limit, int offset});
}

/// @nodoc
class __$$LoadCountriesImplCopyWithImpl<$Res>
    extends _$CountryEventCopyWithImpl<$Res, _$LoadCountriesImpl>
    implements _$$LoadCountriesImplCopyWith<$Res> {
  __$$LoadCountriesImplCopyWithImpl(
    _$LoadCountriesImpl _value,
    $Res Function(_$LoadCountriesImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CountryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? limit = null, Object? offset = null}) {
    return _then(
      _$LoadCountriesImpl(
        limit: null == limit
            ? _value.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as int,
        offset: null == offset
            ? _value.offset
            : offset // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$LoadCountriesImpl implements _LoadCountries {
  const _$LoadCountriesImpl({this.limit = 100, this.offset = 0});

  @override
  @JsonKey()
  final int limit;
  @override
  @JsonKey()
  final int offset;

  @override
  String toString() {
    return 'CountryEvent.loadCountries(limit: $limit, offset: $offset)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadCountriesImpl &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.offset, offset) || other.offset == offset));
  }

  @override
  int get hashCode => Object.hash(runtimeType, limit, offset);

  /// Create a copy of CountryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadCountriesImplCopyWith<_$LoadCountriesImpl> get copyWith =>
      __$$LoadCountriesImplCopyWithImpl<_$LoadCountriesImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int limit, int offset) loadCountries,
    required TResult Function(String currencyId) loadCountriesByCurrency,
    required TResult Function(String query) searchCountries,
    required TResult Function(CountryWithMethods country) selectCountry,
    required TResult Function() refreshCountries,
    required TResult Function() clearSelection,
  }) {
    return loadCountries(limit, offset);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int limit, int offset)? loadCountries,
    TResult? Function(String currencyId)? loadCountriesByCurrency,
    TResult? Function(String query)? searchCountries,
    TResult? Function(CountryWithMethods country)? selectCountry,
    TResult? Function()? refreshCountries,
    TResult? Function()? clearSelection,
  }) {
    return loadCountries?.call(limit, offset);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int limit, int offset)? loadCountries,
    TResult Function(String currencyId)? loadCountriesByCurrency,
    TResult Function(String query)? searchCountries,
    TResult Function(CountryWithMethods country)? selectCountry,
    TResult Function()? refreshCountries,
    TResult Function()? clearSelection,
    required TResult orElse(),
  }) {
    if (loadCountries != null) {
      return loadCountries(limit, offset);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadCountries value) loadCountries,
    required TResult Function(_LoadCountriesByCurrency value)
    loadCountriesByCurrency,
    required TResult Function(_SearchCountries value) searchCountries,
    required TResult Function(_SelectCountry value) selectCountry,
    required TResult Function(_RefreshCountries value) refreshCountries,
    required TResult Function(_ClearSelection value) clearSelection,
  }) {
    return loadCountries(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadCountries value)? loadCountries,
    TResult? Function(_LoadCountriesByCurrency value)? loadCountriesByCurrency,
    TResult? Function(_SearchCountries value)? searchCountries,
    TResult? Function(_SelectCountry value)? selectCountry,
    TResult? Function(_RefreshCountries value)? refreshCountries,
    TResult? Function(_ClearSelection value)? clearSelection,
  }) {
    return loadCountries?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadCountries value)? loadCountries,
    TResult Function(_LoadCountriesByCurrency value)? loadCountriesByCurrency,
    TResult Function(_SearchCountries value)? searchCountries,
    TResult Function(_SelectCountry value)? selectCountry,
    TResult Function(_RefreshCountries value)? refreshCountries,
    TResult Function(_ClearSelection value)? clearSelection,
    required TResult orElse(),
  }) {
    if (loadCountries != null) {
      return loadCountries(this);
    }
    return orElse();
  }
}

abstract class _LoadCountries implements CountryEvent {
  const factory _LoadCountries({final int limit, final int offset}) =
      _$LoadCountriesImpl;

  int get limit;
  int get offset;

  /// Create a copy of CountryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoadCountriesImplCopyWith<_$LoadCountriesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoadCountriesByCurrencyImplCopyWith<$Res> {
  factory _$$LoadCountriesByCurrencyImplCopyWith(
    _$LoadCountriesByCurrencyImpl value,
    $Res Function(_$LoadCountriesByCurrencyImpl) then,
  ) = __$$LoadCountriesByCurrencyImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String currencyId});
}

/// @nodoc
class __$$LoadCountriesByCurrencyImplCopyWithImpl<$Res>
    extends _$CountryEventCopyWithImpl<$Res, _$LoadCountriesByCurrencyImpl>
    implements _$$LoadCountriesByCurrencyImplCopyWith<$Res> {
  __$$LoadCountriesByCurrencyImplCopyWithImpl(
    _$LoadCountriesByCurrencyImpl _value,
    $Res Function(_$LoadCountriesByCurrencyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CountryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? currencyId = null}) {
    return _then(
      _$LoadCountriesByCurrencyImpl(
        currencyId: null == currencyId
            ? _value.currencyId
            : currencyId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$LoadCountriesByCurrencyImpl implements _LoadCountriesByCurrency {
  const _$LoadCountriesByCurrencyImpl({required this.currencyId});

  @override
  final String currencyId;

  @override
  String toString() {
    return 'CountryEvent.loadCountriesByCurrency(currencyId: $currencyId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadCountriesByCurrencyImpl &&
            (identical(other.currencyId, currencyId) ||
                other.currencyId == currencyId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, currencyId);

  /// Create a copy of CountryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadCountriesByCurrencyImplCopyWith<_$LoadCountriesByCurrencyImpl>
  get copyWith =>
      __$$LoadCountriesByCurrencyImplCopyWithImpl<
        _$LoadCountriesByCurrencyImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int limit, int offset) loadCountries,
    required TResult Function(String currencyId) loadCountriesByCurrency,
    required TResult Function(String query) searchCountries,
    required TResult Function(CountryWithMethods country) selectCountry,
    required TResult Function() refreshCountries,
    required TResult Function() clearSelection,
  }) {
    return loadCountriesByCurrency(currencyId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int limit, int offset)? loadCountries,
    TResult? Function(String currencyId)? loadCountriesByCurrency,
    TResult? Function(String query)? searchCountries,
    TResult? Function(CountryWithMethods country)? selectCountry,
    TResult? Function()? refreshCountries,
    TResult? Function()? clearSelection,
  }) {
    return loadCountriesByCurrency?.call(currencyId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int limit, int offset)? loadCountries,
    TResult Function(String currencyId)? loadCountriesByCurrency,
    TResult Function(String query)? searchCountries,
    TResult Function(CountryWithMethods country)? selectCountry,
    TResult Function()? refreshCountries,
    TResult Function()? clearSelection,
    required TResult orElse(),
  }) {
    if (loadCountriesByCurrency != null) {
      return loadCountriesByCurrency(currencyId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadCountries value) loadCountries,
    required TResult Function(_LoadCountriesByCurrency value)
    loadCountriesByCurrency,
    required TResult Function(_SearchCountries value) searchCountries,
    required TResult Function(_SelectCountry value) selectCountry,
    required TResult Function(_RefreshCountries value) refreshCountries,
    required TResult Function(_ClearSelection value) clearSelection,
  }) {
    return loadCountriesByCurrency(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadCountries value)? loadCountries,
    TResult? Function(_LoadCountriesByCurrency value)? loadCountriesByCurrency,
    TResult? Function(_SearchCountries value)? searchCountries,
    TResult? Function(_SelectCountry value)? selectCountry,
    TResult? Function(_RefreshCountries value)? refreshCountries,
    TResult? Function(_ClearSelection value)? clearSelection,
  }) {
    return loadCountriesByCurrency?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadCountries value)? loadCountries,
    TResult Function(_LoadCountriesByCurrency value)? loadCountriesByCurrency,
    TResult Function(_SearchCountries value)? searchCountries,
    TResult Function(_SelectCountry value)? selectCountry,
    TResult Function(_RefreshCountries value)? refreshCountries,
    TResult Function(_ClearSelection value)? clearSelection,
    required TResult orElse(),
  }) {
    if (loadCountriesByCurrency != null) {
      return loadCountriesByCurrency(this);
    }
    return orElse();
  }
}

abstract class _LoadCountriesByCurrency implements CountryEvent {
  const factory _LoadCountriesByCurrency({required final String currencyId}) =
      _$LoadCountriesByCurrencyImpl;

  String get currencyId;

  /// Create a copy of CountryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoadCountriesByCurrencyImplCopyWith<_$LoadCountriesByCurrencyImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SearchCountriesImplCopyWith<$Res> {
  factory _$$SearchCountriesImplCopyWith(
    _$SearchCountriesImpl value,
    $Res Function(_$SearchCountriesImpl) then,
  ) = __$$SearchCountriesImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String query});
}

/// @nodoc
class __$$SearchCountriesImplCopyWithImpl<$Res>
    extends _$CountryEventCopyWithImpl<$Res, _$SearchCountriesImpl>
    implements _$$SearchCountriesImplCopyWith<$Res> {
  __$$SearchCountriesImplCopyWithImpl(
    _$SearchCountriesImpl _value,
    $Res Function(_$SearchCountriesImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CountryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? query = null}) {
    return _then(
      _$SearchCountriesImpl(
        query: null == query
            ? _value.query
            : query // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$SearchCountriesImpl implements _SearchCountries {
  const _$SearchCountriesImpl({required this.query});

  @override
  final String query;

  @override
  String toString() {
    return 'CountryEvent.searchCountries(query: $query)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchCountriesImpl &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, query);

  /// Create a copy of CountryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchCountriesImplCopyWith<_$SearchCountriesImpl> get copyWith =>
      __$$SearchCountriesImplCopyWithImpl<_$SearchCountriesImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int limit, int offset) loadCountries,
    required TResult Function(String currencyId) loadCountriesByCurrency,
    required TResult Function(String query) searchCountries,
    required TResult Function(CountryWithMethods country) selectCountry,
    required TResult Function() refreshCountries,
    required TResult Function() clearSelection,
  }) {
    return searchCountries(query);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int limit, int offset)? loadCountries,
    TResult? Function(String currencyId)? loadCountriesByCurrency,
    TResult? Function(String query)? searchCountries,
    TResult? Function(CountryWithMethods country)? selectCountry,
    TResult? Function()? refreshCountries,
    TResult? Function()? clearSelection,
  }) {
    return searchCountries?.call(query);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int limit, int offset)? loadCountries,
    TResult Function(String currencyId)? loadCountriesByCurrency,
    TResult Function(String query)? searchCountries,
    TResult Function(CountryWithMethods country)? selectCountry,
    TResult Function()? refreshCountries,
    TResult Function()? clearSelection,
    required TResult orElse(),
  }) {
    if (searchCountries != null) {
      return searchCountries(query);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadCountries value) loadCountries,
    required TResult Function(_LoadCountriesByCurrency value)
    loadCountriesByCurrency,
    required TResult Function(_SearchCountries value) searchCountries,
    required TResult Function(_SelectCountry value) selectCountry,
    required TResult Function(_RefreshCountries value) refreshCountries,
    required TResult Function(_ClearSelection value) clearSelection,
  }) {
    return searchCountries(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadCountries value)? loadCountries,
    TResult? Function(_LoadCountriesByCurrency value)? loadCountriesByCurrency,
    TResult? Function(_SearchCountries value)? searchCountries,
    TResult? Function(_SelectCountry value)? selectCountry,
    TResult? Function(_RefreshCountries value)? refreshCountries,
    TResult? Function(_ClearSelection value)? clearSelection,
  }) {
    return searchCountries?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadCountries value)? loadCountries,
    TResult Function(_LoadCountriesByCurrency value)? loadCountriesByCurrency,
    TResult Function(_SearchCountries value)? searchCountries,
    TResult Function(_SelectCountry value)? selectCountry,
    TResult Function(_RefreshCountries value)? refreshCountries,
    TResult Function(_ClearSelection value)? clearSelection,
    required TResult orElse(),
  }) {
    if (searchCountries != null) {
      return searchCountries(this);
    }
    return orElse();
  }
}

abstract class _SearchCountries implements CountryEvent {
  const factory _SearchCountries({required final String query}) =
      _$SearchCountriesImpl;

  String get query;

  /// Create a copy of CountryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchCountriesImplCopyWith<_$SearchCountriesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SelectCountryImplCopyWith<$Res> {
  factory _$$SelectCountryImplCopyWith(
    _$SelectCountryImpl value,
    $Res Function(_$SelectCountryImpl) then,
  ) = __$$SelectCountryImplCopyWithImpl<$Res>;
  @useResult
  $Res call({CountryWithMethods country});

  $CountryWithMethodsCopyWith<$Res> get country;
}

/// @nodoc
class __$$SelectCountryImplCopyWithImpl<$Res>
    extends _$CountryEventCopyWithImpl<$Res, _$SelectCountryImpl>
    implements _$$SelectCountryImplCopyWith<$Res> {
  __$$SelectCountryImplCopyWithImpl(
    _$SelectCountryImpl _value,
    $Res Function(_$SelectCountryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CountryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? country = null}) {
    return _then(
      _$SelectCountryImpl(
        country: null == country
            ? _value.country
            : country // ignore: cast_nullable_to_non_nullable
                  as CountryWithMethods,
      ),
    );
  }

  /// Create a copy of CountryEvent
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

class _$SelectCountryImpl implements _SelectCountry {
  const _$SelectCountryImpl({required this.country});

  @override
  final CountryWithMethods country;

  @override
  String toString() {
    return 'CountryEvent.selectCountry(country: $country)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectCountryImpl &&
            (identical(other.country, country) || other.country == country));
  }

  @override
  int get hashCode => Object.hash(runtimeType, country);

  /// Create a copy of CountryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectCountryImplCopyWith<_$SelectCountryImpl> get copyWith =>
      __$$SelectCountryImplCopyWithImpl<_$SelectCountryImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int limit, int offset) loadCountries,
    required TResult Function(String currencyId) loadCountriesByCurrency,
    required TResult Function(String query) searchCountries,
    required TResult Function(CountryWithMethods country) selectCountry,
    required TResult Function() refreshCountries,
    required TResult Function() clearSelection,
  }) {
    return selectCountry(country);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int limit, int offset)? loadCountries,
    TResult? Function(String currencyId)? loadCountriesByCurrency,
    TResult? Function(String query)? searchCountries,
    TResult? Function(CountryWithMethods country)? selectCountry,
    TResult? Function()? refreshCountries,
    TResult? Function()? clearSelection,
  }) {
    return selectCountry?.call(country);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int limit, int offset)? loadCountries,
    TResult Function(String currencyId)? loadCountriesByCurrency,
    TResult Function(String query)? searchCountries,
    TResult Function(CountryWithMethods country)? selectCountry,
    TResult Function()? refreshCountries,
    TResult Function()? clearSelection,
    required TResult orElse(),
  }) {
    if (selectCountry != null) {
      return selectCountry(country);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadCountries value) loadCountries,
    required TResult Function(_LoadCountriesByCurrency value)
    loadCountriesByCurrency,
    required TResult Function(_SearchCountries value) searchCountries,
    required TResult Function(_SelectCountry value) selectCountry,
    required TResult Function(_RefreshCountries value) refreshCountries,
    required TResult Function(_ClearSelection value) clearSelection,
  }) {
    return selectCountry(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadCountries value)? loadCountries,
    TResult? Function(_LoadCountriesByCurrency value)? loadCountriesByCurrency,
    TResult? Function(_SearchCountries value)? searchCountries,
    TResult? Function(_SelectCountry value)? selectCountry,
    TResult? Function(_RefreshCountries value)? refreshCountries,
    TResult? Function(_ClearSelection value)? clearSelection,
  }) {
    return selectCountry?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadCountries value)? loadCountries,
    TResult Function(_LoadCountriesByCurrency value)? loadCountriesByCurrency,
    TResult Function(_SearchCountries value)? searchCountries,
    TResult Function(_SelectCountry value)? selectCountry,
    TResult Function(_RefreshCountries value)? refreshCountries,
    TResult Function(_ClearSelection value)? clearSelection,
    required TResult orElse(),
  }) {
    if (selectCountry != null) {
      return selectCountry(this);
    }
    return orElse();
  }
}

abstract class _SelectCountry implements CountryEvent {
  const factory _SelectCountry({required final CountryWithMethods country}) =
      _$SelectCountryImpl;

  CountryWithMethods get country;

  /// Create a copy of CountryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelectCountryImplCopyWith<_$SelectCountryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RefreshCountriesImplCopyWith<$Res> {
  factory _$$RefreshCountriesImplCopyWith(
    _$RefreshCountriesImpl value,
    $Res Function(_$RefreshCountriesImpl) then,
  ) = __$$RefreshCountriesImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RefreshCountriesImplCopyWithImpl<$Res>
    extends _$CountryEventCopyWithImpl<$Res, _$RefreshCountriesImpl>
    implements _$$RefreshCountriesImplCopyWith<$Res> {
  __$$RefreshCountriesImplCopyWithImpl(
    _$RefreshCountriesImpl _value,
    $Res Function(_$RefreshCountriesImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CountryEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$RefreshCountriesImpl implements _RefreshCountries {
  const _$RefreshCountriesImpl();

  @override
  String toString() {
    return 'CountryEvent.refreshCountries()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$RefreshCountriesImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int limit, int offset) loadCountries,
    required TResult Function(String currencyId) loadCountriesByCurrency,
    required TResult Function(String query) searchCountries,
    required TResult Function(CountryWithMethods country) selectCountry,
    required TResult Function() refreshCountries,
    required TResult Function() clearSelection,
  }) {
    return refreshCountries();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int limit, int offset)? loadCountries,
    TResult? Function(String currencyId)? loadCountriesByCurrency,
    TResult? Function(String query)? searchCountries,
    TResult? Function(CountryWithMethods country)? selectCountry,
    TResult? Function()? refreshCountries,
    TResult? Function()? clearSelection,
  }) {
    return refreshCountries?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int limit, int offset)? loadCountries,
    TResult Function(String currencyId)? loadCountriesByCurrency,
    TResult Function(String query)? searchCountries,
    TResult Function(CountryWithMethods country)? selectCountry,
    TResult Function()? refreshCountries,
    TResult Function()? clearSelection,
    required TResult orElse(),
  }) {
    if (refreshCountries != null) {
      return refreshCountries();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadCountries value) loadCountries,
    required TResult Function(_LoadCountriesByCurrency value)
    loadCountriesByCurrency,
    required TResult Function(_SearchCountries value) searchCountries,
    required TResult Function(_SelectCountry value) selectCountry,
    required TResult Function(_RefreshCountries value) refreshCountries,
    required TResult Function(_ClearSelection value) clearSelection,
  }) {
    return refreshCountries(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadCountries value)? loadCountries,
    TResult? Function(_LoadCountriesByCurrency value)? loadCountriesByCurrency,
    TResult? Function(_SearchCountries value)? searchCountries,
    TResult? Function(_SelectCountry value)? selectCountry,
    TResult? Function(_RefreshCountries value)? refreshCountries,
    TResult? Function(_ClearSelection value)? clearSelection,
  }) {
    return refreshCountries?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadCountries value)? loadCountries,
    TResult Function(_LoadCountriesByCurrency value)? loadCountriesByCurrency,
    TResult Function(_SearchCountries value)? searchCountries,
    TResult Function(_SelectCountry value)? selectCountry,
    TResult Function(_RefreshCountries value)? refreshCountries,
    TResult Function(_ClearSelection value)? clearSelection,
    required TResult orElse(),
  }) {
    if (refreshCountries != null) {
      return refreshCountries(this);
    }
    return orElse();
  }
}

abstract class _RefreshCountries implements CountryEvent {
  const factory _RefreshCountries() = _$RefreshCountriesImpl;
}

/// @nodoc
abstract class _$$ClearSelectionImplCopyWith<$Res> {
  factory _$$ClearSelectionImplCopyWith(
    _$ClearSelectionImpl value,
    $Res Function(_$ClearSelectionImpl) then,
  ) = __$$ClearSelectionImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ClearSelectionImplCopyWithImpl<$Res>
    extends _$CountryEventCopyWithImpl<$Res, _$ClearSelectionImpl>
    implements _$$ClearSelectionImplCopyWith<$Res> {
  __$$ClearSelectionImplCopyWithImpl(
    _$ClearSelectionImpl _value,
    $Res Function(_$ClearSelectionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CountryEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ClearSelectionImpl implements _ClearSelection {
  const _$ClearSelectionImpl();

  @override
  String toString() {
    return 'CountryEvent.clearSelection()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ClearSelectionImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int limit, int offset) loadCountries,
    required TResult Function(String currencyId) loadCountriesByCurrency,
    required TResult Function(String query) searchCountries,
    required TResult Function(CountryWithMethods country) selectCountry,
    required TResult Function() refreshCountries,
    required TResult Function() clearSelection,
  }) {
    return clearSelection();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int limit, int offset)? loadCountries,
    TResult? Function(String currencyId)? loadCountriesByCurrency,
    TResult? Function(String query)? searchCountries,
    TResult? Function(CountryWithMethods country)? selectCountry,
    TResult? Function()? refreshCountries,
    TResult? Function()? clearSelection,
  }) {
    return clearSelection?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int limit, int offset)? loadCountries,
    TResult Function(String currencyId)? loadCountriesByCurrency,
    TResult Function(String query)? searchCountries,
    TResult Function(CountryWithMethods country)? selectCountry,
    TResult Function()? refreshCountries,
    TResult Function()? clearSelection,
    required TResult orElse(),
  }) {
    if (clearSelection != null) {
      return clearSelection();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadCountries value) loadCountries,
    required TResult Function(_LoadCountriesByCurrency value)
    loadCountriesByCurrency,
    required TResult Function(_SearchCountries value) searchCountries,
    required TResult Function(_SelectCountry value) selectCountry,
    required TResult Function(_RefreshCountries value) refreshCountries,
    required TResult Function(_ClearSelection value) clearSelection,
  }) {
    return clearSelection(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadCountries value)? loadCountries,
    TResult? Function(_LoadCountriesByCurrency value)? loadCountriesByCurrency,
    TResult? Function(_SearchCountries value)? searchCountries,
    TResult? Function(_SelectCountry value)? selectCountry,
    TResult? Function(_RefreshCountries value)? refreshCountries,
    TResult? Function(_ClearSelection value)? clearSelection,
  }) {
    return clearSelection?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadCountries value)? loadCountries,
    TResult Function(_LoadCountriesByCurrency value)? loadCountriesByCurrency,
    TResult Function(_SearchCountries value)? searchCountries,
    TResult Function(_SelectCountry value)? selectCountry,
    TResult Function(_RefreshCountries value)? refreshCountries,
    TResult Function(_ClearSelection value)? clearSelection,
    required TResult orElse(),
  }) {
    if (clearSelection != null) {
      return clearSelection(this);
    }
    return orElse();
  }
}

abstract class _ClearSelection implements CountryEvent {
  const factory _ClearSelection() = _$ClearSelectionImpl;
}

/// @nodoc
mixin _$CountryState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      List<CountryWithMethods> countries,
      List<CountryWithMethods> filteredCountries,
      CountryWithMethods? selectedCountry,
      String searchQuery,
    )
    loaded,
    required TResult Function(String message) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      List<CountryWithMethods> countries,
      List<CountryWithMethods> filteredCountries,
      CountryWithMethods? selectedCountry,
      String searchQuery,
    )?
    loaded,
    TResult? Function(String message)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      List<CountryWithMethods> countries,
      List<CountryWithMethods> filteredCountries,
      CountryWithMethods? selectedCountry,
      String searchQuery,
    )?
    loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CountryStateCopyWith<$Res> {
  factory $CountryStateCopyWith(
    CountryState value,
    $Res Function(CountryState) then,
  ) = _$CountryStateCopyWithImpl<$Res, CountryState>;
}

/// @nodoc
class _$CountryStateCopyWithImpl<$Res, $Val extends CountryState>
    implements $CountryStateCopyWith<$Res> {
  _$CountryStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CountryState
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
    extends _$CountryStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
    _$InitialImpl _value,
    $Res Function(_$InitialImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CountryState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'CountryState.initial()';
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
      List<CountryWithMethods> filteredCountries,
      CountryWithMethods? selectedCountry,
      String searchQuery,
    )
    loaded,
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
      List<CountryWithMethods> filteredCountries,
      CountryWithMethods? selectedCountry,
      String searchQuery,
    )?
    loaded,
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
      List<CountryWithMethods> filteredCountries,
      CountryWithMethods? selectedCountry,
      String searchQuery,
    )?
    loaded,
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
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements CountryState {
  const factory _Initial() = _$InitialImpl;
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
    extends _$CountryStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
    _$LoadingImpl _value,
    $Res Function(_$LoadingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CountryState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'CountryState.loading()';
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
      List<CountryWithMethods> filteredCountries,
      CountryWithMethods? selectedCountry,
      String searchQuery,
    )
    loaded,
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
      List<CountryWithMethods> filteredCountries,
      CountryWithMethods? selectedCountry,
      String searchQuery,
    )?
    loaded,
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
      List<CountryWithMethods> filteredCountries,
      CountryWithMethods? selectedCountry,
      String searchQuery,
    )?
    loaded,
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
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements CountryState {
  const factory _Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$LoadedImplCopyWith<$Res> {
  factory _$$LoadedImplCopyWith(
    _$LoadedImpl value,
    $Res Function(_$LoadedImpl) then,
  ) = __$$LoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    List<CountryWithMethods> countries,
    List<CountryWithMethods> filteredCountries,
    CountryWithMethods? selectedCountry,
    String searchQuery,
  });

  $CountryWithMethodsCopyWith<$Res>? get selectedCountry;
}

/// @nodoc
class __$$LoadedImplCopyWithImpl<$Res>
    extends _$CountryStateCopyWithImpl<$Res, _$LoadedImpl>
    implements _$$LoadedImplCopyWith<$Res> {
  __$$LoadedImplCopyWithImpl(
    _$LoadedImpl _value,
    $Res Function(_$LoadedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CountryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? countries = null,
    Object? filteredCountries = null,
    Object? selectedCountry = freezed,
    Object? searchQuery = null,
  }) {
    return _then(
      _$LoadedImpl(
        countries: null == countries
            ? _value._countries
            : countries // ignore: cast_nullable_to_non_nullable
                  as List<CountryWithMethods>,
        filteredCountries: null == filteredCountries
            ? _value._filteredCountries
            : filteredCountries // ignore: cast_nullable_to_non_nullable
                  as List<CountryWithMethods>,
        selectedCountry: freezed == selectedCountry
            ? _value.selectedCountry
            : selectedCountry // ignore: cast_nullable_to_non_nullable
                  as CountryWithMethods?,
        searchQuery: null == searchQuery
            ? _value.searchQuery
            : searchQuery // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }

  /// Create a copy of CountryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CountryWithMethodsCopyWith<$Res>? get selectedCountry {
    if (_value.selectedCountry == null) {
      return null;
    }

    return $CountryWithMethodsCopyWith<$Res>(_value.selectedCountry!, (value) {
      return _then(_value.copyWith(selectedCountry: value));
    });
  }
}

/// @nodoc

class _$LoadedImpl implements _Loaded {
  const _$LoadedImpl({
    required final List<CountryWithMethods> countries,
    required final List<CountryWithMethods> filteredCountries,
    this.selectedCountry,
    required this.searchQuery,
  }) : _countries = countries,
       _filteredCountries = filteredCountries;

  final List<CountryWithMethods> _countries;
  @override
  List<CountryWithMethods> get countries {
    if (_countries is EqualUnmodifiableListView) return _countries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_countries);
  }

  final List<CountryWithMethods> _filteredCountries;
  @override
  List<CountryWithMethods> get filteredCountries {
    if (_filteredCountries is EqualUnmodifiableListView)
      return _filteredCountries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filteredCountries);
  }

  @override
  final CountryWithMethods? selectedCountry;
  @override
  final String searchQuery;

  @override
  String toString() {
    return 'CountryState.loaded(countries: $countries, filteredCountries: $filteredCountries, selectedCountry: $selectedCountry, searchQuery: $searchQuery)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadedImpl &&
            const DeepCollectionEquality().equals(
              other._countries,
              _countries,
            ) &&
            const DeepCollectionEquality().equals(
              other._filteredCountries,
              _filteredCountries,
            ) &&
            (identical(other.selectedCountry, selectedCountry) ||
                other.selectedCountry == selectedCountry) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_countries),
    const DeepCollectionEquality().hash(_filteredCountries),
    selectedCountry,
    searchQuery,
  );

  /// Create a copy of CountryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadedImplCopyWith<_$LoadedImpl> get copyWith =>
      __$$LoadedImplCopyWithImpl<_$LoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      List<CountryWithMethods> countries,
      List<CountryWithMethods> filteredCountries,
      CountryWithMethods? selectedCountry,
      String searchQuery,
    )
    loaded,
    required TResult Function(String message) error,
  }) {
    return loaded(countries, filteredCountries, selectedCountry, searchQuery);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      List<CountryWithMethods> countries,
      List<CountryWithMethods> filteredCountries,
      CountryWithMethods? selectedCountry,
      String searchQuery,
    )?
    loaded,
    TResult? Function(String message)? error,
  }) {
    return loaded?.call(
      countries,
      filteredCountries,
      selectedCountry,
      searchQuery,
    );
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      List<CountryWithMethods> countries,
      List<CountryWithMethods> filteredCountries,
      CountryWithMethods? selectedCountry,
      String searchQuery,
    )?
    loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(countries, filteredCountries, selectedCountry, searchQuery);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class _Loaded implements CountryState {
  const factory _Loaded({
    required final List<CountryWithMethods> countries,
    required final List<CountryWithMethods> filteredCountries,
    final CountryWithMethods? selectedCountry,
    required final String searchQuery,
  }) = _$LoadedImpl;

  List<CountryWithMethods> get countries;
  List<CountryWithMethods> get filteredCountries;
  CountryWithMethods? get selectedCountry;
  String get searchQuery;

  /// Create a copy of CountryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoadedImplCopyWith<_$LoadedImpl> get copyWith =>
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
    extends _$CountryStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
    _$ErrorImpl _value,
    $Res Function(_$ErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CountryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null}) {
    return _then(
      _$ErrorImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$ErrorImpl implements _Error {
  const _$ErrorImpl({required this.message});

  @override
  final String message;

  @override
  String toString() {
    return 'CountryState.error(message: $message)';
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

  /// Create a copy of CountryState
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
      List<CountryWithMethods> filteredCountries,
      CountryWithMethods? selectedCountry,
      String searchQuery,
    )
    loaded,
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
      List<CountryWithMethods> filteredCountries,
      CountryWithMethods? selectedCountry,
      String searchQuery,
    )?
    loaded,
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
      List<CountryWithMethods> filteredCountries,
      CountryWithMethods? selectedCountry,
      String searchQuery,
    )?
    loaded,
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
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _Error implements CountryState {
  const factory _Error({required final String message}) = _$ErrorImpl;

  String get message;

  /// Create a copy of CountryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
