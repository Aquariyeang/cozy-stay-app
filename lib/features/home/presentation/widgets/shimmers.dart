import 'package:flutter/cupertino.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/widgets/shimmer/shimmer_widget.dart';
import '../../../../core/widgets/spacing/spacing.dart';

class CarouselShimmer extends StatelessWidget {
  const CarouselShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ShimmerWidget(
      radius: RadiusCustom.mdRadius,
      width: double.infinity,
      height: 180,
    );
  }
}

class ListTypeShimmer extends StatelessWidget {
  const ListTypeShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        itemCount: 7,
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int index) {
          return Row(children: [ShimmerWidget(width: 90), SpaceX()]);
        },
      ),
    );
  }
}

class ProvinceCardShimmer extends StatelessWidget {
  const ProvinceCardShimmer({super.key});
  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: PaddingCustom.defaultXPadding,
      sliver: SliverGrid.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),

        itemCount: 4,
        itemBuilder: (context, index) {
          return ShimmerWidget(
            radius: RadiusCustom.mdRadius,
            width: double.infinity,
          );
        },
      ),
    );
  }
}
