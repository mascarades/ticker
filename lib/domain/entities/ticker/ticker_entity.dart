import 'package:collection/collection.dart';
import 'package:custom_library/domain/entities/ticker/ticker_info.dart';

class TickerEntity extends TickerInfo {
  const TickerEntity({
    required super.id,
    required super.name,
    required super.executions,
    required super.description,
    required super.emoji,
    required super.tickerColor,
    required this.duration,
  });

  final Duration duration;
}

extension TickerEntityExtension on TickerEntity {
  DateTime? get endOfActiveTicker {
    return executions.lastOrNull?.endedAt;
  }

  bool get isActive {
    if (executions.isEmpty) return false;
    final now = DateTime.now();
    return endOfActiveTicker!.isAfter(now);
  }
}
