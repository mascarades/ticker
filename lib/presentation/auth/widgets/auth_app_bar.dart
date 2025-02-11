import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AuthAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AuthAppBar({
    required this.title,
    required this.isScrolled,
    super.key,
  });

  final String title;
  final bool isScrolled;

  Widget _buildAction(BuildContext context, bool isActive) {
    return Container(
      height: 8.r,
      width: 8.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? context.colors.primaryContent : context.colors.mainTone500,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(top: 21.h),
        child: Row(
          children: [
            SizedBox(width: 24.w),
            Expanded(
              child: Text(
                'Welcome',
                style: context.textStyles.h1.copyWith(
                  color: context.colors.primaryContent,
                ),
              ),
            ),
            _buildAction(context, !isScrolled),
            SizedBox(width: 8.w),
            _buildAction(context, isScrolled),
            SizedBox(width: 24.w),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + 40);
}
