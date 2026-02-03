import 'dart:async';
import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:custom_library/core/errors/exeptions.dart';
import 'package:custom_library/data/models/tickers/ticker_execution_model.dart';
import 'package:custom_library/data/models/tickers/ticker_model.dart';
import 'package:custom_library/data/models/tickers/ticker_template_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class TickerFireDataSource {
  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  TickerFireDataSource(
    this._db,
    this._auth,
  );

  List<TickerModel> _cachedTickers = [];

  List<TickerModel> get tickers => _cachedTickers;

  Stream<List<TickerModel>> get tickerStream => _userReference.collection('tickers').snapshots().transform(
        StreamTransformer.fromHandlers(
          handleData: _tickerHandle,
        ),
      );

  Future<void> startTickerExecution({
    required TickerModel ticker,
    required DateTime startedAt,
  }) async {
    final executionData = {
      'startedAt': Timestamp.fromDate(startedAt),
      'endedAt': Timestamp.fromDate(startedAt.add(ticker.duration)),
    };

    await _userReference.collection('tickers').doc(ticker.id).collection('executions').add(executionData);
  }

  Future<void> updateTicker({
    required String tickerId,
    required TickerTemplateModel ticker,
  }) async {
    final tickerData = {
      'title': ticker.title,
      'emoji': ticker.emoji,
      'description': ticker.description,
      'color': ticker.tickerColor?.toARGB32(),
      'duration': ticker.duration.inSeconds,
    };
    await _userReference.collection('tickers').doc(tickerId).update(tickerData);
  }

  Future<void> deleteTicker(String tickerId) {
    return _userReference.collection('tickers').doc(tickerId).delete();
  }

  Future<void> addTicker({required TickerTemplateModel ticker}) {
    final tickerData = {
      'title': ticker.title,
      'emoji': ticker.emoji,
      'description': ticker.description,
      'color': ticker.tickerColor?.toARGB32(),
      'duration': ticker.duration.inSeconds,
    };
    return _userReference.collection('tickers').add(tickerData);
  }

  Future<List<TickerModel>> getTickers() async {
    final query = await _userReference.collection('tickers').get();

    final tickers = await _getTickersFormSnapshot(query);

    _cachedTickers = tickers;
    return tickers;
  }

  DocumentReference get _userReference {
    final userId = _auth.currentUser?.uid;

    if (userId == null) {
      throw UnauthorizedException();
    }

    return _db.collection('users').doc(userId);
  }

  Future<void> _tickerHandle(
    QuerySnapshot<Map<String, dynamic>>? tickersSnapshot,
    EventSink<List<TickerModel>?> userSink,
  ) async {
    if (tickersSnapshot == null) {
      userSink.add(null);
      return;
    }

    final tickers = await _getTickersFormSnapshot(tickersSnapshot);
    _cachedTickers = tickers;
    userSink.add(tickers);
  }

  Future<List<TickerModel>> _getTickersFormSnapshot(
    QuerySnapshot<Map<String, dynamic>> tickersSnapshot,
  ) async {
    final tickers = <TickerModel>[];

    for (final doc in tickersSnapshot.docs) {
      final data = doc.data();
      final collections = await doc.reference.collection('executions').get();

      final executions = collections.docs.map((doc) {
        final data = doc.data();
        return TickerExecutionModel(
          startedAt: data['startedAt'],
          endedAt: data['endedAt'],
        );
      }).toList();

      tickers.add(
        TickerModel(
          id: doc.id,
          name: data['title'],
          executions: executions,
          emoji: data['emoji'],
          tickerColor: data['color'] != null ? Color(data['color']) : null,
          description: data['description'],
          duration: Duration(
            seconds: data['duration'],
          ),
        ),
      );
    }

    return tickers;
  }
}
