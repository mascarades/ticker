import 'package:custom_library/domain/entities/ticker/ticker_info.dart';

class TickerEntity extends TickerInfo {
  const TickerEntity({
    required super.id,
    required super.name,
    required super.executions,
    required this.duration,
    required super.description,
    required super.emoji,
    required super.tickerColor,
  });

  final Duration duration;
}
