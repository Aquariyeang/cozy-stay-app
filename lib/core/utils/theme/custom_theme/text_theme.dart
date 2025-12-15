import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../extensions/size_ext.dart';

class MyTextTheme {
  MyTextTheme._();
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
      fontSize: 19.scaleFont(context),
      fontWeight: FontWeight.w600,
      color: MyColor.mazarineBlue,
    ),
    titleMedium: TextStyle(
      fontSize: 17.scaleFont(context),
      fontWeight: FontWeight.w600,
      color: MyColor.mazarineBlue,
    ),
    titleSmall: TextStyle(
      fontSize: 16.scaleFont(context),
      fontWeight: FontWeight.w600,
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
      fontWeight: FontWeight.w500,
      color: MyColor.mazarineBlue,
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

  static TextTheme darkTextTheme(BuildContext context) => TextTheme(
    headlineLarge: TextStyle(
      fontSize: 24.scaleFont(context),
      fontWeight: FontWeight.w700,
      color: MyColor.lynxWhite,
    ),
    headlineMedium: TextStyle(
      fontSize: 22.scaleFont(context),
      fontWeight: FontWeight.w600,
      color: MyColor.lynxWhite,
    ),
    headlineSmall: TextStyle(
      fontSize: 20.scaleFont(context),
      fontWeight: FontWeight.w500,
      color: MyColor.lynxWhite,
    ),

    // Title
    titleLarge: TextStyle(
      fontSize: 19.scaleFont(context),
      fontWeight: FontWeight.w600,
      color: MyColor.cloud,
    ),
    titleMedium: TextStyle(
      fontSize: 17.scaleFont(context),
      fontWeight: FontWeight.w600,
      color: MyColor.grey2,
    ),
    titleSmall: TextStyle(
      fontSize: 16.scaleFont(context),
      fontWeight: FontWeight.w600,
      color: MyColor.cloud,
    ),

    // Body
    bodyLarge: TextStyle(
      fontSize: 16.scaleFont(context),
      fontWeight: FontWeight.w500,
      color: MyColor.lynxWhite,
    ),
    bodyMedium: TextStyle(
      fontSize: 14.scaleFont(context),
      fontWeight: FontWeight.w500,
      color: MyColor.lynxWhite,
    ),
    bodySmall: TextStyle(
      fontSize: 12.scaleFont(context),
      fontWeight: FontWeight.w500,
      color: MyColor.black.withOpacity(0.5),
    ),

    // Label
    labelLarge: TextStyle(
      fontSize: 14.scaleFont(context),
      fontWeight: FontWeight.normal,
      color: MyColor.lynxWhite,
    ),
    labelMedium: TextStyle(
      fontSize: 12.scaleFont(context),
      fontWeight: FontWeight.normal,
      color: MyColor.lynxWhite.withOpacity(0.5),
    ),
    labelSmall: TextStyle(
      fontSize: 10.scaleFont(context),
      fontWeight: FontWeight.normal,
      color: MyColor.lynxWhite,
    ),
  );
}
