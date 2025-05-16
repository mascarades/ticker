import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomBottomSheetWrapper extends StatelessWidget {
  const CustomBottomSheetWrapper({
    required this.child,
    this.isExpanded = false,
    super.key,
  });

  final bool isExpanded;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final bottom = mediaQuery.viewPadding.bottom;

    Widget widget = Padding(
      padding: EdgeInsets.only(
        left: 16.r,
        right: 16.r,
        bottom: bottom + 16.r,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 8.r),
          Container(
            height: 5.r,
            width: 36.r,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2.5.r),
              color: context.colors.customDarkGray.withValues(alpha: 0.3),
            ),
          ),
          Flexible(child: child)
        ],
      ),
    );

    if (isExpanded) {
      widget = SizedBox(
        height: mediaQuery.size.height - mediaQuery.padding.top,
        child: widget,
      );
    }

    return widget;
  }
}
