import 'dart:math';

import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:custom_library/domain/entities/ticker/ticker_entity.dart';
import 'package:custom_library/resources/resources.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TickerTail extends StatelessWidget {
  const TickerTail({
    required this.title,
    required this.description,
    required this.onStartTap,
    required this.tickerColor,
    super.key,
  });

  factory TickerTail.fromTicker({
    required TickerEntity ticker,
    required VoidCallback onStartTap,
  }) {
    return TickerTail(
      title: ticker.name,
      description: ticker.description ?? '',
      onStartTap: onStartTap,
      tickerColor: ticker.tickerColor ?? Colors.transparent,
    );
  }

  final String title;
  final String description;
  final VoidCallback onStartTap;
  final Color tickerColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8.r),
      child: Row(
        children: [
          Container(
            height: 64.r,
            width: 64.r,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: tickerColor,
              shape: BoxShape.circle,
            ),
            child: Text(
              '😏',
              style: TextStyle(
                fontSize: 28.sp,
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: context.textStyles.bodyBoldL,
                ),
                Text(
                  description,
                  style: context.textStyles.captionM.copyWith(color: context.colors.mainTone900),
                ),
              ],
            ),
          ),
          SizedBox.square(
            dimension: 48.r,
            child: IconButton(
              style: IconButton.styleFrom(
                highlightColor: context.colors.mainTone400,
                shape: const CircleBorder(),
                padding: EdgeInsets.all(0),
                elevation: 0,
              ),
              color: context.colors.mainTone400,
              onPressed: () {},
              iconSize: 24.r,
              icon: Transform.rotate(
                angle: pi / 2,
                child: SvgPicture.asset(
                  Svgs.kebab,
                  colorFilter: ColorFilter.mode(
                    context.colors.primaryContent,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
