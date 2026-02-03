import 'dart:async';

import 'package:collection/collection.dart';
import 'package:custom_library/domain/entities/ticker/ticker_entity.dart';
import 'package:custom_library/domain/repositories/ticker_repositpry.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._tickerRepository) : super(HomeState.loading()) {
    _tickerRepository.tickersStream.listen(_handelTickers);
  }

  final TickerRepository _tickerRepository;

  // Future<void> init() async {
  //   final tickerResult = await _tickerRepository.getTickers();
  //   tickerResult.fold(
  //     (failure) => emit(HomeState.error()),
  //     (tickets) => emit(HomeState.success(tickets)),
  //   );
  // }

  Future<void> deleteTicker(String id) async {
    final tickerResult = await _tickerRepository.deleteTicker(id);
    tickerResult.fold(
      () {},
      (failure) => emit(HomeState.error()),
    );
  }

  Future<void> startTickerExecution(TickerEntity ticker) async {
    emit(HomeState.loading());
    final result = await _tickerRepository.startTickerExecution(
      ticker: ticker,
      startedAt: DateTime.now(),
    );

    result.fold(
      () {},
      (failure) => emit(HomeState.error()),
    );
  }

  void _handelTickers(List<TickerEntity> tickers) {
    final activeTicker = tickers.firstWhereOrNull((ticker) => ticker.isActive);
    if (activeTicker != null) {
      emit(HomeState.activeTicker(activeTicker));
    } else {
      emit(HomeState.success(tickers));
    }
  }
}
