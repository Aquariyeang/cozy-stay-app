import 'package:flutter/cupertino.dart';

import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/widgets/spacing/spacing.dart';

class DetailWidget extends StatelessWidget {
  const DetailWidget({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Detail", style: context.txt.titleMedium),
        SpaceY(),
        Text(
          description,
          style: context.txt.labelLarge!.apply(color: MyColor.blueBerrySoda),
        ),
      ],
    );
  }
}
