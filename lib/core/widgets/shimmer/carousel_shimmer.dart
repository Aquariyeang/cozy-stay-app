import 'package:cozy_stay/core/widgets/shimmer/shimmer_widget.dart';
import 'package:flutter/cupertino.dart';

import '../../utils/constants/app_dimensions.dart';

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
