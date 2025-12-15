import 'package:cozy_stay/core/utils/extensions/color_theme_ext.dart';
import 'package:cozy_stay/core/utils/helpers/helper_functions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/images.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/widgets/containers/rounded_container.dart';
import '../../../../core/widgets/icons/svg_icon.dart';

class SettingMenuItem extends StatelessWidget {
  SettingMenuItem({
    super.key,
    required this.assetIcon,
    required this.title,
    this.onTap,
    this.showArrow = true,
    this.action,
  });
  String title;
  String assetIcon;
  void Function()? onTap;
  bool showArrow;
  Widget? action;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        spacing: CustomSpacing.smallSpacing,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                spacing: CustomSpacing.largeSpacing,
                children: [
                  MyRoundedContainer(
                    radius: RadiusCustom.mdRadius,
                    padding: PaddingCustom.lgPadding,
                    color: MyHelperFunction.isDarkMode(context)
                        ? Theme.of(context).primaryColorDark
                        : Theme.of(context).primaryColorLight,
                    child: MySvgIcon(
                      assetIcon: assetIcon,
                      color: context.adaptive(
                        light: MyColor.white,
                        dark: MyColor.blueBerrySoda,
                      ),
                    ),
                  ),
                  Text(
                    title,
                    style: context.txt.bodyMedium!.apply(fontWeightDelta: 1),
                  ),
                ],
              ),
              if (showArrow)
                Icon(Icons.arrow_forward_ios_outlined, size: IconSize.small),
              if (action != null) action!,
            ],
          ),
          Divider(
            indent: 30,
            color: context.adaptive(light: MyColor.cloud, dark: MyColor.dark4),
          ),
        ],
      ),
    );
  }
}
