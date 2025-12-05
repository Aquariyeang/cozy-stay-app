import 'package:cozy_stay/core/widgets/icons/svg_icon.dart';
import 'package:flutter/cupertino.dart';

import '../../utils/constants/app_dimensions.dart';
import '../../utils/constants/images.dart';

class IconTile extends StatelessWidget {
  String svgIcon;
  String title;
  IconTile({required this.svgIcon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: CustomSpacing.mediumSpacing,
      children: [
        MySvgIcon(assetIcon: svgIcon),
        Flexible(
          child: Text(title, maxLines: 4, overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}
