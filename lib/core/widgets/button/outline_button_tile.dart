import 'package:cozy_stay/core/utils/constants/colors.dart';
import 'package:cozy_stay/core/utils/extensions/text_theme_ext.dart';
import 'package:cozy_stay/core/widgets/icons/svg_icon.dart';
import 'package:flutter/material.dart';

import '../../utils/constants/app_dimensions.dart';

class OutlineButtonTile extends StatelessWidget {
  OutlineButtonTile({
    super.key,
    required this.onPressed,
    this.buttonTitle = "",
    this.color = Colors.white,
    this.padding = PaddingCustom.mdButtonPadding,
    this.style,
    this.buttonColor = Colors.black,
    required this.icon,
    this.radius = 12,
  });
  String buttonTitle;
  Widget icon;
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: CustomSpacing.smallSpacing,
        children: [
          icon,
          Text(
            buttonTitle,
            style:
                style ??
                context.txt.bodyMedium!.apply(
                  color: buttonColor,
                  fontSizeDelta: 1,
                ),
          ),
        ],
      ),
    );
  }
}
