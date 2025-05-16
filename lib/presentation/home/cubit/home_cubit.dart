import 'dart:async';

import 'package:custom_library/domain/repositories/ticker_repositpry.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._tickerRepository) : super(HomeState.loading()) {
    // init();

    _tickerRepository.tickersStream.listen((tickers) {
      emit(HomeState.success(tickers));
    });
  }

  final TickerRepository _tickerRepository;

  Future<void> init() async {
    final tickerResult = await _tickerRepository.getTickers();
    tickerResult.fold(
      (failure) => emit(HomeState.error()),
      (tickets) => emit(HomeState.success(tickets)),
    );
  }

  Future<void> deleteTicker(String id) async {
    final tickerResult = await _tickerRepository.deleteTicker(id);
    tickerResult.fold(
      () {},
      (failure) => emit(HomeState.error()),
    );
  }
}
