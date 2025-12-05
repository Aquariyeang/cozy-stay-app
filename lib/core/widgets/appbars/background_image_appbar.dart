import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/images.dart';
import 'package:cozy_stay/core/utils/helpers/size_calculator.dart';
import 'package:cozy_stay/core/widgets/icons/svg_icon.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class BackgroundImageAppbar extends StatelessWidget
    implements PreferredSizeWidget {
  BackgroundImageAppbar({super.key, this.navId});
  int? navId;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(
        onPressed: () {
          Get.back(id: navId);
        },
        icon: MySvgIcon(
          assetIcon: MyImageAsset.backIcon,
          size: IconSize.normal,
        ),
      ),
      flexibleSpace: Image.asset(
        MyImageAsset.angkor,
        fit: BoxFit.cover,
        width: double.infinity,
        height: MyCalculator.getScreenHeight(15),
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
