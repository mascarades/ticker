import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:custom_library/resources/resources.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class TickerDurationPicker extends StatelessWidget {
  const TickerDurationPicker({
    required this.duration,
    required this.onTap,
    super.key,
  });

  final VoidCallback onTap;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 24.w,
          vertical: 18.h,
        ),
        decoration: BoxDecoration(
          color: context.colors.mainTone400,
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${duration.inHours.toString().padLeft(2, '0')}:${(duration.inMinutes % 60).toString().padLeft(2, '0')}:${(duration.inSeconds % 60).toString().padLeft(2, '0')}',
              style: context.textStyles.bodyBoldS,
            ),
            SvgPicture.asset(Svgs.down2),
          ],
        ),
      ),
    );
  }
}
