import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/images.dart';
import 'package:cozy_stay/core/widgets/icons/svg_icon.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/extensions/color_theme_ext.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';

class BookingDetailHeader extends StatelessWidget {
  const BookingDetailHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: Text("Booking Detail", style: context.txt.titleMedium)),
        IconButton(
          onPressed: () {
            Get.back();
          },
          icon: MySvgIcon(
            assetIcon: IconAsset.cancel,
            size: IconSize.small,
            color: context.adaptive(
              light: MyColor.mazarineBlue,
              dark: MyColor.blueBerrySoda,
            ),
          ),
        ),
      ],
    );
  }
}
