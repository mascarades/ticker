import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OauthButton extends StatelessWidget {
  const OauthButton({
    required void Function() onPressed,
    required String iconAsset,
    required Color backgroundColor,
    super.key,
  })  : _onPressed = onPressed,
        _iconAsset = iconAsset,
        _backgroundColor = backgroundColor;

  final VoidCallback _onPressed;
  final String _iconAsset;
  final Color _backgroundColor;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: _onPressed,
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(
          _backgroundColor,
        ),
        minimumSize: WidgetStatePropertyAll(
          Size.fromHeight(
            70.h,
          ),
        ),
      ),
      icon: SvgPicture.asset(
        _iconAsset,
        colorFilter: ColorFilter.mode(
          context.colors.primaryBg,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}
