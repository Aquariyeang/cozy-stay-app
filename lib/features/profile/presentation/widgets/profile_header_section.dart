import 'package:cozy_stay/core/utils/network/auth_service.dart';
import 'package:cozy_stay/features/profile/presentation/controllers/profile_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/images.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';

class ProfileHeaderSection extends StatelessWidget {
  ProfileHeaderSection({super.key, required this.profileController});

  ProfileController profileController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() {
              final user = profileController.userEntity.value;
              return AuthService.to.isAuth
                  ? Column(
                      children: [
                        CircleAvatar(
                          radius: CustomSizing.profile,
                          backgroundImage: user.profileImage.isNotEmpty
                              ? NetworkImage(user.profileImage)
                              : AssetImage(MyImageAsset.profilePlaceHolder),
                        ),
                        Text(user.name, style: context.txt.titleSmall),
                        Text(
                          user.email,
                          style: context.txt.bodyMedium!.apply(
                            color: MyColor.hintBlue,
                          ),
                        ),
                      ],
                    )
                  : CircleAvatar(
                      radius: CustomSizing.profile,
                      backgroundImage: AssetImage(
                        MyImageAsset.profilePlaceHolder,
                      ),
                    );
            }),
          ],
        ),
      ],
    );
  }
}
