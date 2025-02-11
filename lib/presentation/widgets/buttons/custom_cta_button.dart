import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:custom_library/presentation/widgets/buttons/buttons.dart';
import 'package:flutter/material.dart';

class CustomCtaButton extends CustomElevatedButtonBase {
  const CustomCtaButton({
    required super.child,
    required super.onPressed,
    super.isLoading,
    super.key,
  });

  CustomCtaButton.text({
    required String text,
    required super.onPressed,
    super.isLoading,
    super.key,
  }) : super(
          child: Text(text),
        );

  @override
  Color backgroundColor(BuildContext context) {
    return context.colors.primaryBrand1;
  }

  @override
  Color backgroundDisableColor(BuildContext context) {
    return context.colors.mainTone300;
  }

  @override
  Color backgroundPressedColor(BuildContext context) {
    return context.colors.primaryBrand2;
  }

  @override
  Color foregroundColor(BuildContext context) {
    return context.colors.primaryBg;
  }

  @override
  Color foregroundDisableColor(BuildContext context) {
    return context.colors.mainTone600;
  }

  @override
  Color foregroundPressedColor(BuildContext context) {
    return context.colors.primaryBg;
  }

  @override
  Color loadingColor(BuildContext context) {
    return context.colors.primaryBg;
  }
}
