import 'package:custom_library/core/errors/failure.dart';
import 'package:custom_library/domain/entities/ticker/ticker_entity.dart';
import 'package:custom_library/domain/entities/ticker/ticker_template_entity.dart';
import 'package:fpdart/fpdart.dart';

abstract class TickerRepository {
  Future<Either<Failure, List<TickerEntity>>> getTickers();
  Future<Option<Failure>> addTicker(TickerTemplateEntity ticker);
  Future<Option<Failure>> updateTicker(TickerEntity ticker);
  Future<Option<Failure>> deleteTicker(String tickerId);

  Stream<List<TickerEntity>> get tickersStream;
  List<TickerEntity> get tickers;
}
