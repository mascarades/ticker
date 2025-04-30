import 'package:custom_library/domain/entities/ticker/ticker_entity.dart';

class TickerModel extends TickerEntity {
  TickerModel({
    required super.id,
    required super.name,
    required super.executions,
    required super.duration,
    required super.description,
    required super.emoji,
    required super.tickerColor,
  });
}
