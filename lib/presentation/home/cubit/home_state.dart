import 'package:custom_library/domain/entities/ticker/ticker_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_state.freezed.dart';

@Freezed(when: FreezedWhenOptions())
sealed class HomeState with _$HomeState {
  const HomeState._();
  const factory HomeState.loading() = HomeLoading;
  const factory HomeState.error() = HomeError;
  const factory HomeState.success(final List<TickerEntity> tickets) = HomeSuccess;
  const factory HomeState.activeTicker(final TickerEntity activeTicker) = HomeActiveTicker;
}
