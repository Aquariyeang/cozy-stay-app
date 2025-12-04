import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class MyOutlineButtonTheme {
  MyOutlineButtonTheme._();

  static final lightOutline = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      side: BorderSide(color: MyColor.primary),
      minimumSize: Size(0, 0),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      padding: PaddingCustom.mdButtonPadding,
      textStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: MyColor.primary,
      ),
      foregroundColor: MyColor.primary,
    ),
  );

  static final darkOutline = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      minimumSize: Size(0, 0),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      side: BorderSide(color: MyColor.primary),
      padding: PaddingCustom.mdButtonPadding,
      textStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: MyColor.primary,
      ),
      foregroundColor: MyColor.primary,
    ),
  );
}
