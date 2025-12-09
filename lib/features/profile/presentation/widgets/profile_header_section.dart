import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/images.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/widgets/text/heading_title.dart';

class ProfileHeaderSection extends StatelessWidget {
  ProfileHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              spacing: CustomSpacing.smallSpacing,
              children: [
                CircleAvatar(
                  radius: CustomSizing.profile,
                  backgroundImage: AssetImage(MyImageAsset.angkor),
                ),
                Text("Jonh Doe", style: context.txt.titleSmall),
                Text(
                  "Jonh Doe@gmail.com",
                  style: context.txt.bodyMedium!.apply(color: MyColor.hintBlue),
                ),
              ],
            ),
          ],
        ),
      ],
    );
    ;
  }
}
