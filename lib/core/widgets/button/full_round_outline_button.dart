import 'package:cozy_stay/core/utils/extensions/text_theme_ext.dart';
import 'package:flutter/material.dart';

import '../../utils/constants/app_dimensions.dart';

class FullRoundOutlineButton extends StatelessWidget {
  FullRoundOutlineButton({
    super.key,
    required this.onPressed,
    this.buttonTitle = "",
    this.color = Colors.white,
    this.padding = PaddingCustom.mdButtonPadding,
    this.style,
  });
  String buttonTitle;
  Color? color;
  EdgeInsets? padding;
  void Function()? onPressed;
  TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
      ),
      onPressed: onPressed,
      child: Text(
        buttonTitle,
        style:
            style ??
            context.txt.bodyMedium!.apply(color: color, fontWeightDelta: 1),
      ),
    );
  }
}
