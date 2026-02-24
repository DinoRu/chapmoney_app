// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transfer_history_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$TransferHistoryEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadTransactions,
    required TResult Function() loadMore,
    required TResult Function() refresh,
    required TResult Function(TransactionStatus? status) filterByStatus,
    required TResult Function() clearFilter,
    required TResult Function(String transactionId, String newStatus)
    updateTransactionStatus,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadTransactions,
    TResult? Function()? loadMore,
    TResult? Function()? refresh,
    TResult? Function(TransactionStatus? status)? filterByStatus,
    TResult? Function()? clearFilter,
    TResult? Function(String transactionId, String newStatus)?
    updateTransactionStatus,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadTransactions,
    TResult Function()? loadMore,
    TResult Function()? refresh,
    TResult Function(TransactionStatus? status)? filterByStatus,
    TResult Function()? clearFilter,
    TResult Function(String transactionId, String newStatus)?
    updateTransactionStatus,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadTransactions value) loadTransactions,
    required TResult Function(_LoadMore value) loadMore,
    required TResult Function(_Refresh value) refresh,
    required TResult Function(_FilterByStatus value) filterByStatus,
    required TResult Function(_ClearFilter value) clearFilter,
    required TResult Function(_UpdateTransactionStatus value)
    updateTransactionStatus,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadTransactions value)? loadTransactions,
    TResult? Function(_LoadMore value)? loadMore,
    TResult? Function(_Refresh value)? refresh,
    TResult? Function(_FilterByStatus value)? filterByStatus,
    TResult? Function(_ClearFilter value)? clearFilter,
    TResult? Function(_UpdateTransactionStatus value)? updateTransactionStatus,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadTransactions value)? loadTransactions,
    TResult Function(_LoadMore value)? loadMore,
    TResult Function(_Refresh value)? refresh,
    TResult Function(_FilterByStatus value)? filterByStatus,
    TResult Function(_ClearFilter value)? clearFilter,
    TResult Function(_UpdateTransactionStatus value)? updateTransactionStatus,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferHistoryEventCopyWith<$Res> {
  factory $TransferHistoryEventCopyWith(
    TransferHistoryEvent value,
    $Res Function(TransferHistoryEvent) then,
  ) = _$TransferHistoryEventCopyWithImpl<$Res, TransferHistoryEvent>;
}

/// @nodoc
class _$TransferHistoryEventCopyWithImpl<
  $Res,
  $Val extends TransferHistoryEvent
