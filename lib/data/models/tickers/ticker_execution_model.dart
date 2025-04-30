import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:custom_library/domain/entities/ticker/ticker_execution_entity.dart';

class TickerExecutionModel extends TickerExecutionEntity {
  TickerExecutionModel({
    required Timestamp startedAt,
    required Timestamp endedAt,
  }) : super(
          startedAt: startedAt.toDate(),
          endedAt: endedAt.toDate(),
        );
}
