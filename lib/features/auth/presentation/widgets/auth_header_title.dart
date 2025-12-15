import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:flutter/cupertino.dart';

import '../../../../core/utils/constants/images.dart';
import '../../../../core/widgets/text/heading_title.dart';

class AuthHeaderTitle extends StatelessWidget {
  AuthHeaderTitle({super.key, required this.title});
  String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          height: IconSize.userProfile,
          child: Image.asset(MyImageAsset.logo, fit: BoxFit.cover),
        ),
        Flexible(child: HeadingTitle(title: title)),
        SizedBox(),
      ],
    );
  }
}
