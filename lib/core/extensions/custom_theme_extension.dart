import 'package:custom_library/core/theme/theme.dart';
import 'package:flutter/material.dart';

extension CustomThemeExtension on BuildContext {
  CustomColorTheme get colors => Theme.of(this).extension<CustomColorTheme>()!;
  CustomTextTheme get textStyles => Theme.of(this).extension<CustomTextTheme>()!;
}
