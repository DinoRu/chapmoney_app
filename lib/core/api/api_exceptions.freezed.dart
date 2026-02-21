// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'api_exceptions.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$ApiException {
  String get message => throw _privateConstructorUsedError;
  ApiErrorType get type => throw _privateConstructorUsedError;
  int? get statusCode => throw _privateConstructorUsedError;
  String? get detail => throw _privateConstructorUsedError;
  Map<String, dynamic>? get data => throw _privateConstructorUsedError;
  bool get isRetryable => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    $default, {
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )
    validation,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    unauthorized,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    forbidden,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    notFound,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    network,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    timeout,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    server,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    rateLimited,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    $default, {
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )?
    validation,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    unauthorized,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    forbidden,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    notFound,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    network,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    timeout,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    server,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    rateLimited,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    $default, {
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )?
    validation,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    unauthorized,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    forbidden,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    notFound,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    network,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    timeout,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    server,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    rateLimited,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ApiException value) $default, {
    required TResult Function(_ValidationApiException value) validation,
    required TResult Function(_UnauthorizedApiException value) unauthorized,
    required TResult Function(_ForbiddenApiException value) forbidden,
    required TResult Function(_NotFoundApiException value) notFound,
    required TResult Function(_NetworkApiException value) network,
    required TResult Function(_TimeoutApiException value) timeout,
    required TResult Function(_ServerApiException value) server,
    required TResult Function(_RateLimitedApiException value) rateLimited,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ApiException value)? $default, {
    TResult? Function(_ValidationApiException value)? validation,
    TResult? Function(_UnauthorizedApiException value)? unauthorized,
    TResult? Function(_ForbiddenApiException value)? forbidden,
    TResult? Function(_NotFoundApiException value)? notFound,
    TResult? Function(_NetworkApiException value)? network,
    TResult? Function(_TimeoutApiException value)? timeout,
    TResult? Function(_ServerApiException value)? server,
    TResult? Function(_RateLimitedApiException value)? rateLimited,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ApiException value)? $default, {
    TResult Function(_ValidationApiException value)? validation,
    TResult Function(_UnauthorizedApiException value)? unauthorized,
    TResult Function(_ForbiddenApiException value)? forbidden,
    TResult Function(_NotFoundApiException value)? notFound,
    TResult Function(_NetworkApiException value)? network,
    TResult Function(_TimeoutApiException value)? timeout,
    TResult Function(_ServerApiException value)? server,
    TResult Function(_RateLimitedApiException value)? rateLimited,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApiExceptionCopyWith<ApiException> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApiExceptionCopyWith<$Res> {
  factory $ApiExceptionCopyWith(
    ApiException value,
    $Res Function(ApiException) then,
  ) = _$ApiExceptionCopyWithImpl<$Res, ApiException>;
  @useResult
  $Res call({
    String message,
    ApiErrorType type,
    int statusCode,
    String? detail,
    Map<String, dynamic>? data,
    bool isRetryable,
  });
}

/// @nodoc
class _$ApiExceptionCopyWithImpl<$Res, $Val extends ApiException>
    implements $ApiExceptionCopyWith<$Res> {
  _$ApiExceptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? type = null,
    Object? statusCode = null,
    Object? detail = freezed,
    Object? data = freezed,
    Object? isRetryable = null,
  }) {
    return _then(
      _value.copyWith(
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as ApiErrorType,
            statusCode: null == statusCode
                ? _value.statusCode!
                : statusCode // ignore: cast_nullable_to_non_nullable
                      as int,
            detail: freezed == detail
                ? _value.detail
                : detail // ignore: cast_nullable_to_non_nullable
                      as String?,
            data: freezed == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
            isRetryable: null == isRetryable
                ? _value.isRetryable
                : isRetryable // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ApiExceptionImplCopyWith<$Res>
    implements $ApiExceptionCopyWith<$Res> {
  factory _$$ApiExceptionImplCopyWith(
    _$ApiExceptionImpl value,
    $Res Function(_$ApiExceptionImpl) then,
  ) = __$$ApiExceptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String message,
    ApiErrorType type,
    int? statusCode,
    String? detail,
    Map<String, dynamic>? data,
    bool isRetryable,
  });
}

/// @nodoc
class __$$ApiExceptionImplCopyWithImpl<$Res>
    extends _$ApiExceptionCopyWithImpl<$Res, _$ApiExceptionImpl>
    implements _$$ApiExceptionImplCopyWith<$Res> {
  __$$ApiExceptionImplCopyWithImpl(
    _$ApiExceptionImpl _value,
    $Res Function(_$ApiExceptionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? type = null,
    Object? statusCode = freezed,
    Object? detail = freezed,
    Object? data = freezed,
    Object? isRetryable = null,
  }) {
    return _then(
      _$ApiExceptionImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as ApiErrorType,
        statusCode: freezed == statusCode
            ? _value.statusCode
            : statusCode // ignore: cast_nullable_to_non_nullable
                  as int?,
        detail: freezed == detail
            ? _value.detail
            : detail // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: freezed == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        isRetryable: null == isRetryable
            ? _value.isRetryable
            : isRetryable // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$ApiExceptionImpl extends _ApiException {
  const _$ApiExceptionImpl({
    required this.message,
    required this.type,
    this.statusCode,
    this.detail,
    final Map<String, dynamic>? data,
    this.isRetryable = false,
  }) : _data = data,
       super._();

  @override
  final String message;
  @override
  final ApiErrorType type;
  @override
  final int? statusCode;
  @override
  final String? detail;
  final Map<String, dynamic>? _data;
  @override
  Map<String, dynamic>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  @JsonKey()
  final bool isRetryable;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApiExceptionImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.detail, detail) || other.detail == detail) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.isRetryable, isRetryable) ||
                other.isRetryable == isRetryable));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    message,
    type,
    statusCode,
    detail,
    const DeepCollectionEquality().hash(_data),
    isRetryable,
  );

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApiExceptionImplCopyWith<_$ApiExceptionImpl> get copyWith =>
      __$$ApiExceptionImplCopyWithImpl<_$ApiExceptionImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    $default, {
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )
    validation,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    unauthorized,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    forbidden,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    notFound,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    network,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    timeout,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    server,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    rateLimited,
  }) {
    return $default(message, type, statusCode, detail, data, isRetryable);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    $default, {
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )?
    validation,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    unauthorized,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    forbidden,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    notFound,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    network,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    timeout,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    server,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    rateLimited,
  }) {
    return $default?.call(message, type, statusCode, detail, data, isRetryable);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    $default, {
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )?
    validation,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    unauthorized,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    forbidden,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    notFound,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    network,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    timeout,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    server,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    rateLimited,
    required TResult orElse(),
  }) {
    if ($default != null) {
      return $default(message, type, statusCode, detail, data, isRetryable);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ApiException value) $default, {
    required TResult Function(_ValidationApiException value) validation,
    required TResult Function(_UnauthorizedApiException value) unauthorized,
    required TResult Function(_ForbiddenApiException value) forbidden,
    required TResult Function(_NotFoundApiException value) notFound,
    required TResult Function(_NetworkApiException value) network,
    required TResult Function(_TimeoutApiException value) timeout,
    required TResult Function(_ServerApiException value) server,
    required TResult Function(_RateLimitedApiException value) rateLimited,
  }) {
    return $default(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ApiException value)? $default, {
    TResult? Function(_ValidationApiException value)? validation,
    TResult? Function(_UnauthorizedApiException value)? unauthorized,
    TResult? Function(_ForbiddenApiException value)? forbidden,
    TResult? Function(_NotFoundApiException value)? notFound,
    TResult? Function(_NetworkApiException value)? network,
    TResult? Function(_TimeoutApiException value)? timeout,
    TResult? Function(_ServerApiException value)? server,
    TResult? Function(_RateLimitedApiException value)? rateLimited,
  }) {
    return $default?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ApiException value)? $default, {
    TResult Function(_ValidationApiException value)? validation,
    TResult Function(_UnauthorizedApiException value)? unauthorized,
    TResult Function(_ForbiddenApiException value)? forbidden,
    TResult Function(_NotFoundApiException value)? notFound,
    TResult Function(_NetworkApiException value)? network,
    TResult Function(_TimeoutApiException value)? timeout,
    TResult Function(_ServerApiException value)? server,
    TResult Function(_RateLimitedApiException value)? rateLimited,
    required TResult orElse(),
  }) {
    if ($default != null) {
      return $default(this);
    }
    return orElse();
  }
}

