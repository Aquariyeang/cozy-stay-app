import 'package:cozy_stay/core/widgets/dialogs/logout_dialog.dart';
import 'package:cozy_stay/features/auth/presentation/controllers/auth_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/images.dart';
import '../../../../core/widgets/button/outline_button_tile.dart';
import '../../../../core/widgets/icons/svg_icon.dart';

class LogoutButton extends StatelessWidget {
  LogoutButton({super.key});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlineButtonTile(
        buttonColor: MyColor.red,
        icon: MySvgIcon(assetIcon: IconAsset.logout, size: IconSize.semiNormal),
        buttonTitle: "Log Out",
        onPressed: () {
          showLogoutDialog(
            subTitle: "Are You Sure to Logout ?",
            context: context,
            title: "Log Out",
            onLogout: () {
              Get.back();
              Get.find<AuthController>().logout();
            },
          );
        },
      ),
    );
  }
}
