import 'package:cozy_stay/core/utils/constants/lottie.dart';
import 'package:cozy_stay/core/utils/constants/navigation_id.dart';
import 'package:cozy_stay/core/utils/extensions/color_theme_ext.dart';
import 'package:cozy_stay/core/widgets/scaffold/body_scaffold.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/controllers/bottom_nav_bar_controller.dart';
import '../../../../core/widgets/appbars/tool_bar_content_widget.dart';
import '../../../../core/widgets/shimmer/shimmer_widget.dart';
import '../../../../core/widgets/spacing/spacing.dart';
import '../controllers/room_type_detail_controller.dart';
import '../widgets/amenity_widget.dart';
import '../widgets/detail_widget.dart';
import '../widgets/image_carousel.dart';
import '../widgets/location_widget.dart';
import '../widgets/price_widget.dart';
import '../widgets/review_widget.dart';
import '../widgets/room_type_booking_button.dart';
import '../widgets/room_type_extra_images.dart';
import '../widgets/title_widget.dart';

class RoomTypeDetailPage extends StatelessWidget {
  RoomTypeDetailPage({super.key, required this.name});
  String name;
  final controller = Get.find<RoomTypeDetailController>();
  @override
  Widget build(BuildContext context) {
    return BodyScaffold(
      lottieAnimation: LottieAsset.paymentLoading,
      appBar: ToolBarContentWidget(
        controller: controller.toolbar,
        title: name,
        navId: MyNavIDs.home,
      ),

      child: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    controller: controller.scrollController,
                    child: Obx(() {
                      final roomType = controller.roomTypeDetail.value;
                      if (controller.isLoading.value) {
                        return AspectRatio(
                          aspectRatio: 16 / 9,
                          child: ShimmerWidget(),
                        );
                      }
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RoomTypeCarousel(images: roomType.images),
                          SpaceY(),
                          Padding(
                            padding: PaddingCustom.defaultXPadding,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    RoomTypeTitle(title: roomType.data.name),
                                    LocationWidget(),
                                  ],
                                ),
                                SpaceY(),
                                RoomTypePrice(
                                  price: roomType.data.unitPrice.toString(),
                                ),
                                SpaceY(),
                                AmenityWidget(
                                  amenityList: roomType.data.amenities,
                                ),
                                SpaceY(),
                                DetailWidget(
                                  description: roomType.data.description,
                                ),
                                SpaceY(height: 20),
                                ReviewWidget(),
                              ],
                            ),
                          ),
                          SpaceY(height: 20),
                          RoomTypeExtraImage(images: roomType.images),
                        ],
                      );
                    }),
                  ),
                ),
              ),
              Obx(() {
                if (controller.isLoading.value) {
                  return SizedBox.shrink();
                }
                return RoomTypeBookingButton(
                  roomType: controller.roomTypeDetail.value,
                );
              }),
            ],
          ),
        ],
      ),
    );
  }
}