abstract class _ApiException extends ApiException {
  const factory _ApiException({
    required final String message,
    required final ApiErrorType type,
    final int? statusCode,
    final String? detail,
    final Map<String, dynamic>? data,
    final bool isRetryable,
  }) = _$ApiExceptionImpl;
  const _ApiException._() : super._();

  @override
  String get message;
  @override
  ApiErrorType get type;
  @override
  int? get statusCode;
  @override
  String? get detail;
  @override
  Map<String, dynamic>? get data;
  @override
  bool get isRetryable;

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApiExceptionImplCopyWith<_$ApiExceptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ValidationApiExceptionImplCopyWith<$Res>
    implements $ApiExceptionCopyWith<$Res> {
  factory _$$ValidationApiExceptionImplCopyWith(
    _$ValidationApiExceptionImpl value,
    $Res Function(_$ValidationApiExceptionImpl) then,
  ) = __$$ValidationApiExceptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String message,
    ApiErrorType type,
    int? statusCode,
    String? detail,
    Map<String, dynamic>? data,
    bool isRetryable,
    Map<String, List<String>>? fieldErrors,
  });
}

/// @nodoc
class __$$ValidationApiExceptionImplCopyWithImpl<$Res>
    extends _$ApiExceptionCopyWithImpl<$Res, _$ValidationApiExceptionImpl>
    implements _$$ValidationApiExceptionImplCopyWith<$Res> {
  __$$ValidationApiExceptionImplCopyWithImpl(
    _$ValidationApiExceptionImpl _value,
    $Res Function(_$ValidationApiExceptionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? type = null,
    Object? statusCode = freezed,
    Object? detail = freezed,
    Object? data = freezed,
    Object? isRetryable = null,
    Object? fieldErrors = freezed,
  }) {
    return _then(
      _$ValidationApiExceptionImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as ApiErrorType,
        statusCode: freezed == statusCode
            ? _value.statusCode
            : statusCode // ignore: cast_nullable_to_non_nullable
                  as int?,
        detail: freezed == detail
            ? _value.detail
            : detail // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: freezed == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        isRetryable: null == isRetryable
            ? _value.isRetryable
            : isRetryable // ignore: cast_nullable_to_non_nullable
                  as bool,
        fieldErrors: freezed == fieldErrors
            ? _value._fieldErrors
            : fieldErrors // ignore: cast_nullable_to_non_nullable
                  as Map<String, List<String>>?,
      ),
    );
  }
}

/// @nodoc

class _$ValidationApiExceptionImpl extends _ValidationApiException {
  const _$ValidationApiExceptionImpl({
    required this.message,
    this.type = ApiErrorType.validation,
    this.statusCode,
    this.detail,
    final Map<String, dynamic>? data,
    this.isRetryable = false,
    final Map<String, List<String>>? fieldErrors,
  }) : _data = data,
       _fieldErrors = fieldErrors,
       super._();

  @override
  final String message;
  @override
  @JsonKey()
  final ApiErrorType type;
  @override
  final int? statusCode;
  @override
  final String? detail;
  final Map<String, dynamic>? _data;
  @override
  Map<String, dynamic>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  @JsonKey()
  final bool isRetryable;
  final Map<String, List<String>>? _fieldErrors;
  @override
  Map<String, List<String>>? get fieldErrors {
    final value = _fieldErrors;
    if (value == null) return null;
    if (_fieldErrors is EqualUnmodifiableMapView) return _fieldErrors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ValidationApiExceptionImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.detail, detail) || other.detail == detail) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.isRetryable, isRetryable) ||
                other.isRetryable == isRetryable) &&
            const DeepCollectionEquality().equals(
              other._fieldErrors,
              _fieldErrors,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    message,
    type,
    statusCode,
    detail,
    const DeepCollectionEquality().hash(_data),
    isRetryable,
    const DeepCollectionEquality().hash(_fieldErrors),
  );

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ValidationApiExceptionImplCopyWith<_$ValidationApiExceptionImpl>
  get copyWith =>
      __$$ValidationApiExceptionImplCopyWithImpl<_$ValidationApiExceptionImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    $default, {
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )
    validation,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    unauthorized,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    forbidden,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    notFound,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    network,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    timeout,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    server,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    rateLimited,
  }) {
    return validation(
      message,
      type,
      statusCode,
      detail,
      data,
      isRetryable,
      fieldErrors,
    );
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    $default, {
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )?
    validation,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    unauthorized,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    forbidden,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    notFound,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    network,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    timeout,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    server,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    rateLimited,
  }) {
    return validation?.call(
      message,
      type,
      statusCode,
      detail,
      data,
      isRetryable,
      fieldErrors,
    );
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    $default, {
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )?
    validation,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    unauthorized,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    forbidden,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    notFound,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    network,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    timeout,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    server,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    rateLimited,
    required TResult orElse(),
  }) {
    if (validation != null) {
      return validation(
        message,
        type,
        statusCode,
        detail,
        data,
        isRetryable,
        fieldErrors,
      );
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ApiException value) $default, {
    required TResult Function(_ValidationApiException value) validation,
    required TResult Function(_UnauthorizedApiException value) unauthorized,
    required TResult Function(_ForbiddenApiException value) forbidden,
    required TResult Function(_NotFoundApiException value) notFound,
    required TResult Function(_NetworkApiException value) network,
    required TResult Function(_TimeoutApiException value) timeout,
    required TResult Function(_ServerApiException value) server,
    required TResult Function(_RateLimitedApiException value) rateLimited,
  }) {
    return validation(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ApiException value)? $default, {
    TResult? Function(_ValidationApiException value)? validation,
    TResult? Function(_UnauthorizedApiException value)? unauthorized,
    TResult? Function(_ForbiddenApiException value)? forbidden,
    TResult? Function(_NotFoundApiException value)? notFound,
    TResult? Function(_NetworkApiException value)? network,
    TResult? Function(_TimeoutApiException value)? timeout,
    TResult? Function(_ServerApiException value)? server,
    TResult? Function(_RateLimitedApiException value)? rateLimited,
  }) {
    return validation?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ApiException value)? $default, {
    TResult Function(_ValidationApiException value)? validation,
    TResult Function(_UnauthorizedApiException value)? unauthorized,
    TResult Function(_ForbiddenApiException value)? forbidden,
    TResult Function(_NotFoundApiException value)? notFound,
    TResult Function(_NetworkApiException value)? network,
    TResult Function(_TimeoutApiException value)? timeout,
    TResult Function(_ServerApiException value)? server,
    TResult Function(_RateLimitedApiException value)? rateLimited,
    required TResult orElse(),
  }) {
    if (validation != null) {
      return validation(this);
    }
    return orElse();
  }
}

