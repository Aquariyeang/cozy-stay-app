import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/localize/local_key.dart';
import 'package:cozy_stay/core/widgets/appbars/tool_bar_content_widget.dart';
import 'package:cozy_stay/features/home/presentation/widgets/province_grid_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import '../../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../../core/widgets/spacing/spacing.dart';
import '../controllers/carousel_controller.dart';
import '../controllers/category_controller.dart';
import '../controllers/province_controller.dart';
import '../widgets/carousel_widget.dart';
import '../widgets/home_app_bar_action.dart';
import '../widgets/list_room_type_widget.dart';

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
        extendBody: true,
        extendBodyBehindAppBar: true,
        appBar: ToolBarContentWidget(
          showBackIcon: false,
          title: '',
          controller: provinceController.toolBarContentController,
          action: HomePageAppBarAction(),
        ),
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
                          Text(
                            AppLocalKey.room_type.tr,
                            style: context.txt.titleMedium,
                          ),
                          SpaceY(),
                          ListRoomTypeWidget(controller: categoryController),
                          SpaceY(),
                          Text(
                            AppLocalKey.explore_in_cambodia.tr,
                            style: context.txt.titleMedium,
                          ),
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
