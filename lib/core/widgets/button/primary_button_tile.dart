import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/extensions/text_theme_ext.dart';
import 'package:flutter/material.dart';

class PrimaryButtonTile extends StatelessWidget {
  PrimaryButtonTile({
    super.key,
    required this.onPressed,
    required this.icon,
    this.buttonTitle = "",
    this.color = Colors.white,
    this.padding = PaddingCustom.mdButtonPadding,
    this.style,
    this.buttonColor,
  });
  Widget icon;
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
      child: Row(
        spacing: CustomSpacing.smallSpacing,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon,
          Text(
            buttonTitle,
            style:
                style ??
                context.txt.bodyMedium!.apply(color: color, fontWeightDelta: 1),
          ),
        ],
      ),
      style: ElevatedButton.styleFrom(
        padding: padding,
        backgroundColor: buttonColor,
      ),
    );
  }
}
