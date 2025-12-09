import 'package:cozy_stay/core/utils/constants/navigation_id.dart';
import 'package:cozy_stay/core/utils/helpers/device.dart';
import 'package:cozy_stay/core/widgets/shimmer/shimmer_widget.dart';
import 'package:cozy_stay/features/hotel_detail/presentation/controller/hotel_detail_controllers.dart';
import 'package:cozy_stay/routes/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get.dart';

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
          crossAxisCount: DeviceUtils.isMobile(context) ? 2 : 3,
        ),
        padding: PaddingCustom.mdPadding,
        crossAxisSpacing: CustomSpacing.gridSpacing + 5,
        mainAxisSpacing: CustomSpacing.gridSpacing + 5,
        itemCount:
            controller.roomTypeList.length +
            (controller.isLoadingMore.value && controller.hasMoreData.value
                ? 3
                : 0),
        itemBuilder: (context, index) {
          if (index < controller.roomTypeList.length) {
            final item = controller.roomTypeList[index];
            return RoomCard(
              hotelImage: item.primaryImage.imageUrl,
              title: item.name,
              maxGuest: item.maxGuest.toString(),
              beds: item.numberOfBeds.toString(),
              price: item.unitPrice,
              discount: item.discountPercentage,
              onTap: () {
                Get.toNamed(
                  MyRoute.roomTypeDetail,
                  id: MyNavIDs.home,
                  arguments: {'id': item.id, 'name': item.name},
                );
              },
            );
          } else {
            return ShimmerWidget(height: 250, width: double.infinity);
          }
        },
      );
    });
  }
}
