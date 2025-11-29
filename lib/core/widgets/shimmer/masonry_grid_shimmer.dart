import 'package:cozy_stay/core/widgets/shimmer/shimmer_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import '../../utils/constants/app_dimensions.dart';

class MasonryGridViewShimmer extends StatelessWidget {
  const MasonryGridViewShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return MasonryGridView.builder(
      shrinkWrap: true,
      physics: AlwaysScrollableScrollPhysics(),
      gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),
      padding: PaddingCustom.mdPadding,
      crossAxisSpacing: CustomSpacing.gridSpacing + 5,
      mainAxisSpacing: CustomSpacing.gridSpacing + 5,
      itemCount: 8,
      itemBuilder: (context, index) {
        return ShimmerWidget(width: double.infinity, height: 250);
      },
    );
  }
}
