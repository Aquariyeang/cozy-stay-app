import 'package:flutter/cupertino.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/images.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: CustomSpacing.defaultSpacing,
      children: [
        Image.asset(
          MyImageAsset.logo,
          width: IconSize.doubleBig,
        ),
        Text(
          "Booking Detail",
          style: context.txt.titleSmall,
        ),
      ],
    );
  }
}