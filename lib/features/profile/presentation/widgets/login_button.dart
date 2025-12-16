import 'package:cozy_stay/core/widgets/button/primary_button.dart';
import 'package:cozy_stay/core/widgets/button/primary_button_tile.dart';
import 'package:cozy_stay/core/widgets/dialogs/dialog_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/images.dart';
import '../../../../core/utils/constants/navigation_id.dart';
import '../../../../core/widgets/button/outline_button_tile.dart';
import '../../../../core/widgets/icons/svg_icon.dart';
import '../../../../routes/routes.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: PrimaryButtonTile(
        buttonColor: MyColor.primary,
        icon: MySvgIcon(
          assetIcon: IconAsset.logout,
          size: IconSize.semiNormal,
          color: MyColor.white,
        ),
        buttonTitle: "Log In",
        onPressed: () {
          Get.toNamed(MyRoute.login, id: MyNavIDs.profile);
        },
      ),
    );
  }
}
