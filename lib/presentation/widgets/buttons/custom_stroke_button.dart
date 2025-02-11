import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomStrokeButton extends StatelessWidget {
  const CustomStrokeButton({
    required this.onPressed,
    required this.child,
    super.key,
  });

  final Widget child;
  final VoidCallback? onPressed;

  factory CustomStrokeButton.text({
    required String text,
    required VoidCallback? onPressed,
  }) {
    return CustomStrokeButton(
      onPressed: onPressed,
      child: Text(text),
    );
  }

  WidgetStateProperty<Color> _getBackgroundColor(BuildContext context) {
    Color getColor(Set<WidgetState> states) {
      if (states.contains(WidgetState.disabled)) {
        return context.colors.mainTone300;
      }

      return context.colors.primaryBg;
    }

    return WidgetStateProperty.resolveWith(getColor);
  }

  WidgetStateProperty<Color> _getForegroundColor(BuildContext context) {
    Color getColor(Set<WidgetState> states) {
      if (states.contains(WidgetState.disabled)) {
        return context.colors.mainTone600;
      }

      return context.colors.primaryContent;
    }

    return WidgetStateProperty.resolveWith(getColor);
  }

  WidgetStateProperty<BorderSide> _getBorderSide(BuildContext context) {
    BorderSide getBorder(Set<WidgetState> states) {
      if (states.contains(WidgetState.disabled)) {
        return BorderSide.none;
      }

      return BorderSide(
        color: context.colors.primaryContent,
        width: 2.r,
      );
    }

    return WidgetStateProperty.resolveWith(getBorder);
  }

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: ButtonStyle(
        backgroundColor: _getBackgroundColor(context),
        foregroundColor: _getForegroundColor(context),
        side: _getBorderSide(context),
        textStyle: WidgetStatePropertyAll(context.textStyles.buttonM),
        fixedSize: WidgetStateProperty.all<Size>(const Size(double.infinity, 67)),
      ),
      child: child,
    );
  }
}