abstract class _ValidationApiException extends ApiException {
  const factory _ValidationApiException({
    required final String message,
    final ApiErrorType type,
    final int? statusCode,
    final String? detail,
    final Map<String, dynamic>? data,
    final bool isRetryable,
    final Map<String, List<String>>? fieldErrors,
  }) = _$ValidationApiExceptionImpl;
  const _ValidationApiException._() : super._();

  @override
  String get message;
  @override
  ApiErrorType get type;
  @override
  int? get statusCode;
  @override
  String? get detail;
  @override
  Map<String, dynamic>? get data;
  @override
  bool get isRetryable;
  Map<String, List<String>>? get fieldErrors;

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ValidationApiExceptionImplCopyWith<_$ValidationApiExceptionImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnauthorizedApiExceptionImplCopyWith<$Res>
    implements $ApiExceptionCopyWith<$Res> {
  factory _$$UnauthorizedApiExceptionImplCopyWith(
    _$UnauthorizedApiExceptionImpl value,
    $Res Function(_$UnauthorizedApiExceptionImpl) then,
  ) = __$$UnauthorizedApiExceptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String message,
    ApiErrorType type,
    int statusCode,
    String? detail,
    Map<String, dynamic>? data,
    bool isRetryable,
  });
}

/// @nodoc
class __$$UnauthorizedApiExceptionImplCopyWithImpl<$Res>
    extends _$ApiExceptionCopyWithImpl<$Res, _$UnauthorizedApiExceptionImpl>
    implements _$$UnauthorizedApiExceptionImplCopyWith<$Res> {
  __$$UnauthorizedApiExceptionImplCopyWithImpl(
    _$UnauthorizedApiExceptionImpl _value,
    $Res Function(_$UnauthorizedApiExceptionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? type = null,
    Object? statusCode = null,
    Object? detail = freezed,
    Object? data = freezed,
    Object? isRetryable = null,
  }) {
    return _then(
      _$UnauthorizedApiExceptionImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as ApiErrorType,
        statusCode: null == statusCode
            ? _value.statusCode
            : statusCode // ignore: cast_nullable_to_non_nullable
                  as int,
        detail: freezed == detail
            ? _value.detail
            : detail // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: freezed == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        isRetryable: null == isRetryable
            ? _value.isRetryable
            : isRetryable // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$UnauthorizedApiExceptionImpl extends _UnauthorizedApiException {
  const _$UnauthorizedApiExceptionImpl({
    this.message = 'Session expirée. Veuillez vous reconnecter.',
    this.type = ApiErrorType.unauthorized,
    this.statusCode = 401,
    this.detail,
    final Map<String, dynamic>? data,
    this.isRetryable = false,
  }) : _data = data,
       super._();

  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final ApiErrorType type;
  @override
  @JsonKey()
  final int statusCode;
  @override
  final String? detail;
  final Map<String, dynamic>? _data;
  @override
  Map<String, dynamic>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  @JsonKey()
  final bool isRetryable;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnauthorizedApiExceptionImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.detail, detail) || other.detail == detail) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.isRetryable, isRetryable) ||
                other.isRetryable == isRetryable));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    message,
    type,
    statusCode,
    detail,
    const DeepCollectionEquality().hash(_data),
    isRetryable,
  );

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UnauthorizedApiExceptionImplCopyWith<_$UnauthorizedApiExceptionImpl>
  get copyWith =>
      __$$UnauthorizedApiExceptionImplCopyWithImpl<
        _$UnauthorizedApiExceptionImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    $default, {
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )
    validation,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    unauthorized,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    forbidden,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    notFound,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    network,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    timeout,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    server,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    rateLimited,
  }) {
    return unauthorized(message, type, statusCode, detail, data, isRetryable);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    $default, {
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )?
    validation,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    unauthorized,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    forbidden,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    notFound,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    network,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    timeout,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    server,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    rateLimited,
  }) {
    return unauthorized?.call(
      message,
      type,
      statusCode,
      detail,
      data,
      isRetryable,
    );
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    $default, {
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )?
    validation,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    unauthorized,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    forbidden,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    notFound,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    network,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    timeout,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    server,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    rateLimited,
    required TResult orElse(),
  }) {
    if (unauthorized != null) {
      return unauthorized(message, type, statusCode, detail, data, isRetryable);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ApiException value) $default, {
    required TResult Function(_ValidationApiException value) validation,
    required TResult Function(_UnauthorizedApiException value) unauthorized,
    required TResult Function(_ForbiddenApiException value) forbidden,
    required TResult Function(_NotFoundApiException value) notFound,
    required TResult Function(_NetworkApiException value) network,
    required TResult Function(_TimeoutApiException value) timeout,
    required TResult Function(_ServerApiException value) server,
    required TResult Function(_RateLimitedApiException value) rateLimited,
  }) {
    return unauthorized(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ApiException value)? $default, {
    TResult? Function(_ValidationApiException value)? validation,
    TResult? Function(_UnauthorizedApiException value)? unauthorized,
    TResult? Function(_ForbiddenApiException value)? forbidden,
    TResult? Function(_NotFoundApiException value)? notFound,
    TResult? Function(_NetworkApiException value)? network,
    TResult? Function(_TimeoutApiException value)? timeout,
    TResult? Function(_ServerApiException value)? server,
    TResult? Function(_RateLimitedApiException value)? rateLimited,
  }) {
    return unauthorized?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ApiException value)? $default, {
    TResult Function(_ValidationApiException value)? validation,
    TResult Function(_UnauthorizedApiException value)? unauthorized,
    TResult Function(_ForbiddenApiException value)? forbidden,
    TResult Function(_NotFoundApiException value)? notFound,
    TResult Function(_NetworkApiException value)? network,
    TResult Function(_TimeoutApiException value)? timeout,
    TResult Function(_ServerApiException value)? server,
    TResult Function(_RateLimitedApiException value)? rateLimited,
    required TResult orElse(),
  }) {
    if (unauthorized != null) {
      return unauthorized(this);
    }
    return orElse();
  }
}

