import 'dart:ui';

import 'package:custom_library/domain/entities/ticker/ticker_execution_entity.dart';

abstract class TickerInfo {
  const TickerInfo({
    required this.id,
    required this.name,
    required this.executions,
    required this.emoji,
    required this.description,
    required this.tickerColor,
  });

  final String id;
  final String name;
  final String? emoji;
  final String? description;
  final Color? tickerColor;

  final List<TickerExecutionEntity> executions;
}
