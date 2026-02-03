import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:custom_library/domain/entities/ticker/ticker_entity.dart';
import 'package:flutter/material.dart';

@RoutePage()
class ActiveTickerPage extends StatefulWidget {
  const ActiveTickerPage({
    required this.entity,
    super.key,
  });

  final TickerEntity entity;

  @override
  State<ActiveTickerPage> createState() => _ActiveTickerPageState();
}

class _ActiveTickerPageState extends State<ActiveTickerPage> {
  late final Timer? _timer;

  DateTime get _currentTime => DateTime.now();

  DateTime? get _endTime => widget.entity.executions.lastOrNull?.endedAt;
  // DateTime? get _endTime => widget.entity.duration;

  String get _formattedTime {
    final endTime = _endTime ?? DateTime.now();
    final duration = _currentTime.difference(endTime);
    final hours = duration.inHours.toString().padLeft(2, '0');
    final minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer(
      Duration(seconds: 1),
      () {
        if (mounted) {
          setState(() {});
        }
        _startTimer();
      },
    );
  }

  @override
  void dispose() {
    super.dispose();

    _timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.entity.name),
      ),
      body: Column(
        children: [
          Center(
            child: Text('Active Ticker Page'),
          ),
          SizedBox(height: 20),
          Text(
            'Ticker Name: ${widget.entity.name}',
            style: TextStyle(fontSize: 24),
          ),
          SizedBox(height: 10),
          Text(
            'Ticker Description: ${widget.entity.description ?? 'No description'}',
            style: TextStyle(fontSize: 18),
          ),
          SizedBox(height: 20),
          Text(
            'Time Elapsed: $_formattedTime',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
