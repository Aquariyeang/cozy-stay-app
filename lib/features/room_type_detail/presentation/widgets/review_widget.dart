import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/widgets/spacing/spacing.dart';

class ReviewWidget extends StatelessWidget {
  const ReviewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(Icons.star, color: MyColor.orange),
            SpaceX(),
            Text("4.5"),
            SpaceX(),
            Text("(20 comments)"),
          ],
        ),
        Row(
          children: [
            Text("See All Reviews"),
            Icon(
              Icons.arrow_forward_ios,
              size: IconSize.small,
              color: MyColor.mazarineBlue,
            ),
          ],
        ),
      ],
    );
  }
}
