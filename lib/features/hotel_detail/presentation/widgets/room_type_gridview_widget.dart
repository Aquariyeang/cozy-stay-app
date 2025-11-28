import 'package:cozy_stay/core/widgets/shimmer/shimmer_widget.dart';
import 'package:cozy_stay/features/hotel_detail/presentation/controller/room_type_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/widgets/cards/room_card.dart';
import '../../../../core/widgets/shimmer/masonry_grid_shimmer.dart';

class RoomTypeGridviewWidget extends StatelessWidget {
  RoomTypeGridviewWidget({super.key, required this.controller});
  RoomTypeController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return MasonryGridViewShimmer();
      }
      if (controller.roomTypeList.isEmpty) {
        return Text("No rooms available");
      }
      return MasonryGridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        padding: PaddingCustom.mdPadding,
        crossAxisSpacing: CustomSpacing.gridSpacing + 5,
        mainAxisSpacing: CustomSpacing.gridSpacing + 5,
        itemCount:
            controller.roomTypeList.length +
            (controller.isLoadingMore.value && controller.hasMoreData.value
                ? 4
                : 0),
        itemBuilder: (context, index) {
          if (index < controller.roomTypeList.length) {
            final item = controller.roomTypeList[index];
            return RoomCard(
              hotelImage: item.primaryImage.imageUrl,
              title: item.name,
              maxGuest: item.maxGuest.toString(),
              beds: item.numberOfBeds.toString(),
              price: item.unitPrice.toString(),
              discount: item.discountPercentage.toString(),
            );
          } else {
            return ShimmerWidget(height: 200, width: double.infinity);
          }
        },
      );
    });
  }
}
