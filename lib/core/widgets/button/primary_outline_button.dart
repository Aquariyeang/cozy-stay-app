import 'package:cozy_stay/core/utils/extensions/text_theme_ext.dart';
import 'package:flutter/material.dart';

import '../../utils/constants/app_dimensions.dart';

class PrimaryOutlineButton extends StatelessWidget {
  PrimaryOutlineButton({
    super.key,
    required this.onPressed,
    this.buttonTitle = "",
    this.color = Colors.white,
    this.padding = PaddingCustom.mdButtonPadding,
    this.style,
    this.buttonColor = Colors.black,
    this.radius = 12,
  });
  String buttonTitle;
  Color? color;
  Color buttonColor;
  EdgeInsets? padding;
  void Function()? onPressed;
  TextStyle? style;
  double radius;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: buttonColor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
        ),
        padding: padding,
      ),
      onPressed: onPressed,
      child: Text(
        buttonTitle,
        style:
            style ??
            context.txt.bodyMedium!.apply(
              color: buttonColor,
              fontWeightDelta: 1,
            ),
      ),
    );
  }
}
