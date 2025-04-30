import 'package:custom_library/core/theme/custom_color_theme.dart';
import 'package:custom_library/core/theme/custom_text_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppTheme {
  static const CustomColorTheme _lightColorTheme = CustomColorTheme.lightColorTheme;

  static ThemeData get customLightAppTheme => ThemeData(
        scaffoldBackgroundColor: _lightColorTheme.primaryBg,
        appBarTheme: AppBarTheme(
          backgroundColor: _lightColorTheme.primaryBg,
          surfaceTintColor: _lightColorTheme.primaryBg,
        ),
        iconTheme: IconThemeData(
          color: _lightColorTheme.primaryBg,
          size: 24.r,
        ),
        progressIndicatorTheme: ProgressIndicatorThemeData(
          color: _lightColorTheme.primaryBrand1,
          strokeWidth: 3,
        ),
        extensions: [
          _lightColorTheme,
          CustomTextTheme.lightTextTheme,
        ],
      );
}
