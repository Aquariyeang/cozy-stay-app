import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/images.dart';
import '../../../../core/utils/constants/navigation_id.dart';
import '../../../../core/widgets/icons/svg_icon.dart';
import '../controller/hotel_detail_controller.dart';
import '../controller/room_type_controller.dart';

class HotelDetailAppBar extends StatelessWidget implements PreferredSize {
  const HotelDetailAppBar({super.key, required this.controller});

  final RoomTypeController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return AnimatedContainer(
        duration: Duration(milliseconds: 10),
        color: controller.isShowToolBarContent.value
            ? Colors.transparent
            : Colors.white,
        child: AppBar(
          backgroundColor: Colors.transparent, // keep AppBar transparent
          surfaceTintColor: Colors.transparent,
          leading: IconButton(
            onPressed: () {
              Get.back(id: MyNavIDs.home);
            },
            icon: MySvgIcon(
              assetIcon: MyImageAsset.backIcon,
              size: IconSize.semiBig,
            ),
          ),
        ),
      );
    });
  }

  @override
  // TODO: implement child
  Widget get child => throw UnimplementedError();

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
