import 'package:cozy_stay/core/utils/extensions/size_ext.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';

class AuthAppBar extends StatelessWidget {
  AuthAppBar({super.key, this.navId});
  int? navId;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: PaddingCustom.smPadding,
      height: 90.scale(context),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(
          bottom: BorderSide(
            color: MyColor.lynxWhiteAndDark4(context),
            width: 1,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          IconButton(
            onPressed: () {
              Get.back(id: navId);
            },
            icon: Icon(Icons.arrow_back_ios, size: IconSize.semiNormal),
          ),
        ],
      ),
    );
  }
}
