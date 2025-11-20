import 'package:cozy_stay/core/widgets/shimmer/shimmer_widget.dart';
import 'package:flutter/material.dart';

import '../../../core/widgets/spacing/spacing.dart';

class ListHotelShimmerWidget extends StatelessWidget {
  const ListHotelShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShimmerWidget(height: 100, width: 100),
          SpaceX(),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShimmerWidget(height: 20, width: 100, radius: 5),
              SpaceY(),
              ShimmerWidget(height: 20, width: 200, radius: 5),
            ],
          ),
        ],
      ),
    );
  }
}
