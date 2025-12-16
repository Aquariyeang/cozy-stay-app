import 'dart:ui';

import 'package:flutter/cupertino.dart';

import '../extensions/color_theme_ext.dart';

class MyColor {
  MyColor._();
  static const Color primary = Color(0xff958270);
  static Color shadowBrown = Color(0xff7B6855);
  static Color paleSilver = Color(0xffCCC1B5);
  static Color green = Color(0xff27AE60);
  static Color red = Color(0xffE74C3C);
  static Color orange = Color(0xffE67E22);
  static const Color mazarineBlue = Color(0xff273C75);
  static Color picoVoid = Color(0xff192A56);
  static Color cloud = Color(0xffecf0f1);
  static Color blueBerrySoda = Color(0xff7F8FA6);
  static const Color lynxWhite = Color(0xffF5F6FA);
  static const Color grey1 = Color(0xffD4D4D4);
  static Color grey2 = Color(0xffDCDCDC);
  static Color dark4 = Color(0xff1F1F22);
  static Color dark3 = Color(0xff101012);
  static Color dark2 = Color(0xff09090A);
  static const Color black = Color(0xff000000);
  static Color white = Color(0xffffffff);
  static const Color silver = Color(0xffbdc3c7);
  static const Color hintBlue = Color(0xffa5b1c2);

  //------------------Stroke Colors-------------------------//
  static Color blueBerryStroke = Color(0xff7F8FA6).withOpacity(0.3);
  //--------------------
  static Color iconColor1(BuildContext context) => context.adaptive(
    light: MyColor.mazarineBlue,
    dark: MyColor.blueBerrySoda,
  );
  static Color lynxWhiteAndDark4(BuildContext context) =>
      context.adaptive(light: MyColor.lynxWhite, dark: MyColor.dark4);
}