>
    implements $TransferHistoryEventCopyWith<$Res> {
  _$TransferHistoryEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransferHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$LoadTransactionsImplCopyWith<$Res> {
  factory _$$LoadTransactionsImplCopyWith(
    _$LoadTransactionsImpl value,
    $Res Function(_$LoadTransactionsImpl) then,
  ) = __$$LoadTransactionsImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadTransactionsImplCopyWithImpl<$Res>
    extends _$TransferHistoryEventCopyWithImpl<$Res, _$LoadTransactionsImpl>
    implements _$$LoadTransactionsImplCopyWith<$Res> {
  __$$LoadTransactionsImplCopyWithImpl(
    _$LoadTransactionsImpl _value,
    $Res Function(_$LoadTransactionsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadTransactionsImpl
    with DiagnosticableTreeMixin
    implements _LoadTransactions {
  const _$LoadTransactionsImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferHistoryEvent.loadTransactions()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(
      DiagnosticsProperty('type', 'TransferHistoryEvent.loadTransactions'),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadTransactionsImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadTransactions,
    required TResult Function() loadMore,
    required TResult Function() refresh,
    required TResult Function(TransactionStatus? status) filterByStatus,
    required TResult Function() clearFilter,
    required TResult Function(String transactionId, String newStatus)
    updateTransactionStatus,
  }) {
    return loadTransactions();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadTransactions,
    TResult? Function()? loadMore,
    TResult? Function()? refresh,
    TResult? Function(TransactionStatus? status)? filterByStatus,
    TResult? Function()? clearFilter,
    TResult? Function(String transactionId, String newStatus)?
    updateTransactionStatus,
  }) {
    return loadTransactions?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadTransactions,
    TResult Function()? loadMore,
    TResult Function()? refresh,
    TResult Function(TransactionStatus? status)? filterByStatus,
    TResult Function()? clearFilter,
    TResult Function(String transactionId, String newStatus)?
    updateTransactionStatus,
    required TResult orElse(),
  }) {
    if (loadTransactions != null) {
      return loadTransactions();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadTransactions value) loadTransactions,
    required TResult Function(_LoadMore value) loadMore,
    required TResult Function(_Refresh value) refresh,
    required TResult Function(_FilterByStatus value) filterByStatus,
    required TResult Function(_ClearFilter value) clearFilter,
    required TResult Function(_UpdateTransactionStatus value)
    updateTransactionStatus,
  }) {
    return loadTransactions(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadTransactions value)? loadTransactions,
    TResult? Function(_LoadMore value)? loadMore,
    TResult? Function(_Refresh value)? refresh,
    TResult? Function(_FilterByStatus value)? filterByStatus,
    TResult? Function(_ClearFilter value)? clearFilter,
    TResult? Function(_UpdateTransactionStatus value)? updateTransactionStatus,
  }) {
    return loadTransactions?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadTransactions value)? loadTransactions,
    TResult Function(_LoadMore value)? loadMore,
    TResult Function(_Refresh value)? refresh,
    TResult Function(_FilterByStatus value)? filterByStatus,
    TResult Function(_ClearFilter value)? clearFilter,
    TResult Function(_UpdateTransactionStatus value)? updateTransactionStatus,
    required TResult orElse(),
  }) {
    if (loadTransactions != null) {
      return loadTransactions(this);
    }
    return orElse();
  }
}

abstract class _LoadTransactions implements TransferHistoryEvent {
  const factory _LoadTransactions() = _$LoadTransactionsImpl;
}

/// @nodoc
abstract class _$$LoadMoreImplCopyWith<$Res> {
  factory _$$LoadMoreImplCopyWith(
    _$LoadMoreImpl value,
    $Res Function(_$LoadMoreImpl) then,
  ) = __$$LoadMoreImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadMoreImplCopyWithImpl<$Res>
    extends _$TransferHistoryEventCopyWithImpl<$Res, _$LoadMoreImpl>
    implements _$$LoadMoreImplCopyWith<$Res> {
  __$$LoadMoreImplCopyWithImpl(
    _$LoadMoreImpl _value,
    $Res Function(_$LoadMoreImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadMoreImpl with DiagnosticableTreeMixin implements _LoadMore {
  const _$LoadMoreImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferHistoryEvent.loadMore()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferHistoryEvent.loadMore'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadMoreImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadTransactions,
    required TResult Function() loadMore,
    required TResult Function() refresh,
    required TResult Function(TransactionStatus? status) filterByStatus,
    required TResult Function() clearFilter,
    required TResult Function(String transactionId, String newStatus)
    updateTransactionStatus,
  }) {
    return loadMore();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadTransactions,
    TResult? Function()? loadMore,
    TResult? Function()? refresh,
    TResult? Function(TransactionStatus? status)? filterByStatus,
    TResult? Function()? clearFilter,
    TResult? Function(String transactionId, String newStatus)?
    updateTransactionStatus,
  }) {
    return loadMore?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadTransactions,
    TResult Function()? loadMore,
    TResult Function()? refresh,
    TResult Function(TransactionStatus? status)? filterByStatus,
    TResult Function()? clearFilter,
    TResult Function(String transactionId, String newStatus)?
    updateTransactionStatus,
    required TResult orElse(),
  }) {
    if (loadMore != null) {
      return loadMore();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadTransactions value) loadTransactions,
    required TResult Function(_LoadMore value) loadMore,
    required TResult Function(_Refresh value) refresh,
    required TResult Function(_FilterByStatus value) filterByStatus,
    required TResult Function(_ClearFilter value) clearFilter,
    required TResult Function(_UpdateTransactionStatus value)
    updateTransactionStatus,
  }) {
    return loadMore(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadTransactions value)? loadTransactions,
    TResult? Function(_LoadMore value)? loadMore,
    TResult? Function(_Refresh value)? refresh,
    TResult? Function(_FilterByStatus value)? filterByStatus,
    TResult? Function(_ClearFilter value)? clearFilter,
    TResult? Function(_UpdateTransactionStatus value)? updateTransactionStatus,
  }) {
    return loadMore?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadTransactions value)? loadTransactions,
    TResult Function(_LoadMore value)? loadMore,
    TResult Function(_Refresh value)? refresh,
    TResult Function(_FilterByStatus value)? filterByStatus,
    TResult Function(_ClearFilter value)? clearFilter,
    TResult Function(_UpdateTransactionStatus value)? updateTransactionStatus,
    required TResult orElse(),
  }) {
    if (loadMore != null) {
      return loadMore(this);
    }
    return orElse();
  }
}

