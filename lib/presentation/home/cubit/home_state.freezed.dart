// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$HomeState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function() error,
    required TResult Function(List<TickerEntity> tickets) success,
    required TResult Function(TickerEntity activeTicker) activeTicker,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function()? error,
    TResult? Function(List<TickerEntity> tickets)? success,
    TResult? Function(TickerEntity activeTicker)? activeTicker,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function()? error,
    TResult Function(List<TickerEntity> tickets)? success,
    TResult Function(TickerEntity activeTicker)? activeTicker,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(HomeLoading value) loading,
    required TResult Function(HomeError value) error,
    required TResult Function(HomeSuccess value) success,
    required TResult Function(HomeActiveTicker value) activeTicker,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HomeLoading value)? loading,
    TResult? Function(HomeError value)? error,
    TResult? Function(HomeSuccess value)? success,
    TResult? Function(HomeActiveTicker value)? activeTicker,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HomeLoading value)? loading,
    TResult Function(HomeError value)? error,
    TResult Function(HomeSuccess value)? success,
    TResult Function(HomeActiveTicker value)? activeTicker,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeStateCopyWith<$Res> {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) then) =
      _$HomeStateCopyWithImpl<$Res, HomeState>;
}

/// @nodoc
class _$HomeStateCopyWithImpl<$Res, $Val extends HomeState>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$HomeLoadingImplCopyWith<$Res> {
  factory _$$HomeLoadingImplCopyWith(
          _$HomeLoadingImpl value, $Res Function(_$HomeLoadingImpl) then) =
      __$$HomeLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$HomeLoadingImplCopyWithImpl<$Res>
    extends _$HomeStateCopyWithImpl<$Res, _$HomeLoadingImpl>
    implements _$$HomeLoadingImplCopyWith<$Res> {
  __$$HomeLoadingImplCopyWithImpl(
      _$HomeLoadingImpl _value, $Res Function(_$HomeLoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$HomeLoadingImpl extends HomeLoading {
  const _$HomeLoadingImpl() : super._();

  @override
  String toString() {
    return 'HomeState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$HomeLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function() error,
    required TResult Function(List<TickerEntity> tickets) success,
    required TResult Function(TickerEntity activeTicker) activeTicker,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function()? error,
    TResult? Function(List<TickerEntity> tickets)? success,
    TResult? Function(TickerEntity activeTicker)? activeTicker,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function()? error,
    TResult Function(List<TickerEntity> tickets)? success,
    TResult Function(TickerEntity activeTicker)? activeTicker,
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
    required TResult Function(HomeLoading value) loading,
    required TResult Function(HomeError value) error,
    required TResult Function(HomeSuccess value) success,
    required TResult Function(HomeActiveTicker value) activeTicker,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HomeLoading value)? loading,
    TResult? Function(HomeError value)? error,
    TResult? Function(HomeSuccess value)? success,
    TResult? Function(HomeActiveTicker value)? activeTicker,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HomeLoading value)? loading,
    TResult Function(HomeError value)? error,
    TResult Function(HomeSuccess value)? success,
    TResult Function(HomeActiveTicker value)? activeTicker,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class HomeLoading extends HomeState {
  const factory HomeLoading() = _$HomeLoadingImpl;
  const HomeLoading._() : super._();
}

/// @nodoc
abstract class _$$HomeErrorImplCopyWith<$Res> {
  factory _$$HomeErrorImplCopyWith(
          _$HomeErrorImpl value, $Res Function(_$HomeErrorImpl) then) =
      __$$HomeErrorImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$HomeErrorImplCopyWithImpl<$Res>
    extends _$HomeStateCopyWithImpl<$Res, _$HomeErrorImpl>
    implements _$$HomeErrorImplCopyWith<$Res> {
  __$$HomeErrorImplCopyWithImpl(
      _$HomeErrorImpl _value, $Res Function(_$HomeErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$HomeErrorImpl extends HomeError {
  const _$HomeErrorImpl() : super._();

  @override
  String toString() {
    return 'HomeState.error()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$HomeErrorImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function() error,
    required TResult Function(List<TickerEntity> tickets) success,
    required TResult Function(TickerEntity activeTicker) activeTicker,
  }) {
    return error();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function()? error,
    TResult? Function(List<TickerEntity> tickets)? success,
    TResult? Function(TickerEntity activeTicker)? activeTicker,
  }) {
    return error?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function()? error,
    TResult Function(List<TickerEntity> tickets)? success,
    TResult Function(TickerEntity activeTicker)? activeTicker,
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
    required TResult Function(HomeLoading value) loading,
    required TResult Function(HomeError value) error,
    required TResult Function(HomeSuccess value) success,
    required TResult Function(HomeActiveTicker value) activeTicker,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HomeLoading value)? loading,
    TResult? Function(HomeError value)? error,
    TResult? Function(HomeSuccess value)? success,
    TResult? Function(HomeActiveTicker value)? activeTicker,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HomeLoading value)? loading,
    TResult Function(HomeError value)? error,
    TResult Function(HomeSuccess value)? success,
    TResult Function(HomeActiveTicker value)? activeTicker,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class HomeError extends HomeState {
  const factory HomeError() = _$HomeErrorImpl;
  const HomeError._() : super._();
}

/// @nodoc
abstract class _$$HomeSuccessImplCopyWith<$Res> {
  factory _$$HomeSuccessImplCopyWith(
          _$HomeSuccessImpl value, $Res Function(_$HomeSuccessImpl) then) =
      __$$HomeSuccessImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<TickerEntity> tickets});
}

/// @nodoc
class __$$HomeSuccessImplCopyWithImpl<$Res>
    extends _$HomeStateCopyWithImpl<$Res, _$HomeSuccessImpl>
    implements _$$HomeSuccessImplCopyWith<$Res> {
  __$$HomeSuccessImplCopyWithImpl(
      _$HomeSuccessImpl _value, $Res Function(_$HomeSuccessImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tickets = null,
  }) {
    return _then(_$HomeSuccessImpl(
      null == tickets
          ? _value._tickets
          : tickets // ignore: cast_nullable_to_non_nullable
              as List<TickerEntity>,
    ));
  }
}

/// @nodoc

class _$HomeSuccessImpl extends HomeSuccess {
  const _$HomeSuccessImpl(final List<TickerEntity> tickets)
      : _tickets = tickets,
        super._();

  final List<TickerEntity> _tickets;
  @override
  List<TickerEntity> get tickets {
    if (_tickets is EqualUnmodifiableListView) return _tickets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tickets);
  }

  @override
  String toString() {
    return 'HomeState.success(tickets: $tickets)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeSuccessImpl &&
            const DeepCollectionEquality().equals(other._tickets, _tickets));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_tickets));

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeSuccessImplCopyWith<_$HomeSuccessImpl> get copyWith =>
      __$$HomeSuccessImplCopyWithImpl<_$HomeSuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function() error,
    required TResult Function(List<TickerEntity> tickets) success,
    required TResult Function(TickerEntity activeTicker) activeTicker,
  }) {
    return success(tickets);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function()? error,
    TResult? Function(List<TickerEntity> tickets)? success,
    TResult? Function(TickerEntity activeTicker)? activeTicker,
  }) {
    return success?.call(tickets);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function()? error,
    TResult Function(List<TickerEntity> tickets)? success,
    TResult Function(TickerEntity activeTicker)? activeTicker,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(tickets);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(HomeLoading value) loading,
    required TResult Function(HomeError value) error,
    required TResult Function(HomeSuccess value) success,
    required TResult Function(HomeActiveTicker value) activeTicker,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HomeLoading value)? loading,
    TResult? Function(HomeError value)? error,
    TResult? Function(HomeSuccess value)? success,
    TResult? Function(HomeActiveTicker value)? activeTicker,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HomeLoading value)? loading,
    TResult Function(HomeError value)? error,
    TResult Function(HomeSuccess value)? success,
    TResult Function(HomeActiveTicker value)? activeTicker,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class HomeSuccess extends HomeState {
  const factory HomeSuccess(final List<TickerEntity> tickets) =
      _$HomeSuccessImpl;
  const HomeSuccess._() : super._();

  List<TickerEntity> get tickets;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeSuccessImplCopyWith<_$HomeSuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$HomeActiveTickerImplCopyWith<$Res> {
  factory _$$HomeActiveTickerImplCopyWith(_$HomeActiveTickerImpl value,
          $Res Function(_$HomeActiveTickerImpl) then) =
      __$$HomeActiveTickerImplCopyWithImpl<$Res>;
  @useResult
  $Res call({TickerEntity activeTicker});
}

/// @nodoc
class __$$HomeActiveTickerImplCopyWithImpl<$Res>
    extends _$HomeStateCopyWithImpl<$Res, _$HomeActiveTickerImpl>
    implements _$$HomeActiveTickerImplCopyWith<$Res> {
  __$$HomeActiveTickerImplCopyWithImpl(_$HomeActiveTickerImpl _value,
      $Res Function(_$HomeActiveTickerImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activeTicker = null,
  }) {
    return _then(_$HomeActiveTickerImpl(
      null == activeTicker
          ? _value.activeTicker
          : activeTicker // ignore: cast_nullable_to_non_nullable
              as TickerEntity,
    ));
  }
}

/// @nodoc

class _$HomeActiveTickerImpl extends HomeActiveTicker {
  const _$HomeActiveTickerImpl(this.activeTicker) : super._();

  @override
  final TickerEntity activeTicker;

  @override
  String toString() {
    return 'HomeState.activeTicker(activeTicker: $activeTicker)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeActiveTickerImpl &&
            (identical(other.activeTicker, activeTicker) ||
                other.activeTicker == activeTicker));
  }

  @override
  int get hashCode => Object.hash(runtimeType, activeTicker);

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeActiveTickerImplCopyWith<_$HomeActiveTickerImpl> get copyWith =>
      __$$HomeActiveTickerImplCopyWithImpl<_$HomeActiveTickerImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function() error,
    required TResult Function(List<TickerEntity> tickets) success,
    required TResult Function(TickerEntity activeTicker) activeTicker,
  }) {
    return activeTicker(this.activeTicker);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loading,
    TResult? Function()? error,
    TResult? Function(List<TickerEntity> tickets)? success,
    TResult? Function(TickerEntity activeTicker)? activeTicker,
  }) {
    return activeTicker?.call(this.activeTicker);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function()? error,
    TResult Function(List<TickerEntity> tickets)? success,
    TResult Function(TickerEntity activeTicker)? activeTicker,
    required TResult orElse(),
  }) {
    if (activeTicker != null) {
      return activeTicker(this.activeTicker);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(HomeLoading value) loading,
    required TResult Function(HomeError value) error,
    required TResult Function(HomeSuccess value) success,
    required TResult Function(HomeActiveTicker value) activeTicker,
  }) {
    return activeTicker(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HomeLoading value)? loading,
    TResult? Function(HomeError value)? error,
    TResult? Function(HomeSuccess value)? success,
    TResult? Function(HomeActiveTicker value)? activeTicker,
  }) {
    return activeTicker?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HomeLoading value)? loading,
    TResult Function(HomeError value)? error,
    TResult Function(HomeSuccess value)? success,
    TResult Function(HomeActiveTicker value)? activeTicker,
    required TResult orElse(),
  }) {
    if (activeTicker != null) {
      return activeTicker(this);
    }
    return orElse();
  }
}

abstract class HomeActiveTicker extends HomeState {
  const factory HomeActiveTicker(final TickerEntity activeTicker) =
      _$HomeActiveTickerImpl;
  const HomeActiveTicker._() : super._();

  TickerEntity get activeTicker;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeActiveTickerImplCopyWith<_$HomeActiveTickerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
