import 'package:custom_library/core/theme/custom_ligth_text_style.dart';
import 'package:flutter/material.dart';

class CustomTextTheme extends ThemeExtension<CustomTextTheme> {
  const CustomTextTheme({
    required this.h1,
    required this.h2,
    required this.h3,
    required this.subtitleL,
    required this.subtitleM,
    required this.subtitleS,
    required this.bodyL,
    required this.bodyM,
    required this.bodyS,
    required this.bodyBoldL,
    required this.bodyBoldM,
    required this.bodyBoldS,
    required this.buttonL,
    required this.buttonM,
    required this.buttonS,
    required this.captionL,
    required this.captionM,
    required this.captionS,
  });

  final TextStyle h1;
  final TextStyle h2;
  final TextStyle h3;

  final TextStyle subtitleL;
  final TextStyle subtitleM;
  final TextStyle subtitleS;

  final TextStyle bodyL;
  final TextStyle bodyM;
  final TextStyle bodyS;

  final TextStyle bodyBoldL;
  final TextStyle bodyBoldM;
  final TextStyle bodyBoldS;

  final TextStyle buttonL;
  final TextStyle buttonM;
  final TextStyle buttonS;

  final TextStyle captionL;
  final TextStyle captionM;
  final TextStyle captionS;

  static final lightTextTheme = CustomTextTheme(
    h1: CustomLightTextStyle.h1,
    h2: CustomLightTextStyle.h2,
    h3: CustomLightTextStyle.h3,
    subtitleL: CustomLightTextStyle.subtitleL,
    subtitleM: CustomLightTextStyle.subtitleM,
    subtitleS: CustomLightTextStyle.subtitleS,
    bodyL: CustomLightTextStyle.bodyL,
    bodyM: CustomLightTextStyle.bodyM,
    bodyS: CustomLightTextStyle.bodyS,
    bodyBoldL: CustomLightTextStyle.bodyBoldL,
    bodyBoldM: CustomLightTextStyle.bodyBoldM,
    bodyBoldS: CustomLightTextStyle.bodyBoldS,
    buttonL: CustomLightTextStyle.buttonL,
    buttonM: CustomLightTextStyle.buttonM,
    buttonS: CustomLightTextStyle.buttonS,
    captionL: CustomLightTextStyle.captionL,
    captionM: CustomLightTextStyle.captionM,
    captionS: CustomLightTextStyle.captionS,
  );

  @override
  ThemeExtension<CustomTextTheme> copyWith({
    TextStyle? h1,
    TextStyle? h2,
    TextStyle? h3,
    TextStyle? subtitleL,
    TextStyle? subtitleM,
    TextStyle? subtitleS,
    TextStyle? bodyL,
    TextStyle? bodyM,
    TextStyle? bodyS,
    TextStyle? bodyBoldL,
    TextStyle? bodyBoldM,
    TextStyle? bodyBoldS,
    TextStyle? buttonL,
    TextStyle? buttonM,
    TextStyle? buttonS,
    TextStyle? captionL,
    TextStyle? captionM,
    TextStyle? captionS,
  }) {
    return CustomTextTheme(
      h1: h1 ?? this.h1,
      h2: h2 ?? this.h2,
      h3: h3 ?? this.h3,
      subtitleL: subtitleL ?? this.subtitleL,
      subtitleM: subtitleM ?? this.subtitleM,
      subtitleS: subtitleS ?? this.subtitleS,
      bodyL: bodyL ?? this.bodyL,
      bodyM: bodyM ?? this.bodyM,
      bodyS: bodyS ?? this.bodyS,
      bodyBoldL: bodyBoldL ?? this.bodyBoldL,
      bodyBoldM: bodyBoldM ?? this.bodyBoldM,
      bodyBoldS: bodyBoldS ?? this.bodyBoldS,
      buttonL: buttonL ?? this.buttonL,
      buttonM: buttonM ?? this.buttonM,
      buttonS: buttonS ?? this.buttonS,
      captionL: captionL ?? this.captionL,
      captionM: captionM ?? this.captionM,
      captionS: captionS ?? this.captionS,
    );
  }

  @override
  ThemeExtension<CustomTextTheme> lerp(
    covariant ThemeExtension<CustomTextTheme>? other,
    double t,
  ) {
    if (other is! CustomTextTheme) {
      return this;
    }

    return CustomTextTheme(
      h1: TextStyle.lerp(h1, other.h1, t)!,
      h2: TextStyle.lerp(h2, other.h2, t)!,
      h3: TextStyle.lerp(h3, other.h3, t)!,
      subtitleL: TextStyle.lerp(subtitleL, other.subtitleL, t)!,
      subtitleM: TextStyle.lerp(subtitleM, other.subtitleM, t)!,
      subtitleS: TextStyle.lerp(subtitleS, other.subtitleS, t)!,
      bodyL: TextStyle.lerp(bodyL, other.bodyL, t)!,
      bodyM: TextStyle.lerp(bodyM, other.bodyM, t)!,
      bodyS: TextStyle.lerp(bodyS, other.bodyS, t)!,
      bodyBoldL: TextStyle.lerp(bodyBoldL, other.bodyBoldL, t)!,
      bodyBoldM: TextStyle.lerp(bodyBoldM, other.bodyBoldM, t)!,
      bodyBoldS: TextStyle.lerp(bodyBoldS, other.bodyBoldS, t)!,
      buttonL: TextStyle.lerp(buttonL, other.buttonL, t)!,
      buttonM: TextStyle.lerp(buttonM, other.buttonM, t)!,
      buttonS: TextStyle.lerp(buttonS, other.buttonS, t)!,
      captionL: TextStyle.lerp(captionL, other.captionL, t)!,
      captionM: TextStyle.lerp(captionM, other.captionM, t)!,
      captionS: TextStyle.lerp(captionS, other.captionS, t)!,
    );
  }
}
