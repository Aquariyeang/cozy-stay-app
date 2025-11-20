import 'package:cozy_stay/features/main/home/controllers/category_controller.dart';
import 'package:cozy_stay/features/main/home/controllers/province_controller.dart';
import 'package:cozy_stay/features/main/home/widgets/carousel_widget.dart';
import 'package:cozy_stay/features/main/home/widgets/list_room_type_widget.dart';
import 'package:cozy_stay/features/main/home/widgets/province_grid_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import '../../../core/utils/constants/images.dart';
import '../../../core/utils/extensions/text_theme_ext.dart';
import '../../../core/widgets/appbars/main_appbar.dart';
import '../../../core/widgets/spacing/spacing.dart';
import 'controllers/carousel_controller.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final carouselController = Get.find<MCarouselController>();
    final categoryController = Get.find<CategoryController>();
    final provinceController = Get.find<ProvinceController>();
    return RefreshIndicator(
      onRefresh: () async {
        await carouselController.getCarousel();
      },
      child: Scaffold(
        appBar: MyMainAppbar(),
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SpaceY(),
                Obx(() {
                  final data = carouselController.carouselList;
                  if (carouselController.isLoading.value) {
                    return Center(child: CircularProgressIndicator());
                  } else if (data.isEmpty) {
                    return Center(child: Image.asset(MyImageAsset.logo));
                  }
                  return CarouselWidget(data: data);
                }),
                SpaceY(),
                Text("Room Type", style: context.txt.titleMedium),
                SpaceY(),
                Obx(() {
                  if (carouselController.isLoading.value) {
                    return Center(child: CircularProgressIndicator());
                  }
                  return ListRoomTypeWidget(
                    data: categoryController.categoriesList,
                  );
                }),

                SpaceY(),
                Text("Province"),
                Obx(() {
                  if (provinceController.isLoading.value) {
                    return Center(child: CircularProgressIndicator());
                  }
                  return ProvinceGridWidget(controller: provinceController);
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
