import 'package:cozy_stay/core/utils/extensions/color_theme_ext.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/widgets/containers/circle_container.dart';

class HomePageAppBarAction extends StatelessWidget {
  const HomePageAppBarAction({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: CustomSpacing.mediumSpacing,
      children: [
        MyCircleContainer(
          padding: EdgeInsets.zero,
          color: context.adaptive(
            light: MyColor.lynxWhite.withOpacity(0.8),
            dark: MyColor.dark4.withOpacity(0.8),
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            onPressed: () {},
            icon: Icon(
              Icons.search,
              color: context.adaptive(
                light: MyColor.mazarineBlue,
                dark: MyColor.lynxWhite,
              ),
            ),
          ),
        ),
        MyCircleContainer(
          padding: EdgeInsets.zero,
          color: context.adaptive(
            light: MyColor.lynxWhite.withOpacity(0.8),
            dark: MyColor.dark4.withOpacity(0.8),
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            onPressed: () {},
            icon: Icon(
              Icons.notifications_on_outlined,
              color: context.adaptive(
                light: MyColor.mazarineBlue,
                dark: MyColor.lynxWhite,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
