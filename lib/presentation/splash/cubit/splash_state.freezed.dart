// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'splash_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SplashState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function() error,
    required TResult Function(bool isAuthed) success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function()? error,
    TResult? Function(bool isAuthed)? success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function()? error,
    TResult Function(bool isAuthed)? success,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SplashLoading value) loading,
    required TResult Function(SplashError value) error,
    required TResult Function(SplashSuccess value) success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SplashLoading value)? loading,
    TResult? Function(SplashError value)? error,
    TResult? Function(SplashSuccess value)? success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SplashLoading value)? loading,
    TResult Function(SplashError value)? error,
    TResult Function(SplashSuccess value)? success,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SplashStateCopyWith<$Res> {
  factory $SplashStateCopyWith(
          SplashState value, $Res Function(SplashState) then) =
      _$SplashStateCopyWithImpl<$Res, SplashState>;
}

/// @nodoc
class _$SplashStateCopyWithImpl<$Res, $Val extends SplashState>
    implements $SplashStateCopyWith<$Res> {
  _$SplashStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SplashState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$SplashLoadingImplCopyWith<$Res> {
  factory _$$SplashLoadingImplCopyWith(
          _$SplashLoadingImpl value, $Res Function(_$SplashLoadingImpl) then) =
      __$$SplashLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SplashLoadingImplCopyWithImpl<$Res>
    extends _$SplashStateCopyWithImpl<$Res, _$SplashLoadingImpl>
    implements _$$SplashLoadingImplCopyWith<$Res> {
  __$$SplashLoadingImplCopyWithImpl(
      _$SplashLoadingImpl _value, $Res Function(_$SplashLoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of SplashState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SplashLoadingImpl extends SplashLoading {
  const _$SplashLoadingImpl() : super._();

  @override
  String toString() {
    return 'SplashState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SplashLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function() error,
    required TResult Function(bool isAuthed) success,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function()? error,
    TResult? Function(bool isAuthed)? success,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function()? error,
    TResult Function(bool isAuthed)? success,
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
    required TResult Function(SplashLoading value) loading,
    required TResult Function(SplashError value) error,
    required TResult Function(SplashSuccess value) success,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SplashLoading value)? loading,
    TResult? Function(SplashError value)? error,
    TResult? Function(SplashSuccess value)? success,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SplashLoading value)? loading,
    TResult Function(SplashError value)? error,
    TResult Function(SplashSuccess value)? success,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class SplashLoading extends SplashState {
  const factory SplashLoading() = _$SplashLoadingImpl;
  const SplashLoading._() : super._();
}

/// @nodoc
abstract class _$$SplashErrorImplCopyWith<$Res> {
  factory _$$SplashErrorImplCopyWith(
          _$SplashErrorImpl value, $Res Function(_$SplashErrorImpl) then) =
      __$$SplashErrorImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SplashErrorImplCopyWithImpl<$Res>
    extends _$SplashStateCopyWithImpl<$Res, _$SplashErrorImpl>
    implements _$$SplashErrorImplCopyWith<$Res> {
  __$$SplashErrorImplCopyWithImpl(
      _$SplashErrorImpl _value, $Res Function(_$SplashErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of SplashState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SplashErrorImpl extends SplashError {
  const _$SplashErrorImpl() : super._();

  @override
  String toString() {
    return 'SplashState.error()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SplashErrorImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function() error,
    required TResult Function(bool isAuthed) success,
  }) {
    return error();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function()? error,
    TResult? Function(bool isAuthed)? success,
  }) {
    return error?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function()? error,
    TResult Function(bool isAuthed)? success,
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
    required TResult Function(SplashLoading value) loading,
    required TResult Function(SplashError value) error,
    required TResult Function(SplashSuccess value) success,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SplashLoading value)? loading,
    TResult? Function(SplashError value)? error,
    TResult? Function(SplashSuccess value)? success,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SplashLoading value)? loading,
    TResult Function(SplashError value)? error,
    TResult Function(SplashSuccess value)? success,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class SplashError extends SplashState {
  const factory SplashError() = _$SplashErrorImpl;
  const SplashError._() : super._();
}

/// @nodoc
abstract class _$$SplashSuccessImplCopyWith<$Res> {
  factory _$$SplashSuccessImplCopyWith(
          _$SplashSuccessImpl value, $Res Function(_$SplashSuccessImpl) then) =
      __$$SplashSuccessImplCopyWithImpl<$Res>;
  @useResult
  $Res call({bool isAuthed});
}

/// @nodoc
class __$$SplashSuccessImplCopyWithImpl<$Res>
    extends _$SplashStateCopyWithImpl<$Res, _$SplashSuccessImpl>
    implements _$$SplashSuccessImplCopyWith<$Res> {
  __$$SplashSuccessImplCopyWithImpl(
      _$SplashSuccessImpl _value, $Res Function(_$SplashSuccessImpl) _then)
      : super(_value, _then);

  /// Create a copy of SplashState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isAuthed = null,
  }) {
    return _then(_$SplashSuccessImpl(
      null == isAuthed
          ? _value.isAuthed
          : isAuthed // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$SplashSuccessImpl extends SplashSuccess {
  const _$SplashSuccessImpl(this.isAuthed) : super._();

  @override
  final bool isAuthed;

  @override
  String toString() {
    return 'SplashState.success(isAuthed: $isAuthed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SplashSuccessImpl &&
            (identical(other.isAuthed, isAuthed) ||
                other.isAuthed == isAuthed));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isAuthed);

  /// Create a copy of SplashState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SplashSuccessImplCopyWith<_$SplashSuccessImpl> get copyWith =>
      __$$SplashSuccessImplCopyWithImpl<_$SplashSuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function() error,
    required TResult Function(bool isAuthed) success,
  }) {
    return success(isAuthed);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function()? error,
    TResult? Function(bool isAuthed)? success,
  }) {
    return success?.call(isAuthed);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function()? error,
    TResult Function(bool isAuthed)? success,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(isAuthed);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SplashLoading value) loading,
    required TResult Function(SplashError value) error,
    required TResult Function(SplashSuccess value) success,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SplashLoading value)? loading,
    TResult? Function(SplashError value)? error,
    TResult? Function(SplashSuccess value)? success,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SplashLoading value)? loading,
    TResult Function(SplashError value)? error,
    TResult Function(SplashSuccess value)? success,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class SplashSuccess extends SplashState {
  const factory SplashSuccess(final bool isAuthed) = _$SplashSuccessImpl;
  const SplashSuccess._() : super._();

  bool get isAuthed;

  /// Create a copy of SplashState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SplashSuccessImplCopyWith<_$SplashSuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