abstract class _LoadMore implements TransferHistoryEvent {
  const factory _LoadMore() = _$LoadMoreImpl;
}

/// @nodoc
abstract class _$$RefreshImplCopyWith<$Res> {
  factory _$$RefreshImplCopyWith(
    _$RefreshImpl value,
    $Res Function(_$RefreshImpl) then,
  ) = __$$RefreshImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RefreshImplCopyWithImpl<$Res>
    extends _$TransferHistoryEventCopyWithImpl<$Res, _$RefreshImpl>
    implements _$$RefreshImplCopyWith<$Res> {
  __$$RefreshImplCopyWithImpl(
    _$RefreshImpl _value,
    $Res Function(_$RefreshImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$RefreshImpl with DiagnosticableTreeMixin implements _Refresh {
  const _$RefreshImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferHistoryEvent.refresh()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferHistoryEvent.refresh'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$RefreshImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadTransactions,
    required TResult Function() loadMore,
    required TResult Function() refresh,
    required TResult Function(TransactionStatus? status) filterByStatus,
    required TResult Function() clearFilter,
    required TResult Function(String transactionId, String newStatus)
    updateTransactionStatus,
  }) {
    return refresh();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadTransactions,
    TResult? Function()? loadMore,
    TResult? Function()? refresh,
    TResult? Function(TransactionStatus? status)? filterByStatus,
    TResult? Function()? clearFilter,
    TResult? Function(String transactionId, String newStatus)?
    updateTransactionStatus,
  }) {
    return refresh?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadTransactions,
    TResult Function()? loadMore,
    TResult Function()? refresh,
    TResult Function(TransactionStatus? status)? filterByStatus,
    TResult Function()? clearFilter,
    TResult Function(String transactionId, String newStatus)?
    updateTransactionStatus,
    required TResult orElse(),
  }) {
    if (refresh != null) {
      return refresh();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadTransactions value) loadTransactions,
    required TResult Function(_LoadMore value) loadMore,
    required TResult Function(_Refresh value) refresh,
    required TResult Function(_FilterByStatus value) filterByStatus,
    required TResult Function(_ClearFilter value) clearFilter,
    required TResult Function(_UpdateTransactionStatus value)
    updateTransactionStatus,
  }) {
    return refresh(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadTransactions value)? loadTransactions,
    TResult? Function(_LoadMore value)? loadMore,
    TResult? Function(_Refresh value)? refresh,
    TResult? Function(_FilterByStatus value)? filterByStatus,
    TResult? Function(_ClearFilter value)? clearFilter,
    TResult? Function(_UpdateTransactionStatus value)? updateTransactionStatus,
  }) {
    return refresh?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadTransactions value)? loadTransactions,
    TResult Function(_LoadMore value)? loadMore,
    TResult Function(_Refresh value)? refresh,
    TResult Function(_FilterByStatus value)? filterByStatus,
    TResult Function(_ClearFilter value)? clearFilter,
    TResult Function(_UpdateTransactionStatus value)? updateTransactionStatus,
    required TResult orElse(),
  }) {
    if (refresh != null) {
      return refresh(this);
    }
    return orElse();
  }
}

abstract class _Refresh implements TransferHistoryEvent {
  const factory _Refresh() = _$RefreshImpl;
}

