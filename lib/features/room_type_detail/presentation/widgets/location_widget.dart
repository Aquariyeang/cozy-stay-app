import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';

class LocationWidget extends StatelessWidget {
  const LocationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.location_on_sharp, color: MyColor.orange),
        Text(
          "Location",
          style: context.txt.bodyMedium!.apply(color: MyColor.orange),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Icon(
          Icons.arrow_forward_ios,
          size: IconSize.small,
          color: MyColor.orange,
        ),
      ],
    );
  }
}
