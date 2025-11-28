import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/features/home/data/data_sources/home_data_source.dart';
import 'package:cozy_stay/features/home/data/repository_impl/home_repositories_impl.dart';
import 'package:cozy_stay/features/home/domain/repositories/home_repositories.dart';
import 'package:cozy_stay/features/home/presentation/widgets/province_grid_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import '../../../../../core/utils/constants/images.dart';
import '../../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../../core/widgets/appbars/main_appbar.dart';
import '../../../../../core/widgets/spacing/spacing.dart';
import '../../../../core/utils/constants/navigation_id.dart';
import '../../../../routes/routes.dart';
import '../controllers/carousel_controller.dart';
import '../controllers/category_controller.dart';
import '../controllers/province_controller.dart';
import '../widgets/carousel_widget.dart';
import '../widgets/list_room_type_widget.dart';
import '../widgets/shimmers.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  late final carouselController = Get.find<MCarouselController>();
  late final categoryController = Get.find<CategoryController>();
  late final provinceController = Get.find<ProvinceController>();

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: provinceController.onRefresh,
      child: Scaffold(
        appBar: MyMainAppbar(),
        body: Center(
          child: CustomScrollView(
            controller: provinceController.scrollController,
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SpaceY(),
                    CarouselWidget(controller: carouselController),
                    SpaceY(),
                    Padding(
                      padding: PaddingCustom.defaultXPadding,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Room Type", style: context.txt.titleMedium),
                          SpaceY(),
                          ListRoomTypeWidget(controller: categoryController),
                          SpaceY(),
                          Text("Provinces", style: context.txt.titleMedium),
                          SpaceY(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SliverProvinceGridWidget(controller: provinceController),
            ],
          ),
        ),
      ),
    );
  }
}