abstract class _UnauthorizedApiException extends ApiException {
  const factory _UnauthorizedApiException({
    final String message,
    final ApiErrorType type,
    final int statusCode,
    final String? detail,
    final Map<String, dynamic>? data,
    final bool isRetryable,
  }) = _$UnauthorizedApiExceptionImpl;
  const _UnauthorizedApiException._() : super._();

  @override
  String get message;
  @override
  ApiErrorType get type;
  @override
  int get statusCode;
  @override
  String? get detail;
  @override
  Map<String, dynamic>? get data;
  @override
  bool get isRetryable;

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnauthorizedApiExceptionImplCopyWith<_$UnauthorizedApiExceptionImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ForbiddenApiExceptionImplCopyWith<$Res>
    implements $ApiExceptionCopyWith<$Res> {
  factory _$$ForbiddenApiExceptionImplCopyWith(
    _$ForbiddenApiExceptionImpl value,
    $Res Function(_$ForbiddenApiExceptionImpl) then,
  ) = __$$ForbiddenApiExceptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String message,
    ApiErrorType type,
    int statusCode,
    String? detail,
    Map<String, dynamic>? data,
    bool isRetryable,
  });
}

/// @nodoc
class __$$ForbiddenApiExceptionImplCopyWithImpl<$Res>
    extends _$ApiExceptionCopyWithImpl<$Res, _$ForbiddenApiExceptionImpl>
    implements _$$ForbiddenApiExceptionImplCopyWith<$Res> {
  __$$ForbiddenApiExceptionImplCopyWithImpl(
    _$ForbiddenApiExceptionImpl _value,
    $Res Function(_$ForbiddenApiExceptionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? type = null,
    Object? statusCode = null,
    Object? detail = freezed,
    Object? data = freezed,
    Object? isRetryable = null,
  }) {
    return _then(
      _$ForbiddenApiExceptionImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as ApiErrorType,
        statusCode: null == statusCode
            ? _value.statusCode
            : statusCode // ignore: cast_nullable_to_non_nullable
                  as int,
        detail: freezed == detail
            ? _value.detail
            : detail // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: freezed == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        isRetryable: null == isRetryable
            ? _value.isRetryable
            : isRetryable // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$ForbiddenApiExceptionImpl extends _ForbiddenApiException {
  const _$ForbiddenApiExceptionImpl({
    this.message = 'Accès refusé.',
    this.type = ApiErrorType.forbidden,
    this.statusCode = 403,
    this.detail,
    final Map<String, dynamic>? data,
    this.isRetryable = false,
  }) : _data = data,
       super._();

  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final ApiErrorType type;
  @override
  @JsonKey()
  final int statusCode;
  @override
  final String? detail;
  final Map<String, dynamic>? _data;
  @override
  Map<String, dynamic>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  @JsonKey()
  final bool isRetryable;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ForbiddenApiExceptionImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.detail, detail) || other.detail == detail) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.isRetryable, isRetryable) ||
                other.isRetryable == isRetryable));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    message,
    type,
    statusCode,
    detail,
    const DeepCollectionEquality().hash(_data),
    isRetryable,
  );

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ForbiddenApiExceptionImplCopyWith<_$ForbiddenApiExceptionImpl>
  get copyWith =>
      __$$ForbiddenApiExceptionImplCopyWithImpl<_$ForbiddenApiExceptionImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    $default, {
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )
    validation,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    unauthorized,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    forbidden,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    notFound,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    network,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    timeout,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    server,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    rateLimited,
  }) {
    return forbidden(message, type, statusCode, detail, data, isRetryable);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    $default, {
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )?
    validation,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    unauthorized,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    forbidden,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    notFound,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    network,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    timeout,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    server,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    rateLimited,
  }) {
    return forbidden?.call(
      message,
      type,
      statusCode,
      detail,
      data,
      isRetryable,
    );
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    $default, {
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )?
    validation,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    unauthorized,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    forbidden,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    notFound,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    network,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    timeout,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    server,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    rateLimited,
    required TResult orElse(),
  }) {
    if (forbidden != null) {
      return forbidden(message, type, statusCode, detail, data, isRetryable);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ApiException value) $default, {
    required TResult Function(_ValidationApiException value) validation,
    required TResult Function(_UnauthorizedApiException value) unauthorized,
    required TResult Function(_ForbiddenApiException value) forbidden,
    required TResult Function(_NotFoundApiException value) notFound,
    required TResult Function(_NetworkApiException value) network,
    required TResult Function(_TimeoutApiException value) timeout,
    required TResult Function(_ServerApiException value) server,
    required TResult Function(_RateLimitedApiException value) rateLimited,
  }) {
    return forbidden(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ApiException value)? $default, {
    TResult? Function(_ValidationApiException value)? validation,
    TResult? Function(_UnauthorizedApiException value)? unauthorized,
    TResult? Function(_ForbiddenApiException value)? forbidden,
    TResult? Function(_NotFoundApiException value)? notFound,
    TResult? Function(_NetworkApiException value)? network,
    TResult? Function(_TimeoutApiException value)? timeout,
    TResult? Function(_ServerApiException value)? server,
    TResult? Function(_RateLimitedApiException value)? rateLimited,
  }) {
    return forbidden?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ApiException value)? $default, {
    TResult Function(_ValidationApiException value)? validation,
    TResult Function(_UnauthorizedApiException value)? unauthorized,
    TResult Function(_ForbiddenApiException value)? forbidden,
    TResult Function(_NotFoundApiException value)? notFound,
    TResult Function(_NetworkApiException value)? network,
    TResult Function(_TimeoutApiException value)? timeout,
    TResult Function(_ServerApiException value)? server,
    TResult Function(_RateLimitedApiException value)? rateLimited,
    required TResult orElse(),
  }) {
    if (forbidden != null) {
      return forbidden(this);
    }
    return orElse();
  }
}

abstract class _ForbiddenApiException extends ApiException {
  const factory _ForbiddenApiException({
    final String message,
    final ApiErrorType type,
    final int statusCode,
    final String? detail,
    final Map<String, dynamic>? data,
    final bool isRetryable,
  }) = _$ForbiddenApiExceptionImpl;
  const _ForbiddenApiException._() : super._();

  @override
  String get message;
  @override
  ApiErrorType get type;
  @override
  int get statusCode;
  @override
  String? get detail;
  @override
  Map<String, dynamic>? get data;
  @override
  bool get isRetryable;

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ForbiddenApiExceptionImplCopyWith<_$ForbiddenApiExceptionImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$NotFoundApiExceptionImplCopyWith<$Res>
    implements $ApiExceptionCopyWith<$Res> {
  factory _$$NotFoundApiExceptionImplCopyWith(
    _$NotFoundApiExceptionImpl value,
    $Res Function(_$NotFoundApiExceptionImpl) then,
  ) = __$$NotFoundApiExceptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String message,
    ApiErrorType type,
    int statusCode,
    String? detail,
    Map<String, dynamic>? data,
    bool isRetryable,
  });
}

