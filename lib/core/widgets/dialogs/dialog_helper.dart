import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/colors.dart';
import 'package:cozy_stay/core/utils/constants/lottie.dart';
import 'package:cozy_stay/core/utils/extensions/text_theme_ext.dart';
import 'package:cozy_stay/core/widgets/button/primary_button.dart';
import 'package:cozy_stay/core/widgets/button/primary_outline_button.dart';
import 'package:cozy_stay/core/widgets/containers/rounded_container.dart';
import 'package:cozy_stay/core/widgets/spacing/spacing.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:lottie/lottie.dart';

class DialogHelper {
  static Future<void> showConfirmationDialog({
    required BuildContext context,
    required String title,
    required void Function()? onConfirm,

    String subTitle = "",
  }) {
    return showDialog(
      barrierColor: MyColor.black.withOpacity(0.6),
      context: context,
      builder: (context) {
        return AlertDialog(
          alignment: Alignment(0, -0.5),
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(RadiusCustom.mdRadius),
          ),
          contentPadding: PaddingCustom.xxlPadding,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(title, style: context.txt.titleMedium),
              SpaceY(),
              Text(
                subTitle,
                style: context.txt.bodyMedium!.apply(color: MyColor.hintBlue),
              ),
              SpaceY(height: 20),
              Row(
                children: [
                  Expanded(
                    child: PrimaryOutlineButton(
                      onPressed: () => Get.back(),
                      buttonTitle: "Cancel",
                      buttonColor: MyColor.red,
                    ),
                  ),
                  SpaceX(),
                  Expanded(
                    child: PrimaryButton(
                      onPressed: onConfirm,
                      buttonTitle: "Confirm",
                      buttonColor: MyColor.green,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  static Future<void> showLoadingDialog(BuildContext context) {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: MyColor.lynxWhite,
        contentPadding: EdgeInsets.zero,
        content: SizedBox(
          width: 130,
          height: 130,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Container(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: LottieBuilder.asset(LottieAsset.laoder),
              ),
            ),
          ),
        ),
      ),
    );
  }

  static void hideLoading() {
    Get.back();
  }
}
