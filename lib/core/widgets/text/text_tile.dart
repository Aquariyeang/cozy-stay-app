import 'package:flutter/cupertino.dart';

import '../../utils/constants/app_dimensions.dart';
import '../../utils/constants/colors.dart';
import '../../utils/extensions/text_theme_ext.dart';

class TextTile extends StatelessWidget {
  TextTile({
    super.key,
    required this.label,
    required this.text,
    this.isVertical = true,
  });
  String label, text;
  bool isVertical;

  @override
  Widget build(BuildContext context) {
    return isVertical
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: CustomSpacing.xsSpacing,
            children: [
              Text(
                label,
                style: context.txt.labelMedium!.apply(
                  color: MyColor.blueBerrySoda,
                ),
              ),
              Text(text, style: context.txt.bodyLarge),
            ],
          )
        : Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: CustomSpacing.smallSpacing,
            children: [
              Text(
                label,
                style: context.txt.labelMedium!.apply(
                  color: MyColor.blueBerrySoda,
                ),
              ),
              Text(text, style: context.txt.bodyLarge),
            ],
          );
  }
}