/// @nodoc
class __$$NotFoundApiExceptionImplCopyWithImpl<$Res>
    extends _$ApiExceptionCopyWithImpl<$Res, _$NotFoundApiExceptionImpl>
    implements _$$NotFoundApiExceptionImplCopyWith<$Res> {
  __$$NotFoundApiExceptionImplCopyWithImpl(
    _$NotFoundApiExceptionImpl _value,
    $Res Function(_$NotFoundApiExceptionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? type = null,
    Object? statusCode = null,
    Object? detail = freezed,
    Object? data = freezed,
    Object? isRetryable = null,
  }) {
    return _then(
      _$NotFoundApiExceptionImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as ApiErrorType,
        statusCode: null == statusCode
            ? _value.statusCode
            : statusCode // ignore: cast_nullable_to_non_nullable
                  as int,
        detail: freezed == detail
            ? _value.detail
            : detail // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: freezed == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        isRetryable: null == isRetryable
            ? _value.isRetryable
            : isRetryable // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$NotFoundApiExceptionImpl extends _NotFoundApiException {
  const _$NotFoundApiExceptionImpl({
    this.message = 'Ressource non trouvée.',
    this.type = ApiErrorType.notFound,
    this.statusCode = 404,
    this.detail,
    final Map<String, dynamic>? data,
    this.isRetryable = false,
  }) : _data = data,
       super._();

  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final ApiErrorType type;
  @override
  @JsonKey()
  final int statusCode;
  @override
  final String? detail;
  final Map<String, dynamic>? _data;
  @override
  Map<String, dynamic>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  @JsonKey()
  final bool isRetryable;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotFoundApiExceptionImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.detail, detail) || other.detail == detail) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.isRetryable, isRetryable) ||
                other.isRetryable == isRetryable));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    message,
    type,
    statusCode,
    detail,
    const DeepCollectionEquality().hash(_data),
    isRetryable,
  );

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NotFoundApiExceptionImplCopyWith<_$NotFoundApiExceptionImpl>
  get copyWith =>
      __$$NotFoundApiExceptionImplCopyWithImpl<_$NotFoundApiExceptionImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    $default, {
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )
    validation,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    unauthorized,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    forbidden,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    notFound,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    network,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    timeout,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    server,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    rateLimited,
  }) {
    return notFound(message, type, statusCode, detail, data, isRetryable);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    $default, {
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )?
    validation,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    unauthorized,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    forbidden,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    notFound,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    network,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    timeout,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    server,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    rateLimited,
  }) {
    return notFound?.call(message, type, statusCode, detail, data, isRetryable);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    $default, {
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )?
    validation,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    unauthorized,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    forbidden,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    notFound,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    network,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    timeout,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    server,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    rateLimited,
    required TResult orElse(),
  }) {
    if (notFound != null) {
      return notFound(message, type, statusCode, detail, data, isRetryable);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ApiException value) $default, {
    required TResult Function(_ValidationApiException value) validation,
    required TResult Function(_UnauthorizedApiException value) unauthorized,
    required TResult Function(_ForbiddenApiException value) forbidden,
    required TResult Function(_NotFoundApiException value) notFound,
    required TResult Function(_NetworkApiException value) network,
    required TResult Function(_TimeoutApiException value) timeout,
    required TResult Function(_ServerApiException value) server,
    required TResult Function(_RateLimitedApiException value) rateLimited,
  }) {
    return notFound(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ApiException value)? $default, {
    TResult? Function(_ValidationApiException value)? validation,
    TResult? Function(_UnauthorizedApiException value)? unauthorized,
    TResult? Function(_ForbiddenApiException value)? forbidden,
    TResult? Function(_NotFoundApiException value)? notFound,
    TResult? Function(_NetworkApiException value)? network,
    TResult? Function(_TimeoutApiException value)? timeout,
    TResult? Function(_ServerApiException value)? server,
    TResult? Function(_RateLimitedApiException value)? rateLimited,
  }) {
    return notFound?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ApiException value)? $default, {
    TResult Function(_ValidationApiException value)? validation,
    TResult Function(_UnauthorizedApiException value)? unauthorized,
    TResult Function(_ForbiddenApiException value)? forbidden,
    TResult Function(_NotFoundApiException value)? notFound,
    TResult Function(_NetworkApiException value)? network,
    TResult Function(_TimeoutApiException value)? timeout,
    TResult Function(_ServerApiException value)? server,
    TResult Function(_RateLimitedApiException value)? rateLimited,
    required TResult orElse(),
  }) {
    if (notFound != null) {
      return notFound(this);
    }
    return orElse();
  }
}

abstract class _NotFoundApiException extends ApiException {
  const factory _NotFoundApiException({
    final String message,
    final ApiErrorType type,
    final int statusCode,
    final String? detail,
    final Map<String, dynamic>? data,
    final bool isRetryable,
  }) = _$NotFoundApiExceptionImpl;
  const _NotFoundApiException._() : super._();

  @override
  String get message;
  @override
  ApiErrorType get type;
  @override
  int get statusCode;
  @override
  String? get detail;
  @override
  Map<String, dynamic>? get data;
  @override
  bool get isRetryable;

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NotFoundApiExceptionImplCopyWith<_$NotFoundApiExceptionImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$NetworkApiExceptionImplCopyWith<$Res>
    implements $ApiExceptionCopyWith<$Res> {
  factory _$$NetworkApiExceptionImplCopyWith(
    _$NetworkApiExceptionImpl value,
    $Res Function(_$NetworkApiExceptionImpl) then,
  ) = __$$NetworkApiExceptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String message,
    ApiErrorType type,
    int? statusCode,
    String? detail,
    Map<String, dynamic>? data,
    bool isRetryable,
  });
}

