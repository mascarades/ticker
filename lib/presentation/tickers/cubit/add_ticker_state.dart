import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_ticker_state.freezed.dart';

@freezed
sealed class AddTickerState with _$AddTickerState {
  const AddTickerState._();
  const factory AddTickerState.initial() = AddTickerInitial;
  const factory AddTickerState.loading() = AddTickerLoading;
  const factory AddTickerState.error() = AddTickerError;
  const factory AddTickerState.success() = AddTickerSuccess;
}
