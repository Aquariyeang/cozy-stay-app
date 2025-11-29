import 'package:cozy_stay/core/widgets/shimmer/shimmer_widget.dart';
import 'package:flutter/cupertino.dart';

import '../spacing/spacing.dart';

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
