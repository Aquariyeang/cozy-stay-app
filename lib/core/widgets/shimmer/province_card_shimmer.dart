import 'package:cozy_stay/core/widgets/shimmer/shimmer_widget.dart';
import 'package:flutter/cupertino.dart';

import '../../utils/constants/app_dimensions.dart';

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
