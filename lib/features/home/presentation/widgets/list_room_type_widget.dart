import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/extensions/color_theme_ext.dart';
import 'package:cozy_stay/features/home/data/models/category_model.dart';
import 'package:cozy_stay/features/home/presentation/controllers/category_controller.dart';
import 'package:cozy_stay/features/home/presentation/widgets/room_type_item.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/widgets/shimmer/list_item_shimmer.dart';
import '../../../../core/widgets/spacing/spacing.dart';

class ListRoomTypeWidget extends StatelessWidget {
  ListRoomTypeWidget({super.key, required this.controller});
  CategoryController controller;
  @override
  Widget build(BuildContext context) {
    final data = controller.categoriesList;
    return Obx(() {
      if (controller.isLoading.value) {
        return ListItemShimmer(radius: RadiusCustom.mdRadius);
      }
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 12),
        height: 50,
        child: ListView.builder(
          itemCount: data.length,
          physics: const BouncingScrollPhysics(),
          scrollDirection: Axis.horizontal,
          itemBuilder: (BuildContext context, int index) {
            return Row(
              children: [
                MyRoomTypeItem(
                  title: data[index].name,
                  icon: SvgPicture.network(
                    data[index].icon.toString(),
                    color: context.adaptive(
                      light: MyColor.mazarineBlue,
                      dark: MyColor.blueBerrySoda,
                    ),
                  ),
                ),
                SpaceX(),
              ],
            );
          },
        ),
      );
    });
  }
}