/// @nodoc
abstract class _$$FilterByStatusImplCopyWith<$Res> {
  factory _$$FilterByStatusImplCopyWith(
    _$FilterByStatusImpl value,
    $Res Function(_$FilterByStatusImpl) then,
  ) = __$$FilterByStatusImplCopyWithImpl<$Res>;
  @useResult
  $Res call({TransactionStatus? status});
}

/// @nodoc
class __$$FilterByStatusImplCopyWithImpl<$Res>
    extends _$TransferHistoryEventCopyWithImpl<$Res, _$FilterByStatusImpl>
    implements _$$FilterByStatusImplCopyWith<$Res> {
  __$$FilterByStatusImplCopyWithImpl(
    _$FilterByStatusImpl _value,
    $Res Function(_$FilterByStatusImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? status = freezed}) {
    return _then(
      _$FilterByStatusImpl(
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as TransactionStatus?,
      ),
    );
  }
}

/// @nodoc

class _$FilterByStatusImpl
    with DiagnosticableTreeMixin
    implements _FilterByStatus {
  const _$FilterByStatusImpl({this.status});

  @override
  final TransactionStatus? status;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferHistoryEvent.filterByStatus(status: $status)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferHistoryEvent.filterByStatus'))
      ..add(DiagnosticsProperty('status', status));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FilterByStatusImpl &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status);

  /// Create a copy of TransferHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FilterByStatusImplCopyWith<_$FilterByStatusImpl> get copyWith =>
      __$$FilterByStatusImplCopyWithImpl<_$FilterByStatusImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadTransactions,
    required TResult Function() loadMore,
    required TResult Function() refresh,
    required TResult Function(TransactionStatus? status) filterByStatus,
    required TResult Function() clearFilter,
    required TResult Function(String transactionId, String newStatus)
    updateTransactionStatus,
  }) {
    return filterByStatus(status);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadTransactions,
    TResult? Function()? loadMore,
    TResult? Function()? refresh,
    TResult? Function(TransactionStatus? status)? filterByStatus,
    TResult? Function()? clearFilter,
    TResult? Function(String transactionId, String newStatus)?
    updateTransactionStatus,
  }) {
    return filterByStatus?.call(status);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadTransactions,
    TResult Function()? loadMore,
    TResult Function()? refresh,
    TResult Function(TransactionStatus? status)? filterByStatus,
    TResult Function()? clearFilter,
    TResult Function(String transactionId, String newStatus)?
    updateTransactionStatus,
    required TResult orElse(),
  }) {
    if (filterByStatus != null) {
      return filterByStatus(status);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadTransactions value) loadTransactions,
    required TResult Function(_LoadMore value) loadMore,
    required TResult Function(_Refresh value) refresh,
    required TResult Function(_FilterByStatus value) filterByStatus,
    required TResult Function(_ClearFilter value) clearFilter,
    required TResult Function(_UpdateTransactionStatus value)
    updateTransactionStatus,
  }) {
    return filterByStatus(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadTransactions value)? loadTransactions,
    TResult? Function(_LoadMore value)? loadMore,
    TResult? Function(_Refresh value)? refresh,
    TResult? Function(_FilterByStatus value)? filterByStatus,
    TResult? Function(_ClearFilter value)? clearFilter,
    TResult? Function(_UpdateTransactionStatus value)? updateTransactionStatus,
  }) {
    return filterByStatus?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadTransactions value)? loadTransactions,
    TResult Function(_LoadMore value)? loadMore,
    TResult Function(_Refresh value)? refresh,
    TResult Function(_FilterByStatus value)? filterByStatus,
    TResult Function(_ClearFilter value)? clearFilter,
    TResult Function(_UpdateTransactionStatus value)? updateTransactionStatus,
    required TResult orElse(),
  }) {
    if (filterByStatus != null) {
      return filterByStatus(this);
    }
    return orElse();
  }
}

abstract class _FilterByStatus implements TransferHistoryEvent {
  const factory _FilterByStatus({final TransactionStatus? status}) =
      _$FilterByStatusImpl;

  TransactionStatus? get status;

