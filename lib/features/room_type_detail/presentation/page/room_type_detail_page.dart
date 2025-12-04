import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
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

class RoomTypeDetailPage extends StatefulWidget {
  RoomTypeDetailPage({super.key});
  final args = Get.arguments as Map<String, dynamic>;
  late final id = args['id'];
  late final name = args['name'];
  @override
  State<RoomTypeDetailPage> createState() => _RoomTypeDetailPageState();
}

class _RoomTypeDetailPageState extends State<RoomTypeDetailPage> {
  final controller = Get.find<RoomTypeDetailController>();
  @override
  void initState() {
    controller.addScrollListener();
    controller.getRoomTypeDetail(id: widget.id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: ToolBarContentWidget(
        controller: controller.toolbar,
        title: widget.name,
      ),
      backgroundColor: MyColor.white,
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 800),
          child: SingleChildScrollView(
            controller: controller.scrollController,
            child: Obx(() {
              final roomType = controller.roomTypeDetail.value;
              if (controller.isLoading.value) {
                return AspectRatio(aspectRatio: 16 / 9, child: ShimmerWidget());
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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                        AmenityWidget(amenityList: roomType.data.amenities),
                        SpaceY(),
                        DetailWidget(description: roomType.data.description),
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
      bottomNavigationBar: Obx(() {
        if (controller.isLoading.value) {
          return Text("Loading");
        }
        return RoomTypeBookingButton(roomType: controller.roomTypeDetail.value);
      }),
    );
  }
}
