import 'package:cozy_stay/core/utils/extensions/color_theme_ext.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../utils/constants/colors.dart';

class ShimmerWidget extends StatelessWidget {
  ShimmerWidget({
    super.key,
    this.width,
    this.height,
    this.shape = BoxShape.rectangle,
    this.radius,
  });
  double? width, height;
  double? radius;
  BoxShape shape;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: context.adaptive(light: MyColor.cloud, dark: MyColor.dark4),
      highlightColor: context.adaptive(
        light: MyColor.cloud,
        dark:Color(0xff353b48),
      ),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: radius != null
              ? BorderRadius.circular(radius != null ? radius! : 0)
              : null,
          shape: shape,
          color: context.adaptive(light: MyColor.cloud, dark: MyColor.dark4),
        ),
      ),
    );
  }
}
