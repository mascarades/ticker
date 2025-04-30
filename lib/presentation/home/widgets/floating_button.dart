import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:custom_library/resources/resources.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class FloatingButton extends StatelessWidget {
  const FloatingButton({
    required this.onPressed,
    super.key,
  });

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      backgroundColor: context.colors.mainTone400,
      shape: const CircleBorder(),
      highlightElevation: 0,
      elevation: 0,
      onPressed: onPressed,
      child: SizedBox.square(
        dimension: 28.r,
        child: SvgPicture.asset(
          Svgs.plus,
          colorFilter: ColorFilter.mode(
            context.colors.primaryBrand1,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
