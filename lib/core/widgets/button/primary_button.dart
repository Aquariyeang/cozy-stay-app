import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/extensions/text_theme_ext.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class PrimaryButton extends StatelessWidget {
  PrimaryButton({
    super.key,
    required this.onPressed,
    this.buttonTitle = "",
    this.color = Colors.white,
    this.padding = PaddingCustom.mdButtonPadding,
    this.style,
    this.buttonColor,
  });

  String buttonTitle;
  Color? color;
  Color? buttonColor;
  EdgeInsets? padding;
  void Function()? onPressed;
  TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(
        buttonTitle,
        style:
            style ??
            context.txt.bodyMedium!.apply(color: color, fontWeightDelta: 1),
      ),
      style: ElevatedButton.styleFrom(
        padding: padding,
        backgroundColor: buttonColor,
      ),
    );
  }
}
