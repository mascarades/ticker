// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'splash_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SplashState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SplashState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SplashState()';
  }
}

/// @nodoc
class $SplashStateCopyWith<$Res> {
  $SplashStateCopyWith(SplashState _, $Res Function(SplashState) __);
}

/// Adds pattern-matching-related methods to [SplashState].
extension SplashStatePatterns on SplashState {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SplashLoading value)? loading,
    TResult Function(SplashError value)? error,
    TResult Function(SplashSuccess value)? success,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case SplashLoading() when loading != null:
        return loading(_that);
      case SplashError() when error != null:
        return error(_that);
      case SplashSuccess() when success != null:
        return success(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SplashLoading value) loading,
    required TResult Function(SplashError value) error,
    required TResult Function(SplashSuccess value) success,
  }) {
    final _that = this;
    switch (_that) {
      case SplashLoading():
        return loading(_that);
      case SplashError():
        return error(_that);
      case SplashSuccess():
        return success(_that);
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SplashLoading value)? loading,
    TResult? Function(SplashError value)? error,
    TResult? Function(SplashSuccess value)? success,
  }) {
    final _that = this;
    switch (_that) {
      case SplashLoading() when loading != null:
        return loading(_that);
      case SplashError() when error != null:
        return error(_that);
      case SplashSuccess() when success != null:
        return success(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function()? error,
    TResult Function(bool isAuthed)? success,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case SplashLoading() when loading != null:
        return loading();
      case SplashError() when error != null:
        return error();
      case SplashSuccess() when success != null:
        return success(_that.isAuthed);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function() error,
    required TResult Function(bool isAuthed) success,
  }) {
    final _that = this;
    switch (_that) {
      case SplashLoading():
        return loading();
      case SplashError():
        return error();
      case SplashSuccess():
        return success(_that.isAuthed);
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function()? error,
    TResult? Function(bool isAuthed)? success,
  }) {
    final _that = this;
    switch (_that) {
      case SplashLoading() when loading != null:
        return loading();
      case SplashError() when error != null:
        return error();
      case SplashSuccess() when success != null:
        return success(_that.isAuthed);
      case _:
        return null;
    }
  }
}

/// @nodoc

class SplashLoading extends SplashState {
  const SplashLoading() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SplashLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SplashState.loading()';
  }
}

/// @nodoc

class SplashError extends SplashState {
  const SplashError() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SplashError);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SplashState.error()';
  }
}

/// @nodoc

class SplashSuccess extends SplashState {
  const SplashSuccess(this.isAuthed) : super._();

  final bool isAuthed;

  /// Create a copy of SplashState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SplashSuccessCopyWith<SplashSuccess> get copyWith =>
      _$SplashSuccessCopyWithImpl<SplashSuccess>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SplashSuccess &&
            (identical(other.isAuthed, isAuthed) ||
                other.isAuthed == isAuthed));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isAuthed);

  @override
  String toString() {
    return 'SplashState.success(isAuthed: $isAuthed)';
  }
}

/// @nodoc
abstract mixin class $SplashSuccessCopyWith<$Res>
    implements $SplashStateCopyWith<$Res> {
  factory $SplashSuccessCopyWith(
          SplashSuccess value, $Res Function(SplashSuccess) _then) =
      _$SplashSuccessCopyWithImpl;
  @useResult
  $Res call({bool isAuthed});
}

/// @nodoc
class _$SplashSuccessCopyWithImpl<$Res>
    implements $SplashSuccessCopyWith<$Res> {
  _$SplashSuccessCopyWithImpl(this._self, this._then);

  final SplashSuccess _self;
  final $Res Function(SplashSuccess) _then;

  /// Create a copy of SplashState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isAuthed = null,
  }) {
    return _then(SplashSuccess(
      null == isAuthed
          ? _self.isAuthed
          : isAuthed // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
