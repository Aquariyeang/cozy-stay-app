import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/extensions/color_theme_ext.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../utils/constants/colors.dart';

class MySvgIcon extends StatelessWidget {
  MySvgIcon({
    super.key,
    required this.assetIcon,
    this.size = IconSize.small,
    this.color,
  });
  String assetIcon;
  double size;
  Color? color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(assetIcon, width: size, height: size, color: color);
  }
}
