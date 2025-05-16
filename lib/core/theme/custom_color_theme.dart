import 'package:flutter/material.dart';

class CustomColorTheme extends ThemeExtension<CustomColorTheme> {
  const CustomColorTheme({
    required this.primaryContent,
    required this.primaryBg,
    required this.primaryBrand1,
    required this.primaryBrand2,
    required this.systemError,
    required this.systemSuccess,
    required this.systemWarning,
    required this.mainTone900,
    required this.mainTone800,
    required this.mainTone700,
    required this.mainTone600,
    required this.mainTone500,
    required this.mainTone400,
    required this.mainTone300,
    required this.customDarkGray,
  });

  final Color primaryContent;
  final Color primaryBg;
  final Color primaryBrand1;
  final Color primaryBrand2;

  final Color systemError;
  final Color systemSuccess;
  final Color systemWarning;

  final Color mainTone900;
  final Color mainTone800;
  final Color mainTone700;
  final Color mainTone600;
  final Color mainTone500;
  final Color mainTone400;
  final Color mainTone300;

  /// Light Color Theme: Color(0xFF3C3C3C)
  final Color customDarkGray;

  static const CustomColorTheme lightColorTheme = CustomColorTheme(
    primaryContent: Color(0xFF090909),
    primaryBg: Color(0xFFFFFFFF),
    primaryBrand1: Color(0xFF717BEB),
    primaryBrand2: Color(0xFF5561E7),
    systemError: Color(0xFFEE152F),
    systemSuccess: Color(0xFF3AC15F),
    systemWarning: Color(0xFFF3C51F),
    mainTone900: Color(0xFF858585),
    mainTone800: Color(0xFF9E9E9E),
    mainTone700: Color(0xFFB8B8B8),
    mainTone600: Color(0xFFD1D1D1),
    mainTone500: Color(0xFFEBEBEB),
    mainTone400: Color(0xFFF5F5F5),
    mainTone300: Color(0xFFFAFAFA),
    customDarkGray: Color(0xFF3C3C3C),
  );

  @override
  ThemeExtension<CustomColorTheme> copyWith({
    Color? primaryContent,
    Color? primaryBg,
    Color? primaryBrand1,
    Color? primaryBrand2,
    Color? systemError,
    Color? systemSuccess,
    Color? systemWarning,
    Color? mainTone900,
    Color? mainTone800,
    Color? mainTone700,
    Color? mainTone600,
    Color? mainTone500,
    Color? mainTone400,
    Color? mainTone300,
    Color? customDarkGray,
  }) {
    return CustomColorTheme(
      primaryContent: primaryContent ?? this.primaryContent,
      primaryBg: primaryBg ?? this.primaryBg,
      primaryBrand1: primaryBrand1 ?? this.primaryBrand1,
      primaryBrand2: primaryBrand2 ?? this.primaryBrand2,
      systemError: systemError ?? this.systemError,
      systemSuccess: systemSuccess ?? this.systemSuccess,
      systemWarning: systemWarning ?? this.systemWarning,
      mainTone900: mainTone900 ?? this.mainTone900,
      mainTone800: mainTone800 ?? this.mainTone800,
      mainTone700: mainTone700 ?? this.mainTone700,
      mainTone600: mainTone600 ?? this.mainTone600,
      mainTone500: mainTone500 ?? this.mainTone500,
      mainTone400: mainTone400 ?? this.mainTone400,
      mainTone300: mainTone300 ?? this.mainTone300,
      customDarkGray: customDarkGray ?? this.customDarkGray,
    );
  }

  @override
  ThemeExtension<CustomColorTheme> lerp(
    covariant ThemeExtension<CustomColorTheme>? other,
    double t,
  ) {
    if (other is! CustomColorTheme) {
      return this;
    }

    return CustomColorTheme(
      primaryContent: Color.lerp(primaryContent, other.primaryContent, t)!,
      primaryBg: Color.lerp(primaryBg, other.primaryBg, t)!,
      primaryBrand1: Color.lerp(primaryBrand1, other.primaryBrand1, t)!,
      primaryBrand2: Color.lerp(primaryBrand2, other.primaryBrand2, t)!,
      systemError: Color.lerp(systemError, other.systemError, t)!,
      systemSuccess: Color.lerp(systemSuccess, other.systemSuccess, t)!,
      systemWarning: Color.lerp(systemWarning, other.systemWarning, t)!,
      mainTone900: Color.lerp(mainTone900, other.mainTone900, t)!,
      mainTone800: Color.lerp(mainTone800, other.mainTone800, t)!,
      mainTone700: Color.lerp(mainTone700, other.mainTone700, t)!,
      mainTone600: Color.lerp(mainTone600, other.mainTone600, t)!,
      mainTone500: Color.lerp(mainTone500, other.mainTone500, t)!,
      mainTone400: Color.lerp(mainTone400, other.mainTone400, t)!,
      mainTone300: Color.lerp(mainTone300, other.mainTone300, t)!,
      customDarkGray: Color.lerp(customDarkGray, other.customDarkGray, t)!,
    );
  }
}
