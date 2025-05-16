import 'dart:ui';

class TickerTemplateEntity {
  final String title;
  final String? emoji;
  final String? description;
  final Color? tickerColor;
  final Duration duration;

  const TickerTemplateEntity({
    required this.title,
    required this.emoji,
    required this.duration,
    required this.tickerColor,
    required this.description,
  });
}
