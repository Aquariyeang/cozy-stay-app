import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/widgets/text/text_tile.dart';

class InfoTile extends StatelessWidget {
  InfoTile({
    super.key,
    required this.firstLabel,
    required this.secondLabel,
    required this.firstText,
    required this.secondText,
    this.isVertical = true,
  });
  String firstLabel, secondLabel, firstText, secondText;
  bool isVertical;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: CustomSpacing.mediumSpacing,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: TextTile(
                label: firstLabel,
                text: firstText,
                isVertical: isVertical,
              ),
            ),
            Expanded(
              child: TextTile(
                label: secondLabel,
                text: secondText,
                isVertical: isVertical,
              ),
            ),
          ],
        ),
        Divider(height: 1, color: MyColor.grey1),
      ],
    );
  }
}