/// @nodoc
class __$$NetworkApiExceptionImplCopyWithImpl<$Res>
    extends _$ApiExceptionCopyWithImpl<$Res, _$NetworkApiExceptionImpl>
    implements _$$NetworkApiExceptionImplCopyWith<$Res> {
  __$$NetworkApiExceptionImplCopyWithImpl(
    _$NetworkApiExceptionImpl _value,
    $Res Function(_$NetworkApiExceptionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? type = null,
    Object? statusCode = freezed,
    Object? detail = freezed,
    Object? data = freezed,
    Object? isRetryable = null,
  }) {
    return _then(
      _$NetworkApiExceptionImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as ApiErrorType,
        statusCode: freezed == statusCode
            ? _value.statusCode
            : statusCode // ignore: cast_nullable_to_non_nullable
                  as int?,
        detail: freezed == detail
            ? _value.detail
            : detail // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: freezed == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        isRetryable: null == isRetryable
            ? _value.isRetryable
            : isRetryable // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$NetworkApiExceptionImpl extends _NetworkApiException {
  const _$NetworkApiExceptionImpl({
    this.message = 'Pas de connexion internet',
    this.type = ApiErrorType.network,
    this.statusCode,
    this.detail,
    final Map<String, dynamic>? data,
    this.isRetryable = true,
  }) : _data = data,
       super._();

  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final ApiErrorType type;
  @override
  final int? statusCode;
  @override
  final String? detail;
  final Map<String, dynamic>? _data;
  @override
  Map<String, dynamic>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  @JsonKey()
  final bool isRetryable;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NetworkApiExceptionImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.detail, detail) || other.detail == detail) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.isRetryable, isRetryable) ||
                other.isRetryable == isRetryable));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    message,
    type,
    statusCode,
    detail,
    const DeepCollectionEquality().hash(_data),
    isRetryable,
  );

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NetworkApiExceptionImplCopyWith<_$NetworkApiExceptionImpl> get copyWith =>
      __$$NetworkApiExceptionImplCopyWithImpl<_$NetworkApiExceptionImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    $default, {
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )
    validation,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    unauthorized,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    forbidden,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    notFound,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    network,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    timeout,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    server,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    rateLimited,
  }) {
    return network(message, type, statusCode, detail, data, isRetryable);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    $default, {
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )?
    validation,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    unauthorized,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    forbidden,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    notFound,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    network,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    timeout,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    server,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    rateLimited,
  }) {
    return network?.call(message, type, statusCode, detail, data, isRetryable);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    $default, {
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )?
    validation,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    unauthorized,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    forbidden,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    notFound,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    network,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    timeout,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    server,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    rateLimited,
    required TResult orElse(),
  }) {
    if (network != null) {
      return network(message, type, statusCode, detail, data, isRetryable);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ApiException value) $default, {
    required TResult Function(_ValidationApiException value) validation,
    required TResult Function(_UnauthorizedApiException value) unauthorized,
    required TResult Function(_ForbiddenApiException value) forbidden,
    required TResult Function(_NotFoundApiException value) notFound,
    required TResult Function(_NetworkApiException value) network,
    required TResult Function(_TimeoutApiException value) timeout,
    required TResult Function(_ServerApiException value) server,
    required TResult Function(_RateLimitedApiException value) rateLimited,
  }) {
    return network(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ApiException value)? $default, {
    TResult? Function(_ValidationApiException value)? validation,
    TResult? Function(_UnauthorizedApiException value)? unauthorized,
    TResult? Function(_ForbiddenApiException value)? forbidden,
    TResult? Function(_NotFoundApiException value)? notFound,
    TResult? Function(_NetworkApiException value)? network,
    TResult? Function(_TimeoutApiException value)? timeout,
    TResult? Function(_ServerApiException value)? server,
    TResult? Function(_RateLimitedApiException value)? rateLimited,
  }) {
    return network?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ApiException value)? $default, {
    TResult Function(_ValidationApiException value)? validation,
    TResult Function(_UnauthorizedApiException value)? unauthorized,
    TResult Function(_ForbiddenApiException value)? forbidden,
    TResult Function(_NotFoundApiException value)? notFound,
    TResult Function(_NetworkApiException value)? network,
    TResult Function(_TimeoutApiException value)? timeout,
    TResult Function(_ServerApiException value)? server,
    TResult Function(_RateLimitedApiException value)? rateLimited,
    required TResult orElse(),
  }) {
    if (network != null) {
      return network(this);
    }
    return orElse();
  }
}

abstract class _NetworkApiException extends ApiException {
  const factory _NetworkApiException({
    final String message,
    final ApiErrorType type,
    final int? statusCode,
    final String? detail,
    final Map<String, dynamic>? data,
    final bool isRetryable,
  }) = _$NetworkApiExceptionImpl;
  const _NetworkApiException._() : super._();

  @override
  String get message;
  @override
  ApiErrorType get type;
  @override
  int? get statusCode;
  @override
  String? get detail;
  @override
  Map<String, dynamic>? get data;
  @override
  bool get isRetryable;

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NetworkApiExceptionImplCopyWith<_$NetworkApiExceptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TimeoutApiExceptionImplCopyWith<$Res>
    implements $ApiExceptionCopyWith<$Res> {
  factory _$$TimeoutApiExceptionImplCopyWith(
    _$TimeoutApiExceptionImpl value,
    $Res Function(_$TimeoutApiExceptionImpl) then,
  ) = __$$TimeoutApiExceptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String message,
    ApiErrorType type,
    int? statusCode,
    String? detail,
    Map<String, dynamic>? data,
    bool isRetryable,
  });
}

/// @nodoc
class __$$TimeoutApiExceptionImplCopyWithImpl<$Res>
    extends _$ApiExceptionCopyWithImpl<$Res, _$TimeoutApiExceptionImpl>
    implements _$$TimeoutApiExceptionImplCopyWith<$Res> {
  __$$TimeoutApiExceptionImplCopyWithImpl(
    _$TimeoutApiExceptionImpl _value,
    $Res Function(_$TimeoutApiExceptionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? type = null,
    Object? statusCode = freezed,
    Object? detail = freezed,
    Object? data = freezed,
    Object? isRetryable = null,
  }) {
    return _then(
      _$TimeoutApiExceptionImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as ApiErrorType,
        statusCode: freezed == statusCode
            ? _value.statusCode
            : statusCode // ignore: cast_nullable_to_non_nullable
                  as int?,
        detail: freezed == detail
            ? _value.detail
            : detail // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: freezed == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        isRetryable: null == isRetryable
            ? _value.isRetryable
            : isRetryable // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$TimeoutApiExceptionImpl extends _TimeoutApiException {
  const _$TimeoutApiExceptionImpl({
    this.message = 'Connexion expirée',
    this.type = ApiErrorType.timeout,
    this.statusCode,
    this.detail,
    final Map<String, dynamic>? data,
    this.isRetryable = true,
  }) : _data = data,
       super._();

  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final ApiErrorType type;
  @override
  final int? statusCode;
  @override
  final String? detail;
  final Map<String, dynamic>? _data;
  @override
  Map<String, dynamic>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  @JsonKey()
  final bool isRetryable;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TimeoutApiExceptionImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.detail, detail) || other.detail == detail) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.isRetryable, isRetryable) ||
                other.isRetryable == isRetryable));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    message,
    type,
    statusCode,
    detail,
    const DeepCollectionEquality().hash(_data),
    isRetryable,
  );

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TimeoutApiExceptionImplCopyWith<_$TimeoutApiExceptionImpl> get copyWith =>
      __$$TimeoutApiExceptionImplCopyWithImpl<_$TimeoutApiExceptionImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    $default, {
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )
    validation,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    unauthorized,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    forbidden,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    notFound,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    network,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    timeout,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    server,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    rateLimited,
  }) {
    return timeout(message, type, statusCode, detail, data, isRetryable);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    $default, {
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )?
    validation,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    unauthorized,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    forbidden,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    notFound,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    network,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    timeout,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    server,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    rateLimited,
  }) {
    return timeout?.call(message, type, statusCode, detail, data, isRetryable);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    $default, {
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )?
    validation,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    unauthorized,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    forbidden,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    notFound,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    network,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    timeout,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    server,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    rateLimited,
    required TResult orElse(),
  }) {
    if (timeout != null) {
      return timeout(message, type, statusCode, detail, data, isRetryable);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ApiException value) $default, {
    required TResult Function(_ValidationApiException value) validation,
    required TResult Function(_UnauthorizedApiException value) unauthorized,
    required TResult Function(_ForbiddenApiException value) forbidden,
    required TResult Function(_NotFoundApiException value) notFound,
    required TResult Function(_NetworkApiException value) network,
    required TResult Function(_TimeoutApiException value) timeout,
    required TResult Function(_ServerApiException value) server,
    required TResult Function(_RateLimitedApiException value) rateLimited,
  }) {
    return timeout(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ApiException value)? $default, {
    TResult? Function(_ValidationApiException value)? validation,
    TResult? Function(_UnauthorizedApiException value)? unauthorized,
    TResult? Function(_ForbiddenApiException value)? forbidden,
    TResult? Function(_NotFoundApiException value)? notFound,
    TResult? Function(_NetworkApiException value)? network,
    TResult? Function(_TimeoutApiException value)? timeout,
    TResult? Function(_ServerApiException value)? server,
    TResult? Function(_RateLimitedApiException value)? rateLimited,
  }) {
    return timeout?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ApiException value)? $default, {
    TResult Function(_ValidationApiException value)? validation,
    TResult Function(_UnauthorizedApiException value)? unauthorized,
    TResult Function(_ForbiddenApiException value)? forbidden,
    TResult Function(_NotFoundApiException value)? notFound,
    TResult Function(_NetworkApiException value)? network,
    TResult Function(_TimeoutApiException value)? timeout,
    TResult Function(_ServerApiException value)? server,
    TResult Function(_RateLimitedApiException value)? rateLimited,
    required TResult orElse(),
  }) {
    if (timeout != null) {
      return timeout(this);
    }
    return orElse();
  }
}