  /// Create a copy of TransferHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FilterByStatusImplCopyWith<_$FilterByStatusImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ClearFilterImplCopyWith<$Res> {
  factory _$$ClearFilterImplCopyWith(
    _$ClearFilterImpl value,
    $Res Function(_$ClearFilterImpl) then,
  ) = __$$ClearFilterImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ClearFilterImplCopyWithImpl<$Res>
    extends _$TransferHistoryEventCopyWithImpl<$Res, _$ClearFilterImpl>
    implements _$$ClearFilterImplCopyWith<$Res> {
  __$$ClearFilterImplCopyWithImpl(
    _$ClearFilterImpl _value,
    $Res Function(_$ClearFilterImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ClearFilterImpl with DiagnosticableTreeMixin implements _ClearFilter {
  const _$ClearFilterImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferHistoryEvent.clearFilter()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferHistoryEvent.clearFilter'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ClearFilterImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadTransactions,
    required TResult Function() loadMore,
    required TResult Function() refresh,
    required TResult Function(TransactionStatus? status) filterByStatus,
    required TResult Function() clearFilter,
    required TResult Function(String transactionId, String newStatus)
    updateTransactionStatus,
  }) {
    return clearFilter();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadTransactions,
    TResult? Function()? loadMore,
    TResult? Function()? refresh,
    TResult? Function(TransactionStatus? status)? filterByStatus,
    TResult? Function()? clearFilter,
    TResult? Function(String transactionId, String newStatus)?
    updateTransactionStatus,
  }) {
    return clearFilter?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadTransactions,
    TResult Function()? loadMore,
    TResult Function()? refresh,
    TResult Function(TransactionStatus? status)? filterByStatus,
    TResult Function()? clearFilter,
    TResult Function(String transactionId, String newStatus)?
    updateTransactionStatus,
    required TResult orElse(),
  }) {
    if (clearFilter != null) {
      return clearFilter();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadTransactions value) loadTransactions,
    required TResult Function(_LoadMore value) loadMore,
    required TResult Function(_Refresh value) refresh,
    required TResult Function(_FilterByStatus value) filterByStatus,
    required TResult Function(_ClearFilter value) clearFilter,
    required TResult Function(_UpdateTransactionStatus value)
    updateTransactionStatus,
  }) {
    return clearFilter(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadTransactions value)? loadTransactions,
    TResult? Function(_LoadMore value)? loadMore,
    TResult? Function(_Refresh value)? refresh,
    TResult? Function(_FilterByStatus value)? filterByStatus,
    TResult? Function(_ClearFilter value)? clearFilter,
    TResult? Function(_UpdateTransactionStatus value)? updateTransactionStatus,
  }) {
    return clearFilter?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadTransactions value)? loadTransactions,
    TResult Function(_LoadMore value)? loadMore,
    TResult Function(_Refresh value)? refresh,
    TResult Function(_FilterByStatus value)? filterByStatus,
    TResult Function(_ClearFilter value)? clearFilter,
    TResult Function(_UpdateTransactionStatus value)? updateTransactionStatus,
    required TResult orElse(),
  }) {
    if (clearFilter != null) {
      return clearFilter(this);
    }
    return orElse();
  }
}

abstract class _ClearFilter implements TransferHistoryEvent {
  const factory _ClearFilter() = _$ClearFilterImpl;
}

/// @nodoc
abstract class _$$UpdateTransactionStatusImplCopyWith<$Res> {
  factory _$$UpdateTransactionStatusImplCopyWith(
    _$UpdateTransactionStatusImpl value,
    $Res Function(_$UpdateTransactionStatusImpl) then,
  ) = __$$UpdateTransactionStatusImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String transactionId, String newStatus});
}

