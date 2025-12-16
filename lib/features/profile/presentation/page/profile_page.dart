import 'dart:convert';

import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/colors.dart';
import 'package:cozy_stay/core/utils/constants/enum.dart';
import 'package:cozy_stay/core/utils/constants/images.dart';
import 'package:cozy_stay/core/utils/constants/navigation_id.dart';
import 'package:cozy_stay/core/utils/extensions/text_theme_ext.dart';
import 'package:cozy_stay/core/utils/localize/local_key.dart';
import 'package:cozy_stay/core/utils/network/auth_service.dart';
import 'package:cozy_stay/core/widgets/button/outline_button_tile.dart';
import 'package:cozy_stay/core/widgets/button/primary_button.dart';
import 'package:cozy_stay/core/widgets/curve_edge/curve_image.dart';
import 'package:cozy_stay/core/widgets/icons/svg_icon.dart';
import 'package:cozy_stay/core/widgets/images/rounded_image.dart';
import 'package:cozy_stay/core/widgets/templates/primary_layout.dart';
import 'package:cozy_stay/features/profile/presentation/controllers/language_controller.dart';
import 'package:cozy_stay/features/profile/presentation/controllers/profile_controller.dart';
import 'package:cozy_stay/features/profile/presentation/widgets/language_tile.dart';
import 'package:cozy_stay/features/profile/presentation/widgets/profile_header_section.dart';
import 'package:cozy_stay/features/profile/presentation/widgets/setting_menu_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import '../../../../core/utils/localize/language.dart';
import '../../../../core/utils/theme/theme_controller.dart';
import '../../../../core/widgets/text/heading_title.dart';
import '../widgets/login_button.dart';
import '../widgets/logout_button.dart';
import 'language_bottom_sheet.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});
  final profileController = Get.find<ProfileController>();
  final languageController = Get.find<LanguageController>();
  final themeController = Get.find<ThemeController>();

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
          HeadingTitle(title: AppLocalKey.profile.tr),
          ProfileHeaderSection(profileController: profileController),
          Padding(
            padding: PaddingCustom.lgPadding,
            child: Column(
              spacing: CustomSpacing.mediumSpacing,
              children: [
                SettingMenuItem(
                  assetIcon: IconAsset.edit,
                  title: AppLocalKey.edit_profile.tr,
                  onTap: () {},
                ),
                SettingMenuItem(
                  assetIcon: IconAsset.language,
                  title: AppLocalKey.change_language.tr,
                  onTap: () {
                    Get.bottomSheet(
                      LanguageBottomSheet(
                        languageController: languageController,
                      ),
                    );
                  },
                ),
                SettingMenuItem(
                  assetIcon: context.isDarkMode
                      ? IconAsset.darkMode
                      : IconAsset.lightMode,
                  title: context.isDarkMode
                      ? AppLocalKey.dark_mode.tr
                      : AppLocalKey.light_mode.tr,
                  showArrow: false,
                  action: Switch(
                    inactiveTrackColor: Colors.transparent,
                    inactiveThumbColor: MyColor.primary,
                    activeThumbColor: MyColor.blueBerrySoda,
                    value: context.isDarkMode,
                    onChanged: (value) {
                      themeController.themeToggle();
                    },
                  ),
                ),
                SettingMenuItem(
                  assetIcon: IconAsset.changePassword,
                  title: AppLocalKey.change_password.tr,
                ),
              ],
            ),
          ),
          Obx(() {
            return AuthService.to.isAuth ? LogoutButton() : LoginButton();
          }),
        ],
      ),
    );
  }
}
