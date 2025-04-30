// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_ticker_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AddTickerState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() error,
    required TResult Function() success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? error,
    TResult? Function()? success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? error,
    TResult Function()? success,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AddTickerInitial value) initial,
    required TResult Function(AddTickerLoading value) loading,
    required TResult Function(AddTickerError value) error,
    required TResult Function(AddTickerSuccess value) success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AddTickerInitial value)? initial,
    TResult? Function(AddTickerLoading value)? loading,
    TResult? Function(AddTickerError value)? error,
    TResult? Function(AddTickerSuccess value)? success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AddTickerInitial value)? initial,
    TResult Function(AddTickerLoading value)? loading,
    TResult Function(AddTickerError value)? error,
    TResult Function(AddTickerSuccess value)? success,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddTickerStateCopyWith<$Res> {
  factory $AddTickerStateCopyWith(
          AddTickerState value, $Res Function(AddTickerState) then) =
      _$AddTickerStateCopyWithImpl<$Res, AddTickerState>;
}

/// @nodoc
class _$AddTickerStateCopyWithImpl<$Res, $Val extends AddTickerState>
    implements $AddTickerStateCopyWith<$Res> {
  _$AddTickerStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AddTickerState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$AddTickerInitialImplCopyWith<$Res> {
  factory _$$AddTickerInitialImplCopyWith(_$AddTickerInitialImpl value,
          $Res Function(_$AddTickerInitialImpl) then) =
      __$$AddTickerInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AddTickerInitialImplCopyWithImpl<$Res>
    extends _$AddTickerStateCopyWithImpl<$Res, _$AddTickerInitialImpl>
    implements _$$AddTickerInitialImplCopyWith<$Res> {
  __$$AddTickerInitialImplCopyWithImpl(_$AddTickerInitialImpl _value,
      $Res Function(_$AddTickerInitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of AddTickerState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AddTickerInitialImpl extends AddTickerInitial {
  const _$AddTickerInitialImpl() : super._();

  @override
  String toString() {
    return 'AddTickerState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AddTickerInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() error,
    required TResult Function() success,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? error,
    TResult? Function()? success,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? error,
    TResult Function()? success,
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
    required TResult Function(AddTickerInitial value) initial,
    required TResult Function(AddTickerLoading value) loading,
    required TResult Function(AddTickerError value) error,
    required TResult Function(AddTickerSuccess value) success,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AddTickerInitial value)? initial,
    TResult? Function(AddTickerLoading value)? loading,
    TResult? Function(AddTickerError value)? error,
    TResult? Function(AddTickerSuccess value)? success,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AddTickerInitial value)? initial,
    TResult Function(AddTickerLoading value)? loading,
    TResult Function(AddTickerError value)? error,
    TResult Function(AddTickerSuccess value)? success,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class AddTickerInitial extends AddTickerState {
  const factory AddTickerInitial() = _$AddTickerInitialImpl;
  const AddTickerInitial._() : super._();
}

/// @nodoc
abstract class _$$AddTickerLoadingImplCopyWith<$Res> {
  factory _$$AddTickerLoadingImplCopyWith(_$AddTickerLoadingImpl value,
          $Res Function(_$AddTickerLoadingImpl) then) =
      __$$AddTickerLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AddTickerLoadingImplCopyWithImpl<$Res>
    extends _$AddTickerStateCopyWithImpl<$Res, _$AddTickerLoadingImpl>
    implements _$$AddTickerLoadingImplCopyWith<$Res> {
  __$$AddTickerLoadingImplCopyWithImpl(_$AddTickerLoadingImpl _value,
      $Res Function(_$AddTickerLoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of AddTickerState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AddTickerLoadingImpl extends AddTickerLoading {
  const _$AddTickerLoadingImpl() : super._();

  @override
  String toString() {
    return 'AddTickerState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AddTickerLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() error,
    required TResult Function() success,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? error,
    TResult? Function()? success,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? error,
    TResult Function()? success,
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
    required TResult Function(AddTickerInitial value) initial,
    required TResult Function(AddTickerLoading value) loading,
    required TResult Function(AddTickerError value) error,
    required TResult Function(AddTickerSuccess value) success,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AddTickerInitial value)? initial,
    TResult? Function(AddTickerLoading value)? loading,
    TResult? Function(AddTickerError value)? error,
    TResult? Function(AddTickerSuccess value)? success,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AddTickerInitial value)? initial,
    TResult Function(AddTickerLoading value)? loading,
    TResult Function(AddTickerError value)? error,
    TResult Function(AddTickerSuccess value)? success,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class AddTickerLoading extends AddTickerState {
  const factory AddTickerLoading() = _$AddTickerLoadingImpl;
  const AddTickerLoading._() : super._();
}

/// @nodoc
abstract class _$$AddTickerErrorImplCopyWith<$Res> {
  factory _$$AddTickerErrorImplCopyWith(_$AddTickerErrorImpl value,
          $Res Function(_$AddTickerErrorImpl) then) =
      __$$AddTickerErrorImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AddTickerErrorImplCopyWithImpl<$Res>
    extends _$AddTickerStateCopyWithImpl<$Res, _$AddTickerErrorImpl>
    implements _$$AddTickerErrorImplCopyWith<$Res> {
  __$$AddTickerErrorImplCopyWithImpl(
      _$AddTickerErrorImpl _value, $Res Function(_$AddTickerErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of AddTickerState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AddTickerErrorImpl extends AddTickerError {
  const _$AddTickerErrorImpl() : super._();

  @override
  String toString() {
    return 'AddTickerState.error()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AddTickerErrorImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() error,
    required TResult Function() success,
  }) {
    return error();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? error,
    TResult? Function()? success,
  }) {
    return error?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? error,
    TResult Function()? success,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AddTickerInitial value) initial,
    required TResult Function(AddTickerLoading value) loading,
    required TResult Function(AddTickerError value) error,
    required TResult Function(AddTickerSuccess value) success,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AddTickerInitial value)? initial,
    TResult? Function(AddTickerLoading value)? loading,
    TResult? Function(AddTickerError value)? error,
    TResult? Function(AddTickerSuccess value)? success,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AddTickerInitial value)? initial,
    TResult Function(AddTickerLoading value)? loading,
    TResult Function(AddTickerError value)? error,
    TResult Function(AddTickerSuccess value)? success,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class AddTickerError extends AddTickerState {
  const factory AddTickerError() = _$AddTickerErrorImpl;
  const AddTickerError._() : super._();
}

/// @nodoc
abstract class _$$AddTickerSuccessImplCopyWith<$Res> {
  factory _$$AddTickerSuccessImplCopyWith(_$AddTickerSuccessImpl value,
          $Res Function(_$AddTickerSuccessImpl) then) =
      __$$AddTickerSuccessImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AddTickerSuccessImplCopyWithImpl<$Res>
    extends _$AddTickerStateCopyWithImpl<$Res, _$AddTickerSuccessImpl>
    implements _$$AddTickerSuccessImplCopyWith<$Res> {
  __$$AddTickerSuccessImplCopyWithImpl(_$AddTickerSuccessImpl _value,
      $Res Function(_$AddTickerSuccessImpl) _then)
      : super(_value, _then);

  /// Create a copy of AddTickerState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AddTickerSuccessImpl extends AddTickerSuccess {
  const _$AddTickerSuccessImpl() : super._();

  @override
  String toString() {
    return 'AddTickerState.success()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AddTickerSuccessImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() error,
    required TResult Function() success,
  }) {
    return success();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? error,
    TResult? Function()? success,
  }) {
    return success?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? error,
    TResult Function()? success,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AddTickerInitial value) initial,
    required TResult Function(AddTickerLoading value) loading,
    required TResult Function(AddTickerError value) error,
    required TResult Function(AddTickerSuccess value) success,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AddTickerInitial value)? initial,
    TResult? Function(AddTickerLoading value)? loading,
    TResult? Function(AddTickerError value)? error,
    TResult? Function(AddTickerSuccess value)? success,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AddTickerInitial value)? initial,
    TResult Function(AddTickerLoading value)? loading,
    TResult Function(AddTickerError value)? error,
    TResult Function(AddTickerSuccess value)? success,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class AddTickerSuccess extends AddTickerState {
  const factory AddTickerSuccess() = _$AddTickerSuccessImpl;
  const AddTickerSuccess._() : super._();
}
