import 'package:chatboxapp/core/constant/app_color.dart';
import 'package:chatboxapp/core/constant/font_family.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static final textThemeAlt = TextTheme(
    titleSmall: TextStyle(
      fontFamily: FontFamily.caros,
      fontSize: 16,
      color: AppColor.black,
    ),
    titleMedium: TextStyle(
      fontFamily: FontFamily.caros,
      fontSize: 16,
      color: AppColor.black,
    ),
    titleLarge: TextStyle(
      fontFamily: FontFamily.caros,
      fontSize: 16,
      color: AppColor.black,
    ),
    bodySmall: TextStyle(
      fontFamily: FontFamily.caros,
      fontSize: 16,
      color: AppColor.black,
    ),
    bodyMedium: TextStyle(
      fontFamily: FontFamily.caros,
      fontSize: 16,
      color: AppColor.black,
    ),
    bodyLarge: TextStyle(
      fontFamily: FontFamily.caros,
      fontSize: 16,
      color: AppColor.black,
    ),
  );

  static final textTheme = TextTheme(
    titleSmall: TextStyle(
      fontFamily: FontFamily.caros,
      fontSize: 16,
      color: AppColor.black,
    ),
    titleMedium: TextStyle(
      fontFamily: FontFamily.caros,
      fontSize: 16,
      color: AppColor.black,
    ),
    titleLarge: TextStyle(
      fontFamily: FontFamily.caros,
      fontSize: 16,
      color: AppColor.black,
    ),
    bodySmall: TextStyle(
      fontFamily: FontFamily.caros,
      fontSize: 16,
      color: AppColor.black,
    ),
    bodyMedium: TextStyle(
      fontFamily: FontFamily.caros,
      fontSize: 16,
      color: AppColor.black,
    ),
    bodyLarge: TextStyle(
      fontFamily: FontFamily.caros,
      fontSize: 16,
      color: AppColor.black,
    ),
  );

  static ThemeData dark = ThemeData.dark().copyWith(textTheme: textTheme, scaffoldBackgroundColor: AppColor.black);
  static ThemeData light = ThemeData.light().copyWith(textTheme: textTheme, scaffoldBackgroundColor: AppColor.white);
}
