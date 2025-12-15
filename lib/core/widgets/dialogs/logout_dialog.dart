import 'package:cozy_stay/core/utils/constants/images.dart';
import 'package:cozy_stay/core/widgets/button/primary_button_tile.dart';
import 'package:cozy_stay/core/widgets/icons/svg_icon.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../utils/constants/app_dimensions.dart';
import '../../utils/constants/colors.dart';
import '../../utils/extensions/text_theme_ext.dart';
import '../button/primary_button.dart';
import '../button/primary_outline_button.dart';
import '../spacing/spacing.dart';

showLogoutDialog({
  required BuildContext context,
  required String title,
  required void Function()? onLogout,

  String subTitle = "",
}) => showDialog(
  barrierColor: MyColor.black.withOpacity(0.6),
  context: context,
  builder: (context) {
    return AlertDialog(
      alignment: Alignment(0, -0.5),
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(RadiusCustom.mdRadius),
      ),
      contentPadding: PaddingCustom.xxlPadding,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(title, style: context.txt.titleMedium),
          SpaceY(),
          Text(
            subTitle,
            style: context.txt.bodyMedium!.apply(color: MyColor.hintBlue),
          ),
          SpaceY(height: 20),
          Row(
            children: [
              Expanded(
                child: PrimaryOutlineButton(
                  onPressed: () => Get.back(),
                  buttonTitle: "Cancel",
                  buttonColor: MyColor.primary,
                ),
              ),
              SpaceX(),
              Expanded(
                child: PrimaryButtonTile(
                  icon: MySvgIcon(
                    assetIcon: IconAsset.logout,
                    size: IconSize.normal,
                    color: MyColor.white,
                  ),
                  onPressed: onLogout,
                  buttonTitle: "Logout",
                  buttonColor: MyColor.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  },
);
