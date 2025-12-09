import 'package:cached_network_image/cached_network_image.dart';
import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/navigation_id.dart';
import 'package:cozy_stay/core/utils/helpers/device.dart';
import 'package:cozy_stay/core/widgets/shimmer/shimmer_widget.dart';
import 'package:cozy_stay/routes/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import '../../../../core/widgets/cards/province_card.dart';
import '../../../../core/widgets/cards/province_card.dart';
import '../../../../core/widgets/cards/province_card.dart';
import '../../../../core/widgets/shimmer/province_card_shimmer.dart';
import '../controllers/province_controller.dart';

class SliverProvinceGridWidget extends StatelessWidget {
  SliverProvinceGridWidget({super.key, required this.controller});
  ProvinceController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value && controller.provinceList.isEmpty) {
        return ProvinceCardShimmer();
      }
      return SliverPadding(
        padding: PaddingCustom.defaultXPadding,
        sliver: SliverMasonryGrid.count(
          crossAxisSpacing: CustomSpacing.gridSpacing,
          mainAxisSpacing: CustomSpacing.gridSpacing,
          itemBuilder: (context, index) {
            if (index < controller.provinceList.length) {
              final province = controller.provinceList[index];
              return ProvinceCard(
                imageUrl: province.image,
                provinceName: province.name,
                onTap: () {
                  Get.toNamed(
                    MyRoute.listHotel,
                    id: MyNavIDs.home,
                    arguments: {
                      'provinceId': province.id,
                      'provinceName': province.name,
                      'provinceImage': province.image,
                    },
                  );
                },
              );
            } else {
              return ShimmerWidget(radius: 0);
            }
          },

          childCount:
              controller.provinceList.length +
              ((controller.isLoadingMore.value && controller.hasMoreData.value)
                  ? 5
                  : 0),
          crossAxisCount: DeviceUtils.isMobile(context) ? 2 : 3,
        ),
      );
    });
  }
}
