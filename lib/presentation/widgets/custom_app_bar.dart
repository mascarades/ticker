import 'package:auto_route/auto_route.dart';
import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:custom_library/resources/resources.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    required this.titleText,
    this.hasBackButton = true,
    super.key,
  });

  final String titleText;
  final bool hasBackButton;

  Widget _buildBackButton(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.r),
      child: IconButton(
        style: IconButton.styleFrom(
          highlightColor: context.colors.mainTone400,
          shape: const CircleBorder(),
          padding: EdgeInsets.all(0),
          elevation: 0,
        ),
        color: context.colors.mainTone400,
        onPressed: () => context.router.maybePop(),
        iconSize: 24.r,
        icon: SvgPicture.asset(
          Svgs.left,
          colorFilter: ColorFilter.mode(
            context.colors.primaryContent,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      titleSpacing: 0,
      centerTitle: false,
      title: Text(
        titleText,
        style: context.textStyles.subtitleL,
      ),
      leading: hasBackButton ? _buildBackButton(context) : null,
      leadingWidth: 56.r,
      automaticallyImplyLeading: false,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(78.h);
}
