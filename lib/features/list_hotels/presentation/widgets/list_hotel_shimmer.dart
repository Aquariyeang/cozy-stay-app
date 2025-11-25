import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/widgets/shimmer/shimmer_widget.dart';
import 'package:flutter/material.dart';

import '../../../../core/widgets/spacing/spacing.dart';

class ListHotelShimmerWidget extends StatelessWidget {
  const ListHotelShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Padding(
          padding: PaddingCustom.lgPadding,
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
                  SpaceY(),
                  ShimmerWidget(height: 20, width: 130, radius: 5),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
