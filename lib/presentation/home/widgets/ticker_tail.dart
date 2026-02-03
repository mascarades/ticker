import 'dart:math';

import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:custom_library/domain/entities/ticker/ticker_entity.dart';
import 'package:custom_library/presentation/home/widgets/ticker_action_bottom_sheet.dart';
import 'package:custom_library/presentation/widgets/custom_inkwell.dart';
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
    required this.emoji,
    required this.onTap,
    required this.onViewTicker,
    required this.onEditTicker,
    required this.onDeleteTicker,
    super.key,
  });

  factory TickerTail.fromTicker({
    required TickerEntity ticker,
    required VoidCallback onTap,
    required VoidCallback onStartTap,
    required VoidCallback onViewTicker,
    required VoidCallback onEditTicker,
    required VoidCallback onDeleteTicker,
  }) {
    return TickerTail(
      onTap: onTap,
      title: ticker.name,
      description: ticker.description ?? '',
      onStartTap: onStartTap,
      tickerColor: ticker.tickerColor ?? Colors.transparent,
      emoji: ticker.emoji,
      onViewTicker: onViewTicker,
      onEditTicker: onEditTicker,
      onDeleteTicker: onDeleteTicker,
    );
  }

  final String title;
  final String description;
  final VoidCallback onStartTap;
  final Color tickerColor;
  final String? emoji;

  final VoidCallback onTap;
  final VoidCallback onViewTicker;
  final VoidCallback onEditTicker;
  final VoidCallback onDeleteTicker;

  @override
  Widget build(BuildContext context) {
    return CustomInkwell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 8.r, horizontal: 16.r),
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
                emoji ?? title.substring(0, 1).toUpperCase(),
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
                onPressed: () => TickerActionBottomSheet.show(
                  context: context,
                  onViewTicker: onViewTicker,
                  onEditTicker: onEditTicker,
                  onDeleteTicker: onDeleteTicker,
                ),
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
      ),
    );
  }
}
