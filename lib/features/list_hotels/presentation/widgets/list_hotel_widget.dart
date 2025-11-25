import 'package:flutter/cupertino.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../../core/utils/helpers/size_calculator.dart';
import '../../../../core/widgets/placeholders/empty_widget.dart';
import '../../../../routes/routes.dart';
import '../controllers/list_hotel_controller.dart';
import 'hotel_card.dart';
import 'list_hotel_shimmer.dart';

class ListHotelWidget extends StatelessWidget {
  ListHotelWidget({super.key, required this.controller});
  ListHotelController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return ListHotelShimmerWidget();
      }
      return controller.hotelList.isEmpty
          ? SizedBox(
              height: MyCalculator.getScreenHeight(50),
              child: EmptyWidget(),
            )
          : ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: controller.hotelList.length,
              itemBuilder: (context, index) {
                final data = controller.hotelList[index];
                return HotelCard(
                  data: data,
                  onTap: () {
                    final coverImage = data.hotelImages
                        .where((e) => e.imageType == 'cover')
                        .first
                        .imageUrl;
                    Get.toNamed(
                      MyRoute.hotelDetail,
                      arguments: {'id': data.id, 'hotel_image': coverImage},
                    );
                  },
                );
              },
            );
    });
  }
}