abstract class _TimeoutApiException extends ApiException {
  const factory _TimeoutApiException({
    final String message,
    final ApiErrorType type,
    final int? statusCode,
    final String? detail,
    final Map<String, dynamic>? data,
    final bool isRetryable,
  }) = _$TimeoutApiExceptionImpl;
  const _TimeoutApiException._() : super._();

  @override
  String get message;
  @override
  ApiErrorType get type;
  @override
  int? get statusCode;
  @override
  String? get detail;
  @override
  Map<String, dynamic>? get data;
  @override
  bool get isRetryable;

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TimeoutApiExceptionImplCopyWith<_$TimeoutApiExceptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ServerApiExceptionImplCopyWith<$Res>
    implements $ApiExceptionCopyWith<$Res> {
  factory _$$ServerApiExceptionImplCopyWith(
    _$ServerApiExceptionImpl value,
    $Res Function(_$ServerApiExceptionImpl) then,
  ) = __$$ServerApiExceptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String message,
    ApiErrorType type,
    int? statusCode,
    String? detail,
    Map<String, dynamic>? data,
    bool isRetryable,
  });
}

/// @nodoc
class __$$ServerApiExceptionImplCopyWithImpl<$Res>
    extends _$ApiExceptionCopyWithImpl<$Res, _$ServerApiExceptionImpl>
    implements _$$ServerApiExceptionImplCopyWith<$Res> {
  __$$ServerApiExceptionImplCopyWithImpl(
    _$ServerApiExceptionImpl _value,
    $Res Function(_$ServerApiExceptionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? type = null,
    Object? statusCode = freezed,
    Object? detail = freezed,
    Object? data = freezed,
    Object? isRetryable = null,
  }) {
    return _then(
      _$ServerApiExceptionImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as ApiErrorType,
        statusCode: freezed == statusCode
            ? _value.statusCode
            : statusCode // ignore: cast_nullable_to_non_nullable
                  as int?,
        detail: freezed == detail
            ? _value.detail
            : detail // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: freezed == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        isRetryable: null == isRetryable
            ? _value.isRetryable
            : isRetryable // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$ServerApiExceptionImpl extends _ServerApiException {
  const _$ServerApiExceptionImpl({
    this.message = 'Erreur du serveur',
    this.type = ApiErrorType.server,
    this.statusCode,
    this.detail,
    final Map<String, dynamic>? data,
    this.isRetryable = true,
  }) : _data = data,
       super._();

  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final ApiErrorType type;
  @override
  final int? statusCode;
  @override
  final String? detail;
  final Map<String, dynamic>? _data;
  @override
  Map<String, dynamic>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  @JsonKey()
  final bool isRetryable;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServerApiExceptionImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.detail, detail) || other.detail == detail) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.isRetryable, isRetryable) ||
                other.isRetryable == isRetryable));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    message,
    type,
    statusCode,
    detail,
    const DeepCollectionEquality().hash(_data),
    isRetryable,
  );

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ServerApiExceptionImplCopyWith<_$ServerApiExceptionImpl> get copyWith =>
      __$$ServerApiExceptionImplCopyWithImpl<_$ServerApiExceptionImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    $default, {
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )
    validation,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    unauthorized,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    forbidden,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    notFound,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    network,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    timeout,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    server,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    rateLimited,
  }) {
    return server(message, type, statusCode, detail, data, isRetryable);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    $default, {
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )?
    validation,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    unauthorized,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    forbidden,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    notFound,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    network,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    timeout,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    server,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    rateLimited,
  }) {
    return server?.call(message, type, statusCode, detail, data, isRetryable);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    $default, {
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )?
    validation,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    unauthorized,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    forbidden,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    notFound,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    network,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    timeout,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    server,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    rateLimited,
    required TResult orElse(),
  }) {
    if (server != null) {
      return server(message, type, statusCode, detail, data, isRetryable);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ApiException value) $default, {
    required TResult Function(_ValidationApiException value) validation,
    required TResult Function(_UnauthorizedApiException value) unauthorized,
    required TResult Function(_ForbiddenApiException value) forbidden,
    required TResult Function(_NotFoundApiException value) notFound,
    required TResult Function(_NetworkApiException value) network,
    required TResult Function(_TimeoutApiException value) timeout,
    required TResult Function(_ServerApiException value) server,
    required TResult Function(_RateLimitedApiException value) rateLimited,
  }) {
    return server(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ApiException value)? $default, {
    TResult? Function(_ValidationApiException value)? validation,
    TResult? Function(_UnauthorizedApiException value)? unauthorized,
    TResult? Function(_ForbiddenApiException value)? forbidden,
    TResult? Function(_NotFoundApiException value)? notFound,
    TResult? Function(_NetworkApiException value)? network,
    TResult? Function(_TimeoutApiException value)? timeout,
    TResult? Function(_ServerApiException value)? server,
    TResult? Function(_RateLimitedApiException value)? rateLimited,
  }) {
    return server?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ApiException value)? $default, {
    TResult Function(_ValidationApiException value)? validation,
    TResult Function(_UnauthorizedApiException value)? unauthorized,
    TResult Function(_ForbiddenApiException value)? forbidden,
    TResult Function(_NotFoundApiException value)? notFound,
    TResult Function(_NetworkApiException value)? network,
    TResult Function(_TimeoutApiException value)? timeout,
    TResult Function(_ServerApiException value)? server,
    TResult Function(_RateLimitedApiException value)? rateLimited,
    required TResult orElse(),
  }) {
    if (server != null) {
      return server(this);
    }
    return orElse();
  }
}

