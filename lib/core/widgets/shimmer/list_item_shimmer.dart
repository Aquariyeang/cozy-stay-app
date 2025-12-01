import 'package:cozy_stay/core/widgets/shimmer/shimmer_widget.dart';
import 'package:flutter/cupertino.dart';

import '../spacing/spacing.dart';

class ListItemShimmer extends StatelessWidget {
  ListItemShimmer({
    super.key,
    this.shape = BoxShape.rectangle,
    this.itemCount = 7,
    this.listHeight = 50,
    this.width = 90,
    this.radius,
  });
  final BoxShape shape;
  final int itemCount;
  final double listHeight, width;
  final double? radius;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: listHeight,
      child: ListView.builder(
        itemCount: itemCount,
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int index) {
          return Row(
            children: [
              ShimmerWidget(width: width, shape: shape, radius: radius),
              SpaceX(),
            ],
          );
        },
      ),
    );
  }
}