/// @nodoc
class __$$UpdateTransactionStatusImplCopyWithImpl<$Res>
    extends
        _$TransferHistoryEventCopyWithImpl<$Res, _$UpdateTransactionStatusImpl>
    implements _$$UpdateTransactionStatusImplCopyWith<$Res> {
  __$$UpdateTransactionStatusImplCopyWithImpl(
    _$UpdateTransactionStatusImpl _value,
    $Res Function(_$UpdateTransactionStatusImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? transactionId = null, Object? newStatus = null}) {
    return _then(
      _$UpdateTransactionStatusImpl(
        transactionId: null == transactionId
            ? _value.transactionId
            : transactionId // ignore: cast_nullable_to_non_nullable
                  as String,
        newStatus: null == newStatus
            ? _value.newStatus
            : newStatus // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$UpdateTransactionStatusImpl
    with DiagnosticableTreeMixin
    implements _UpdateTransactionStatus {
  const _$UpdateTransactionStatusImpl({
    required this.transactionId,
    required this.newStatus,
  });

  @override
  final String transactionId;
  @override
  final String newStatus;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferHistoryEvent.updateTransactionStatus(transactionId: $transactionId, newStatus: $newStatus)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(
        DiagnosticsProperty(
          'type',
          'TransferHistoryEvent.updateTransactionStatus',
        ),
      )
      ..add(DiagnosticsProperty('transactionId', transactionId))
      ..add(DiagnosticsProperty('newStatus', newStatus));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateTransactionStatusImpl &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.newStatus, newStatus) ||
                other.newStatus == newStatus));
  }

  @override
  int get hashCode => Object.hash(runtimeType, transactionId, newStatus);

  /// Create a copy of TransferHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateTransactionStatusImplCopyWith<_$UpdateTransactionStatusImpl>
  get copyWith =>
      __$$UpdateTransactionStatusImplCopyWithImpl<
        _$UpdateTransactionStatusImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadTransactions,
    required TResult Function() loadMore,
    required TResult Function() refresh,
    required TResult Function(TransactionStatus? status) filterByStatus,
    required TResult Function() clearFilter,
    required TResult Function(String transactionId, String newStatus)
    updateTransactionStatus,
  }) {
    return updateTransactionStatus(transactionId, newStatus);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadTransactions,
    TResult? Function()? loadMore,
    TResult? Function()? refresh,
    TResult? Function(TransactionStatus? status)? filterByStatus,
    TResult? Function()? clearFilter,
    TResult? Function(String transactionId, String newStatus)?
    updateTransactionStatus,
  }) {
    return updateTransactionStatus?.call(transactionId, newStatus);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadTransactions,
    TResult Function()? loadMore,
    TResult Function()? refresh,
    TResult Function(TransactionStatus? status)? filterByStatus,
    TResult Function()? clearFilter,
    TResult Function(String transactionId, String newStatus)?
    updateTransactionStatus,
    required TResult orElse(),
  }) {
    if (updateTransactionStatus != null) {
      return updateTransactionStatus(transactionId, newStatus);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadTransactions value) loadTransactions,
    required TResult Function(_LoadMore value) loadMore,
    required TResult Function(_Refresh value) refresh,
    required TResult Function(_FilterByStatus value) filterByStatus,
    required TResult Function(_ClearFilter value) clearFilter,
    required TResult Function(_UpdateTransactionStatus value)
    updateTransactionStatus,
  }) {
    return updateTransactionStatus(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadTransactions value)? loadTransactions,
    TResult? Function(_LoadMore value)? loadMore,
    TResult? Function(_Refresh value)? refresh,
    TResult? Function(_FilterByStatus value)? filterByStatus,
    TResult? Function(_ClearFilter value)? clearFilter,
    TResult? Function(_UpdateTransactionStatus value)? updateTransactionStatus,
  }) {
    return updateTransactionStatus?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadTransactions value)? loadTransactions,
    TResult Function(_LoadMore value)? loadMore,
    TResult Function(_Refresh value)? refresh,
    TResult Function(_FilterByStatus value)? filterByStatus,
    TResult Function(_ClearFilter value)? clearFilter,
    TResult Function(_UpdateTransactionStatus value)? updateTransactionStatus,
    required TResult orElse(),
  }) {
    if (updateTransactionStatus != null) {
      return updateTransactionStatus(this);
    }
    return orElse();
  }
}

abstract class _UpdateTransactionStatus implements TransferHistoryEvent {
  const factory _UpdateTransactionStatus({
    required final String transactionId,
    required final String newStatus,
  }) = _$UpdateTransactionStatusImpl;

