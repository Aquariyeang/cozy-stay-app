import 'package:flutter/material.dart';
import 'package:cozy_stay/utils/constants/colors.dart';

import '../../extensions/size_ext.dart'; // 👈 import your extension here

class MyTextTheme {
  MyTextTheme._();

  // 🌞 Light Theme
  static TextTheme lightTextTheme(BuildContext context) => TextTheme(
    // Headline
    headlineLarge: TextStyle(
      fontSize: 24.scaleFont(context),
      fontWeight: FontWeight.w700,
      color: MyColor.picoVoid,
    ),
    headlineMedium: TextStyle(
      fontSize: 22.scaleFont(context),
      fontWeight: FontWeight.w600,
      color: MyColor.mazarineBlue,
    ),
    headlineSmall: TextStyle(
      fontSize: 20.scaleFont(context),
      fontWeight: FontWeight.w500,
      color: MyColor.mazarineBlue,
    ),

    // Title
    titleLarge: TextStyle(
      fontSize: 20.scaleFont(context),
      fontWeight: FontWeight.w600,
      color: MyColor.mazarineBlue,
    ),
    titleMedium: TextStyle(
      fontSize: 18.scaleFont(context),
      fontWeight: FontWeight.w600,
      color: MyColor.mazarineBlue,
    ),
    titleSmall: TextStyle(
      fontSize: 16.scaleFont(context),
      fontWeight: FontWeight.w500,
      color: MyColor.mazarineBlue,
    ),

    // Body
    bodyLarge: TextStyle(
      fontSize: 16.scaleFont(context),
      fontWeight: FontWeight.w500,
      color: MyColor.mazarineBlue,
    ),
    bodyMedium: TextStyle(
      fontSize: 14.scaleFont(context),
      fontWeight: FontWeight.normal,
      color: MyColor.dark4,
    ),
    bodySmall: TextStyle(
      fontSize: 12.scaleFont(context),
      fontWeight: FontWeight.w500,
      color: Colors.black.withOpacity(0.5),
    ),

    // Label
    labelLarge: TextStyle(
      fontSize: 14.scaleFont(context),
      fontWeight: FontWeight.normal,
      color: Colors.black,
    ),
    labelMedium: TextStyle(
      fontSize: 12.scaleFont(context),
      fontWeight: FontWeight.normal,
      color: Colors.black.withOpacity(0.5),
    ),
    labelSmall: TextStyle(
      fontSize: 10.scaleFont(context),
      fontWeight: FontWeight.normal,
      color: MyColor.black,
    ),
  );

  // 🌚 Dark Theme
  static TextTheme darkTextTheme(BuildContext context) => TextTheme(
    // Headline
    headlineLarge: TextStyle(
      fontSize: 24.scaleFont(context),
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
    headlineMedium: TextStyle(
      fontSize: 22.scaleFont(context),
      fontWeight: FontWeight.w600,
      color: Colors.white,
    ),
    headlineSmall: TextStyle(
      fontSize: 20.scaleFont(context),
      fontWeight: FontWeight.w600,
      color: Colors.white,
    ),

    // Title
    titleLarge: TextStyle(
      fontSize: 20.scaleFont(context),
      fontWeight: FontWeight.w600,
      color: Colors.white,
    ),
    titleMedium: TextStyle(
      fontSize: 18.scaleFont(context),
      fontWeight: FontWeight.w500,
      color: Colors.white,
    ),
    titleSmall: TextStyle(
      fontSize: 16.scaleFont(context),
      fontWeight: FontWeight.w400,
      color: Colors.white,
    ),

    // Body
    bodyLarge: TextStyle(
      fontSize: 16.scaleFont(context),
      fontWeight: FontWeight.w500,
      color: Colors.white,
    ),
    bodyMedium: TextStyle(
      fontSize: 14.scaleFont(context),
      fontWeight: FontWeight.normal,
      color: Colors.white,
    ),
    bodySmall: TextStyle(
      fontSize: 12.scaleFont(context),
      fontWeight: FontWeight.w500,
      color: Colors.white.withOpacity(0.5),
    ),

    // Label
    labelLarge: TextStyle(
      fontSize: 14.scaleFont(context),
      fontWeight: FontWeight.normal,
      color: Colors.white,
    ),
    labelMedium: TextStyle(
      fontSize: 12.scaleFont(context),
      fontWeight: FontWeight.normal,
      color: Colors.white.withOpacity(0.5),
    ),
    labelSmall: TextStyle(
      fontSize: 10.scaleFont(context),
      fontWeight: FontWeight.normal,
      color: MyColor.white,
    ),
  );
}
