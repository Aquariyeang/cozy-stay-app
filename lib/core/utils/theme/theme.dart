import 'package:cozy_stay/core/utils/theme/custom_theme/elvated_button_theme.dart';
import 'package:cozy_stay/core/utils/theme/custom_theme/outline_button_theme.dart';
import 'package:flutter/material.dart';

import '../constants/colors.dart';
import 'custom_theme/appbar_theme.dart';
import 'custom_theme/drawer_theme.dart';
import 'custom_theme/input_decoration_theme.dart';
import 'custom_theme/text_theme.dart';

class MyTheme {
  static ThemeData lightTheme(BuildContext context) => ThemeData(
    fontFamily: 'KantumruyPro',
    brightness: Brightness.light,
    drawerTheme: MyDrawerTheme.lightDrawerTheme,
    scaffoldBackgroundColor: MyColor.white,
    appBarTheme: MyAppBarTheme.lightAppBarTheme,
    textTheme: MyTextTheme.lightTextTheme(context),
    inputDecorationTheme: MyInputDecorationTheme.lightInputDecorationTheme,
    elevatedButtonTheme: MyElevatedButtonTheme.lightTheme(context),
    outlinedButtonTheme: MyOutlineButtonTheme.lightOutline,
    primaryColorLight: MyColor.primary,
    cardColor: MyColor.white,
  );
  static ThemeData darkTheme(BuildContext context) => ThemeData(
    fontFamily: 'KantumruyPro',
    brightness: Brightness.dark,
    drawerTheme: MyDrawerTheme.darkDrawerTheme,
    scaffoldBackgroundColor: MyColor.dark3,
    appBarTheme: MyAppBarTheme.darkAppBarTheme,
    textTheme: MyTextTheme.darkTextTheme(context),
    inputDecorationTheme: MyInputDecorationTheme.darkInputDecorationTheme,
    elevatedButtonTheme: MyElevatedButtonTheme.lightTheme(context),
    outlinedButtonTheme: MyOutlineButtonTheme.darkOutline,
    primaryColorDark: MyColor.dark4,
    cardColor: MyColor.dark4,
  );
}
