import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

abstract class CustomElevatedButtonBase extends StatelessWidget {
  const CustomElevatedButtonBase({
    required VoidCallback? onPressed,
    required Widget child,
    bool isLoading = false,
    super.key,
  })  : _onPressed = onPressed,
        _isLoading = isLoading,
        _child = child;

  final VoidCallback? _onPressed;
  final bool _isLoading;
  final Widget _child;

  Color backgroundColor(BuildContext context);
  Color backgroundPressedColor(BuildContext context);
  Color backgroundDisableColor(BuildContext context);

  Color foregroundColor(BuildContext context);
  Color foregroundPressedColor(BuildContext context);
  Color foregroundDisableColor(BuildContext context);

  Color loadingColor(BuildContext context);

  WidgetStateProperty<Color> _getBackgroundColor(BuildContext context) {
    Color getColor(Set<WidgetState> states) {
      if (states.contains(WidgetState.disabled)) {
        return backgroundDisableColor(context);
      }

      if (states.contains(WidgetState.pressed)) {
        return backgroundPressedColor(context);
      }

      return backgroundColor(context);
    }

    return WidgetStateProperty.resolveWith(getColor);
  }

  WidgetStateProperty<Color> _getForegroundColor(BuildContext context) {
    Color getColor(Set<WidgetState> states) {
      if (states.contains(WidgetState.disabled)) {
        return context.colors.mainTone600;
      }

      if (states.contains(WidgetState.pressed)) {
        return context.colors.primaryBg;
      }

      return context.colors.primaryBg;
    }

    return WidgetStateProperty.resolveWith(getColor);
  }

  Widget _buildChild(BuildContext context) {
    if (_isLoading) {
      return CircularProgressIndicator(
        backgroundColor: loadingColor(context),
      );
    }

    return _child;
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: _onPressed,
      style: ButtonStyle(
        textStyle: WidgetStateProperty.all(context.textStyles.buttonM),
        backgroundColor: _getBackgroundColor(context),
        overlayColor: WidgetStateProperty.all<Color>(Colors.transparent),
        foregroundColor: _getForegroundColor(context),
        elevation: WidgetStateProperty.all<double>(0),
        fixedSize: WidgetStateProperty.all<Size>(Size(double.infinity, 67.r)),
      ),
      child: _buildChild(context),
    );
  }
}
