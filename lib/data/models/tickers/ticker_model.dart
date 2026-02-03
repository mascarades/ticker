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

  factory TickerModel.fromEntity(TickerEntity entity) {
    return TickerModel(
      id: entity.id,
      name: entity.name,
      executions: entity.executions,
      duration: entity.duration,
      description: entity.description,
      emoji: entity.emoji,
      tickerColor: entity.tickerColor,
    );
  }
}
