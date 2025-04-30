import 'package:custom_library/domain/entities/ticker/ticker_template_entity.dart';

class TickerTemplateModel extends TickerTemplateEntity {
  TickerTemplateModel({
    required super.title,
    required super.emoji,
    required super.duration,
    required super.tickerColor,
    required super.description,
  });

  factory TickerTemplateModel.fromEntity(TickerTemplateEntity entity) {
    return TickerTemplateModel(
      title: entity.title,
      emoji: entity.emoji,
      duration: entity.duration,
      tickerColor: entity.tickerColor,
      description: entity.description,
    );
  }
}
