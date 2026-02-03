import 'package:custom_library/core/errors/failure.dart';
import 'package:custom_library/data/data_sources/ticker_fire_data_source.dart';
import 'package:custom_library/data/models/tickers/ticker_model.dart';
import 'package:custom_library/data/models/tickers/ticker_template_model.dart';
import 'package:custom_library/domain/entities/ticker/ticker_entity.dart';
import 'package:custom_library/domain/entities/ticker/ticker_info.dart';
import 'package:custom_library/domain/entities/ticker/ticker_template_entity.dart';
import 'package:custom_library/domain/repositories/ticker_repositpry.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: TickerRepository)
class TickerRepositoryImpl extends TickerRepository {
  TickerRepositoryImpl(this._dataSource);

  final TickerFireDataSource _dataSource;

  @override
  Future<Option<Failure>> addTicker(TickerTemplateEntity ticker) async {
    try {
      await _dataSource.addTicker(ticker: TickerTemplateModel.fromEntity(ticker));
      return Option.none();
    } catch (error) {
      return Option.of(NetworkFailure(error: error.toString()));
    }
  }

  @override
  Future<Option<Failure>> deleteTicker(String tickerId) async {
    try {
      await _dataSource.deleteTicker(tickerId);
      return Option.none();
    } catch (error) {
      return Option.of(NetworkFailure(error: error.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TickerEntity>>> getTickers() async {
    try {
      final tickers = await _dataSource.getTickers();
      return Right(tickers);
    } catch (error) {
      return Left(NetworkFailure(error: error.toString()));
    }
  }

  @override
  Future<Option<Failure>> updateTicker(TickerInfo ticker) {
    // TODO: implement updateTicker
    throw UnimplementedError();
  }

  @override
  Future<Option<Failure>> startTickerExecution({required TickerEntity ticker, required DateTime startedAt}) async {
    try {
      await _dataSource.startTickerExecution(
        ticker: TickerModel.fromEntity(ticker),
        startedAt: startedAt,
      );
      return Option.none();
    } catch (error) {
      return Option.of(NetworkFailure(error: error.toString()));
    }
  }

  @override
  List<TickerEntity> get tickers => _dataSource.tickers;

  @override
  Stream<List<TickerEntity>> get tickersStream => _dataSource.tickerStream;
}
