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
    this.radius = 12,
  });
  ShimmerWidget.circular({
    this.height,
    this.width,
    this.shape = BoxShape.circle,
    this.radius = 12,
  });

  double? width, height;
  double radius;
  BoxShape shape;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: MyColor.grey1,
      highlightColor: MyColor.cloud,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          shape: shape,
          color: MyColor.grey1,
        ),
      ),
    );
  }
}
