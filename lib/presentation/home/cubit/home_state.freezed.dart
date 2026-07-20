// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HomeState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is HomeState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'HomeState()';
  }
}

/// @nodoc
class $HomeStateCopyWith<$Res> {
  $HomeStateCopyWith(HomeState _, $Res Function(HomeState) __);
}

/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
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
    TResult Function(HomeLoading value)? loading,
    TResult Function(HomeError value)? error,
    TResult Function(HomeSuccess value)? success,
    TResult Function(HomeActiveTicker value)? activeTicker,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case HomeLoading() when loading != null:
        return loading(_that);
      case HomeError() when error != null:
        return error(_that);
      case HomeSuccess() when success != null:
        return success(_that);
      case HomeActiveTicker() when activeTicker != null:
        return activeTicker(_that);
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
    required TResult Function(HomeLoading value) loading,
    required TResult Function(HomeError value) error,
    required TResult Function(HomeSuccess value) success,
    required TResult Function(HomeActiveTicker value) activeTicker,
  }) {
    final _that = this;
    switch (_that) {
      case HomeLoading():
        return loading(_that);
      case HomeError():
        return error(_that);
      case HomeSuccess():
        return success(_that);
      case HomeActiveTicker():
        return activeTicker(_that);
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
    TResult? Function(HomeLoading value)? loading,
    TResult? Function(HomeError value)? error,
    TResult? Function(HomeSuccess value)? success,
    TResult? Function(HomeActiveTicker value)? activeTicker,
  }) {
    final _that = this;
    switch (_that) {
      case HomeLoading() when loading != null:
        return loading(_that);
      case HomeError() when error != null:
        return error(_that);
      case HomeSuccess() when success != null:
        return success(_that);
      case HomeActiveTicker() when activeTicker != null:
        return activeTicker(_that);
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
    TResult Function(List<TickerEntity> tickets)? success,
    TResult Function(TickerEntity activeTicker)? activeTicker,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case HomeLoading() when loading != null:
        return loading();
      case HomeError() when error != null:
        return error();
      case HomeSuccess() when success != null:
        return success(_that.tickets);
      case HomeActiveTicker() when activeTicker != null:
        return activeTicker(_that.activeTicker);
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
    required TResult Function(List<TickerEntity> tickets) success,
    required TResult Function(TickerEntity activeTicker) activeTicker,
  }) {
    final _that = this;
    switch (_that) {
      case HomeLoading():
        return loading();
      case HomeError():
        return error();
      case HomeSuccess():
        return success(_that.tickets);
      case HomeActiveTicker():
        return activeTicker(_that.activeTicker);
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
    TResult? Function(List<TickerEntity> tickets)? success,
    TResult? Function(TickerEntity activeTicker)? activeTicker,
  }) {
    final _that = this;
    switch (_that) {
      case HomeLoading() when loading != null:
        return loading();
      case HomeError() when error != null:
        return error();
      case HomeSuccess() when success != null:
        return success(_that.tickets);
      case HomeActiveTicker() when activeTicker != null:
        return activeTicker(_that.activeTicker);
      case _:
        return null;
    }
  }
}

/// @nodoc

class HomeLoading extends HomeState {
  const HomeLoading() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is HomeLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'HomeState.loading()';
  }
}

/// @nodoc

class HomeError extends HomeState {
  const HomeError() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is HomeError);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'HomeState.error()';
  }
}

/// @nodoc

class HomeSuccess extends HomeState {
  const HomeSuccess(final List<TickerEntity> tickets)
      : _tickets = tickets,
        super._();

  final List<TickerEntity> _tickets;
  List<TickerEntity> get tickets {
    if (_tickets is EqualUnmodifiableListView) return _tickets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tickets);
  }

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HomeSuccessCopyWith<HomeSuccess> get copyWith =>
      _$HomeSuccessCopyWithImpl<HomeSuccess>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HomeSuccess &&
            const DeepCollectionEquality().equals(other._tickets, _tickets));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_tickets));

  @override
  String toString() {
    return 'HomeState.success(tickets: $tickets)';
  }
}

/// @nodoc
abstract mixin class $HomeSuccessCopyWith<$Res>
    implements $HomeStateCopyWith<$Res> {
  factory $HomeSuccessCopyWith(
          HomeSuccess value, $Res Function(HomeSuccess) _then) =
      _$HomeSuccessCopyWithImpl;
  @useResult
  $Res call({List<TickerEntity> tickets});
}

/// @nodoc
class _$HomeSuccessCopyWithImpl<$Res> implements $HomeSuccessCopyWith<$Res> {
  _$HomeSuccessCopyWithImpl(this._self, this._then);

  final HomeSuccess _self;
  final $Res Function(HomeSuccess) _then;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? tickets = null,
  }) {
    return _then(HomeSuccess(
      null == tickets
          ? _self._tickets
          : tickets // ignore: cast_nullable_to_non_nullable
              as List<TickerEntity>,
    ));
  }
}

/// @nodoc

class HomeActiveTicker extends HomeState {
  const HomeActiveTicker(this.activeTicker) : super._();

  final TickerEntity activeTicker;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HomeActiveTickerCopyWith<HomeActiveTicker> get copyWith =>
      _$HomeActiveTickerCopyWithImpl<HomeActiveTicker>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HomeActiveTicker &&
            (identical(other.activeTicker, activeTicker) ||
                other.activeTicker == activeTicker));
  }

  @override
  int get hashCode => Object.hash(runtimeType, activeTicker);

  @override
  String toString() {
    return 'HomeState.activeTicker(activeTicker: $activeTicker)';
  }
}

/// @nodoc
abstract mixin class $HomeActiveTickerCopyWith<$Res>
    implements $HomeStateCopyWith<$Res> {
  factory $HomeActiveTickerCopyWith(
          HomeActiveTicker value, $Res Function(HomeActiveTicker) _then) =
      _$HomeActiveTickerCopyWithImpl;
  @useResult
  $Res call({TickerEntity activeTicker});
}

/// @nodoc
class _$HomeActiveTickerCopyWithImpl<$Res>
    implements $HomeActiveTickerCopyWith<$Res> {
  _$HomeActiveTickerCopyWithImpl(this._self, this._then);

  final HomeActiveTicker _self;
  final $Res Function(HomeActiveTicker) _then;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? activeTicker = null,
  }) {
    return _then(HomeActiveTicker(
      null == activeTicker
          ? _self.activeTicker
          : activeTicker // ignore: cast_nullable_to_non_nullable
              as TickerEntity,
    ));
  }
}

// dart format on
