// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_ticker_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AddTickerState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AddTickerState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AddTickerState()';
  }
}

/// @nodoc
class $AddTickerStateCopyWith<$Res> {
  $AddTickerStateCopyWith(AddTickerState _, $Res Function(AddTickerState) __);
}

/// Adds pattern-matching-related methods to [AddTickerState].
extension AddTickerStatePatterns on AddTickerState {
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
    TResult Function(AddTickerInitial value)? initial,
    TResult Function(AddTickerLoading value)? loading,
    TResult Function(AddTickerError value)? error,
    TResult Function(AddTickerSuccess value)? success,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case AddTickerInitial() when initial != null:
        return initial(_that);
      case AddTickerLoading() when loading != null:
        return loading(_that);
      case AddTickerError() when error != null:
        return error(_that);
      case AddTickerSuccess() when success != null:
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
    required TResult Function(AddTickerInitial value) initial,
    required TResult Function(AddTickerLoading value) loading,
    required TResult Function(AddTickerError value) error,
    required TResult Function(AddTickerSuccess value) success,
  }) {
    final _that = this;
    switch (_that) {
      case AddTickerInitial():
        return initial(_that);
      case AddTickerLoading():
        return loading(_that);
      case AddTickerError():
        return error(_that);
      case AddTickerSuccess():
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
    TResult? Function(AddTickerInitial value)? initial,
    TResult? Function(AddTickerLoading value)? loading,
    TResult? Function(AddTickerError value)? error,
    TResult? Function(AddTickerSuccess value)? success,
  }) {
    final _that = this;
    switch (_that) {
      case AddTickerInitial() when initial != null:
        return initial(_that);
      case AddTickerLoading() when loading != null:
        return loading(_that);
      case AddTickerError() when error != null:
        return error(_that);
      case AddTickerSuccess() when success != null:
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
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? error,
    TResult Function()? success,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case AddTickerInitial() when initial != null:
        return initial();
      case AddTickerLoading() when loading != null:
        return loading();
      case AddTickerError() when error != null:
        return error();
      case AddTickerSuccess() when success != null:
        return success();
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
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() error,
    required TResult Function() success,
  }) {
    final _that = this;
    switch (_that) {
      case AddTickerInitial():
        return initial();
      case AddTickerLoading():
        return loading();
      case AddTickerError():
        return error();
      case AddTickerSuccess():
        return success();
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
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? error,
    TResult? Function()? success,
  }) {
    final _that = this;
    switch (_that) {
      case AddTickerInitial() when initial != null:
        return initial();
      case AddTickerLoading() when loading != null:
        return loading();
      case AddTickerError() when error != null:
        return error();
      case AddTickerSuccess() when success != null:
        return success();
      case _:
        return null;
    }
  }
}

/// @nodoc

class AddTickerInitial extends AddTickerState {
  const AddTickerInitial() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AddTickerInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AddTickerState.initial()';
  }
}

/// @nodoc

class AddTickerLoading extends AddTickerState {
  const AddTickerLoading() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AddTickerLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AddTickerState.loading()';
  }
}

/// @nodoc

class AddTickerError extends AddTickerState {
  const AddTickerError() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AddTickerError);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AddTickerState.error()';
  }
}

/// @nodoc

class AddTickerSuccess extends AddTickerState {
  const AddTickerSuccess() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AddTickerSuccess);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AddTickerState.success()';
  }
}

// dart format on
