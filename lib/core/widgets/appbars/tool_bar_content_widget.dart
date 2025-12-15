import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/shadow.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/constants/images.dart';
import '../../utils/extensions/size_ext.dart';
import '../../utils/extensions/text_theme_ext.dart';
import '../../utils/helpers/size_calculator.dart';
import '../icons/svg_icon.dart';
import '../spacing/spacing.dart';

class ToolBarContentWidget extends StatelessWidget implements PreferredSize {
  ToolBarContentWidget({
    super.key,
    required this.controller,
    this.navId,
    required this.title,
    this.showBackIcon = true,
    this.action,
  });
  final ToolBarContentController controller;
  final String title;
  int? navId;
  bool showBackIcon = true;
  Widget? action;
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final iShow = controller.isShowToolBarContent.value;
      return AnimatedContainer(
        duration: Duration(milliseconds: 10),
        color: iShow ? Colors.white : Colors.transparent,
        child: Container(
          padding: EdgeInsets.only(top: 30, right: 20),
          height: 90.scale(context),
          decoration: BoxDecoration(
            color: iShow
                ? Theme.of(context).scaffoldBackgroundColor
                : Colors.transparent,
            boxShadow: iShow ? [MyShadow.shadow2] : null,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  showBackIcon
                      ? IconButton(
                          onPressed: () {
                            Get.back(id: navId);
                          },
                          icon: MySvgIcon(
                            assetIcon: MyImageAsset.backIcon,
                            size: IconSize.semiBig,
                          ),
                        )
                      : SizedBox.shrink(),
                  SpaceX(width: 20.scale(context)),
                  iShow
                      ? Text(title, style: context.txt.titleMedium)
                      : SizedBox.shrink(),
                ],
              ),
              action ?? SizedBox(),
            ],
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

class ToolBarContentController extends GetxController {
  RxBool isShowToolBarContent = false.obs;
}
