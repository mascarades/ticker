import 'package:custom_library/domain/entities/ticker/ticker_template_entity.dart';
import 'package:custom_library/domain/repositories/ticker_repositpry.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'add_ticker_state.dart';

@injectable
class AddTickerCubit extends Cubit<AddTickerState> {
  AddTickerCubit(this.tickerRepository) : super(AddTickerState.initial());

  final TickerRepository tickerRepository;

  Future<void> createTicker(TickerTemplateEntity ticker) async {
    emit(AddTickerState.loading());
    final result = await tickerRepository.addTicker(ticker);
    result.fold(
      () => emit(AddTickerState.success()),
      (failure) => emit(AddTickerState.error()),
    );
  }
}
