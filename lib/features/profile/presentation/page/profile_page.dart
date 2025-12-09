import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/colors.dart';
import 'package:cozy_stay/core/utils/constants/enum.dart';
import 'package:cozy_stay/core/utils/constants/images.dart';
import 'package:cozy_stay/core/utils/constants/navigation_id.dart';
import 'package:cozy_stay/core/utils/network/auth_service.dart';
import 'package:cozy_stay/core/widgets/button/outline_button_tile.dart';
import 'package:cozy_stay/core/widgets/curve_edge/curve_image.dart';
import 'package:cozy_stay/core/widgets/dialogs/dialog_helper.dart';
import 'package:cozy_stay/core/widgets/icons/svg_icon.dart';
import 'package:cozy_stay/core/widgets/spacing/spacing.dart';
import 'package:cozy_stay/core/widgets/templates/primary_layout.dart';
import 'package:cozy_stay/features/profile/presentation/widgets/profile_header_section.dart';
import 'package:cozy_stay/features/profile/presentation/widgets/setting_menu_item.dart';
import 'package:cozy_stay/routes/home_routes.dart';
import 'package:cozy_stay/routes/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import '../../../../core/utils/local_storage/local_storage.dart';
import '../../../../core/widgets/appbars/tool_bar_content_widget.dart';
import '../../../../core/widgets/text/heading_title.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  final outer = Get.put(ToolBarContentController());

  @override
  Widget build(BuildContext context) {
    return MyPrimaryLayout(
      curveImage: MyCurveImage(
        imageType: ImageType.asset,
        image: MyImageAsset.angkor,
        fit: BoxFit.cover,
      ),
      child: Column(
        spacing: CustomSpacing.mediumSpacing,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HeadingTitle(title: "Profile"),
          ProfileHeaderSection(),
          Padding(
            padding: PaddingCustom.lgPadding,
            child: Column(
              spacing: CustomSpacing.mediumSpacing,
              children: [
                SettingMenuItem(
                  assetIcon: IconAsset.edit,
                  title: "Edit Profile",
                ),
                SettingMenuItem(
                  assetIcon: IconAsset.language,
                  title: "Language",
                ),
                SettingMenuItem(
                  assetIcon: IconAsset.lightMode,
                  title: "Light Mode",
                  showArrow: false,
                  action: Switch(
                    activeThumbColor: MyColor.primary,
                    value: true,
                    onChanged: (value) {},
                  ),
                ),
                SettingMenuItem(
                  assetIcon: IconAsset.changePassword,
                  title: "Change Password",
                ),
              ],
            ),
          ),
          Obx(() {
            return AuthService.to.isAuth
                ? SizedBox(
                    width: double.infinity,
                    child: OutlineButtonTile(
                      buttonColor: MyColor.red,
                      icon: MySvgIcon(
                        assetIcon: IconAsset.logout,
                        size: IconSize.semiNormal,
                      ),
                      buttonTitle: "Log Out",
                      onPressed: () {
                        DialogHelper.showConfirmationDialog(
                          context: context,
                          title: "Log Out",
                          onConfirm: () {
                            AuthService.to.logout();
                            Get.back();
                          },
                        );
                      },
                    ),
                  )
                : SizedBox(
                    width: double.infinity,
                    child: OutlineButtonTile(
                      buttonColor: MyColor.red,
                      icon: MySvgIcon(
                        assetIcon: IconAsset.logout,
                        size: IconSize.semiNormal,
                      ),
                      buttonTitle: "Log In",
                      onPressed: () {
                        Get.toNamed(MyRoute.register);
                      },
                    ),
                  );
          }),
        ],
      ),
    );
  }
}
