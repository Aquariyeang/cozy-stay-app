import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/colors.dart';
import 'package:cozy_stay/core/utils/extensions/text_theme_ext.dart';
import 'package:flutter/material.dart';

class MyElevatedButtonTheme {
  static ElevatedButtonThemeData lightTheme(BuildContext context) =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: MyColor.primary,
          padding: PaddingCustom.mdButtonPadding,
          textStyle: context.txt.bodyLarge!.apply(color: MyColor.white),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(RadiusCustom.mdRadius),
          ),
        ),
      );
}