abstract class _ServerApiException extends ApiException {
  const factory _ServerApiException({
    final String message,
    final ApiErrorType type,
    final int? statusCode,
    final String? detail,
    final Map<String, dynamic>? data,
    final bool isRetryable,
  }) = _$ServerApiExceptionImpl;
  const _ServerApiException._() : super._();

  @override
  String get message;
  @override
  ApiErrorType get type;
  @override
  int? get statusCode;
  @override
  String? get detail;
  @override
  Map<String, dynamic>? get data;
  @override
  bool get isRetryable;

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ServerApiExceptionImplCopyWith<_$ServerApiExceptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RateLimitedApiExceptionImplCopyWith<$Res>
    implements $ApiExceptionCopyWith<$Res> {
  factory _$$RateLimitedApiExceptionImplCopyWith(
    _$RateLimitedApiExceptionImpl value,
    $Res Function(_$RateLimitedApiExceptionImpl) then,
  ) = __$$RateLimitedApiExceptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String message,
    ApiErrorType type,
    int statusCode,
    String? detail,
    Map<String, dynamic>? data,
    bool isRetryable,
  });
}

/// @nodoc
class __$$RateLimitedApiExceptionImplCopyWithImpl<$Res>
    extends _$ApiExceptionCopyWithImpl<$Res, _$RateLimitedApiExceptionImpl>
    implements _$$RateLimitedApiExceptionImplCopyWith<$Res> {
  __$$RateLimitedApiExceptionImplCopyWithImpl(
    _$RateLimitedApiExceptionImpl _value,
    $Res Function(_$RateLimitedApiExceptionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? type = null,
    Object? statusCode = null,
    Object? detail = freezed,
    Object? data = freezed,
    Object? isRetryable = null,
  }) {
    return _then(
      _$RateLimitedApiExceptionImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as ApiErrorType,
        statusCode: null == statusCode
            ? _value.statusCode
            : statusCode // ignore: cast_nullable_to_non_nullable
                  as int,
        detail: freezed == detail
            ? _value.detail
            : detail // ignore: cast_nullable_to_non_nullable
                  as String?,
        data: freezed == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        isRetryable: null == isRetryable
            ? _value.isRetryable
            : isRetryable // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$RateLimitedApiExceptionImpl extends _RateLimitedApiException {
  const _$RateLimitedApiExceptionImpl({
    this.message = 'Trop de requêtes. Veuillez réessayer plus tard.',
    this.type = ApiErrorType.rateLimited,
    this.statusCode = 429,
    this.detail,
    final Map<String, dynamic>? data,
    this.isRetryable = true,
  }) : _data = data,
       super._();

  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final ApiErrorType type;
  @override
  @JsonKey()
  final int statusCode;
  @override
  final String? detail;
  final Map<String, dynamic>? _data;
  @override
  Map<String, dynamic>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  @JsonKey()
  final bool isRetryable;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RateLimitedApiExceptionImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.detail, detail) || other.detail == detail) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.isRetryable, isRetryable) ||
                other.isRetryable == isRetryable));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    message,
    type,
    statusCode,
    detail,
    const DeepCollectionEquality().hash(_data),
    isRetryable,
  );

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RateLimitedApiExceptionImplCopyWith<_$RateLimitedApiExceptionImpl>
  get copyWith =>
      __$$RateLimitedApiExceptionImplCopyWithImpl<
        _$RateLimitedApiExceptionImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    $default, {
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )
    validation,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    unauthorized,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    forbidden,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    notFound,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    network,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    timeout,
    required TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    server,
    required TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )
    rateLimited,
  }) {
    return rateLimited(message, type, statusCode, detail, data, isRetryable);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    $default, {
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )?
    validation,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    unauthorized,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    forbidden,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    notFound,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    network,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    timeout,
    TResult? Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    server,
    TResult? Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    rateLimited,
  }) {
    return rateLimited?.call(
      message,
      type,
      statusCode,
      detail,
      data,
      isRetryable,
    );
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    $default, {
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
      Map<String, List<String>>? fieldErrors,
    )?
    validation,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    unauthorized,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    forbidden,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    notFound,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    network,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    timeout,
    TResult Function(
      String message,
      ApiErrorType type,
      int? statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    server,
    TResult Function(
      String message,
      ApiErrorType type,
      int statusCode,
      String? detail,
      Map<String, dynamic>? data,
      bool isRetryable,
    )?
    rateLimited,
    required TResult orElse(),
  }) {
    if (rateLimited != null) {
      return rateLimited(message, type, statusCode, detail, data, isRetryable);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ApiException value) $default, {
    required TResult Function(_ValidationApiException value) validation,
    required TResult Function(_UnauthorizedApiException value) unauthorized,
    required TResult Function(_ForbiddenApiException value) forbidden,
    required TResult Function(_NotFoundApiException value) notFound,
    required TResult Function(_NetworkApiException value) network,
    required TResult Function(_TimeoutApiException value) timeout,
    required TResult Function(_ServerApiException value) server,
    required TResult Function(_RateLimitedApiException value) rateLimited,
  }) {
    return rateLimited(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ApiException value)? $default, {
    TResult? Function(_ValidationApiException value)? validation,
    TResult? Function(_UnauthorizedApiException value)? unauthorized,
    TResult? Function(_ForbiddenApiException value)? forbidden,
    TResult? Function(_NotFoundApiException value)? notFound,
    TResult? Function(_NetworkApiException value)? network,
    TResult? Function(_TimeoutApiException value)? timeout,
    TResult? Function(_ServerApiException value)? server,
    TResult? Function(_RateLimitedApiException value)? rateLimited,
  }) {
    return rateLimited?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ApiException value)? $default, {
    TResult Function(_ValidationApiException value)? validation,
    TResult Function(_UnauthorizedApiException value)? unauthorized,
    TResult Function(_ForbiddenApiException value)? forbidden,
    TResult Function(_NotFoundApiException value)? notFound,
    TResult Function(_NetworkApiException value)? network,
    TResult Function(_TimeoutApiException value)? timeout,
    TResult Function(_ServerApiException value)? server,
    TResult Function(_RateLimitedApiException value)? rateLimited,
    required TResult orElse(),
  }) {
    if (rateLimited != null) {
      return rateLimited(this);
    }
    return orElse();
  }
}

abstract class _RateLimitedApiException extends ApiException {
  const factory _RateLimitedApiException({
    final String message,
    final ApiErrorType type,
    final int statusCode,
    final String? detail,
    final Map<String, dynamic>? data,
    final bool isRetryable,
  }) = _$RateLimitedApiExceptionImpl;
  const _RateLimitedApiException._() : super._();

  @override
  String get message;
  @override
  ApiErrorType get type;
  @override
  int get statusCode;
  @override
  String? get detail;
  @override
  Map<String, dynamic>? get data;
  @override
  bool get isRetryable;

  /// Create a copy of ApiException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RateLimitedApiExceptionImplCopyWith<_$RateLimitedApiExceptionImpl>
  get copyWith => throw _privateConstructorUsedError;
}
