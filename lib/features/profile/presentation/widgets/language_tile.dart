import 'package:cozy_stay/features/profile/presentation/controllers/language_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/images.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/widgets/icons/svg_icon.dart';

class LanguageTile extends StatelessWidget {
  LanguageTile({
    super.key,
    required this.title,
    required this.assetIcon,
    required this.index,
    this.onTap,
  });
  String title;
  String assetIcon;
  int index;
  void Function()? onTap;

  final languageController = Get.find<LanguageController>();

  @override
  Widget build(BuildContext context) {
    final isSelected = languageController.selectedIndex.value == index;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: PaddingCustom.xlPadding,
        decoration: BoxDecoration(
          border: Border.all(
            color: !isSelected
                ? MyColor.blueBerrySoda.withOpacity(0.3)
                : MyColor.primary,
          ),
          borderRadius: BorderRadius.circular(RadiusCustom.lgRadius),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MySvgIcon(assetIcon: assetIcon, size: IconSize.normal),
            Text(
              title,
              style: context.txt.bodyLarge!.apply(fontWeightDelta: 1),
            ),
            Container(
              width: 22,
              height: 22,
              padding: PaddingCustom.xsPadding,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.transparent,
                border: BoxBorder.all(width: 2, color: MyColor.blueBerryStroke),
              ),
              child: CircleAvatar(
                backgroundColor: isSelected
                    ? MyColor.primary
                    : Colors.transparent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
