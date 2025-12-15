import 'package:cozy_stay/core/utils/constants/colors.dart';
import 'package:cozy_stay/core/utils/extensions/size_ext.dart';
import 'package:cozy_stay/core/widgets/spacing/spacing.dart';
import 'package:cozy_stay/features/profile/presentation/controllers/language_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/images.dart';
import '../../../../core/utils/localize/local_key.dart';
import '../widgets/language_tile.dart';

class LanguageBottomSheet extends StatelessWidget {
  LanguageBottomSheet({super.key, required this.languageController});
  LanguageController languageController;
  int khmerIndex = 1;
  int englishIndex = 2;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: PaddingCustom.mdPadding,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Column(
        spacing: CustomSpacing.mediumSpacing,
        children: [
          Obx(() {
            final selectedIndex = languageController.selectedIndex.value;
            return Column(
              spacing: CustomSpacing.mediumSpacing,
              children: [
                Container(
                  width: 40.scale(context),
                  height: 5.scale(context),
                  decoration: BoxDecoration(
                    color: MyColor.primary,
                    borderRadius: BorderRadius.circular(RadiusCustom.lgRadius),
                  ),
                ),
                SpaceY(),
                LanguageTile(
                  onTap: () => languageController.onChangeLanguage(khmerIndex),
                  title: AppLocalKey.khmer.tr,
                  assetIcon: IconAsset.khmer,
                  index: khmerIndex,
                ),
                LanguageTile(
                  onTap: () =>
                      languageController.onChangeLanguage(englishIndex),
                  title: AppLocalKey.english.tr,
                  assetIcon: IconAsset.english,
                  index: englishIndex,
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}