  String get transactionId;
  String get newStatus;

  /// Create a copy of TransferHistoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateTransactionStatusImplCopyWith<_$UpdateTransactionStatusImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$TransferHistoryState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      List<Transaction> transactions,
      bool hasMore,
      TransactionStatus? statusFilter,
    )
    loaded,
    required TResult Function(String message) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      List<Transaction> transactions,
      bool hasMore,
      TransactionStatus? statusFilter,
    )?
    loaded,
    TResult? Function(String message)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      List<Transaction> transactions,
      bool hasMore,
      TransactionStatus? statusFilter,
    )?
    loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(TransferHistoryLoaded value) loaded,
    required TResult Function(_Error value) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(TransferHistoryLoaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(TransferHistoryLoaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferHistoryStateCopyWith<$Res> {
  factory $TransferHistoryStateCopyWith(
    TransferHistoryState value,
    $Res Function(TransferHistoryState) then,
  ) = _$TransferHistoryStateCopyWithImpl<$Res, TransferHistoryState>;
}

/// @nodoc
class _$TransferHistoryStateCopyWithImpl<
  $Res,
  $Val extends TransferHistoryState
>
    implements $TransferHistoryStateCopyWith<$Res> {
  _$TransferHistoryStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransferHistoryState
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
    extends _$TransferHistoryStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
    _$InitialImpl _value,
    $Res Function(_$InitialImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferHistoryState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl with DiagnosticableTreeMixin implements _Initial {
  const _$InitialImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferHistoryState.initial()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferHistoryState.initial'));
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
      List<Transaction> transactions,
      bool hasMore,
      TransactionStatus? statusFilter,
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
      List<Transaction> transactions,
      bool hasMore,
      TransactionStatus? statusFilter,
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
      List<Transaction> transactions,
      bool hasMore,
      TransactionStatus? statusFilter,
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
    required TResult Function(TransferHistoryLoaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(TransferHistoryLoaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(TransferHistoryLoaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements TransferHistoryState {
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
    extends _$TransferHistoryStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
    _$LoadingImpl _value,
    $Res Function(_$LoadingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferHistoryState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl with DiagnosticableTreeMixin implements _Loading {
  const _$LoadingImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferHistoryState.loading()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferHistoryState.loading'));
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
      List<Transaction> transactions,
      bool hasMore,
      TransactionStatus? statusFilter,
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
      List<Transaction> transactions,
      bool hasMore,
      TransactionStatus? statusFilter,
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
      List<Transaction> transactions,
      bool hasMore,
      TransactionStatus? statusFilter,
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
    required TResult Function(TransferHistoryLoaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(TransferHistoryLoaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(TransferHistoryLoaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements TransferHistoryState {
  const factory _Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$TransferHistoryLoadedImplCopyWith<$Res> {
  factory _$$TransferHistoryLoadedImplCopyWith(
    _$TransferHistoryLoadedImpl value,
    $Res Function(_$TransferHistoryLoadedImpl) then,
  ) = __$$TransferHistoryLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    List<Transaction> transactions,
    bool hasMore,
    TransactionStatus? statusFilter,
  });
}

/// @nodoc
class __$$TransferHistoryLoadedImplCopyWithImpl<$Res>
    extends
        _$TransferHistoryStateCopyWithImpl<$Res, _$TransferHistoryLoadedImpl>
    implements _$$TransferHistoryLoadedImplCopyWith<$Res> {
  __$$TransferHistoryLoadedImplCopyWithImpl(
    _$TransferHistoryLoadedImpl _value,
    $Res Function(_$TransferHistoryLoadedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transactions = null,
    Object? hasMore = null,
    Object? statusFilter = freezed,
  }) {
    return _then(
      _$TransferHistoryLoadedImpl(
        transactions: null == transactions
            ? _value._transactions
            : transactions // ignore: cast_nullable_to_non_nullable
                  as List<Transaction>,
        hasMore: null == hasMore
            ? _value.hasMore
            : hasMore // ignore: cast_nullable_to_non_nullable
                  as bool,
        statusFilter: freezed == statusFilter
            ? _value.statusFilter
            : statusFilter // ignore: cast_nullable_to_non_nullable
                  as TransactionStatus?,
      ),
    );
  }
}

/// @nodoc

class _$TransferHistoryLoadedImpl
    with DiagnosticableTreeMixin
    implements TransferHistoryLoaded {
  const _$TransferHistoryLoadedImpl({
    required final List<Transaction> transactions,
    required this.hasMore,
    this.statusFilter,
  }) : _transactions = transactions;

  final List<Transaction> _transactions;
  @override
  List<Transaction> get transactions {
    if (_transactions is EqualUnmodifiableListView) return _transactions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_transactions);
  }

  @override
  final bool hasMore;
  @override
  final TransactionStatus? statusFilter;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferHistoryState.loaded(transactions: $transactions, hasMore: $hasMore, statusFilter: $statusFilter)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferHistoryState.loaded'))
      ..add(DiagnosticsProperty('transactions', transactions))
      ..add(DiagnosticsProperty('hasMore', hasMore))
      ..add(DiagnosticsProperty('statusFilter', statusFilter));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferHistoryLoadedImpl &&
            const DeepCollectionEquality().equals(
              other._transactions,
              _transactions,
            ) &&
            (identical(other.hasMore, hasMore) || other.hasMore == hasMore) &&
            (identical(other.statusFilter, statusFilter) ||
                other.statusFilter == statusFilter));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_transactions),
    hasMore,
    statusFilter,
  );

  /// Create a copy of TransferHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferHistoryLoadedImplCopyWith<_$TransferHistoryLoadedImpl>
  get copyWith =>
      __$$TransferHistoryLoadedImplCopyWithImpl<_$TransferHistoryLoadedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
      List<Transaction> transactions,
      bool hasMore,
      TransactionStatus? statusFilter,
    )
    loaded,
    required TResult Function(String message) error,
  }) {
    return loaded(transactions, hasMore, statusFilter);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
      List<Transaction> transactions,
      bool hasMore,
      TransactionStatus? statusFilter,
    )?
    loaded,
    TResult? Function(String message)? error,
  }) {
    return loaded?.call(transactions, hasMore, statusFilter);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
      List<Transaction> transactions,
      bool hasMore,
      TransactionStatus? statusFilter,
    )?
    loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(transactions, hasMore, statusFilter);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(TransferHistoryLoaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(TransferHistoryLoaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(TransferHistoryLoaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class TransferHistoryLoaded implements TransferHistoryState {
  const factory TransferHistoryLoaded({
    required final List<Transaction> transactions,
    required final bool hasMore,
    final TransactionStatus? statusFilter,
  }) = _$TransferHistoryLoadedImpl;

  List<Transaction> get transactions;
  bool get hasMore;
  TransactionStatus? get statusFilter;

  /// Create a copy of TransferHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferHistoryLoadedImplCopyWith<_$TransferHistoryLoadedImpl>
  get copyWith => throw _privateConstructorUsedError;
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
    extends _$TransferHistoryStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
    _$ErrorImpl _value,
    $Res Function(_$ErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransferHistoryState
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

class _$ErrorImpl with DiagnosticableTreeMixin implements _Error {
  const _$ErrorImpl({required this.message});

  @override
  final String message;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TransferHistoryState.error(message: $message)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TransferHistoryState.error'))
      ..add(DiagnosticsProperty('message', message));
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

  /// Create a copy of TransferHistoryState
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
      List<Transaction> transactions,
      bool hasMore,
      TransactionStatus? statusFilter,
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
      List<Transaction> transactions,
      bool hasMore,
      TransactionStatus? statusFilter,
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
      List<Transaction> transactions,
      bool hasMore,
      TransactionStatus? statusFilter,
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
    required TResult Function(TransferHistoryLoaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(TransferHistoryLoaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(TransferHistoryLoaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _Error implements TransferHistoryState {
  const factory _Error({required final String message}) = _$ErrorImpl;

  String get message;

  /// Create a copy of TransferHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
