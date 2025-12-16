import 'package:cozy_stay/features/main/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:lottie/lottie.dart';

import '../../utils/constants/app_dimensions.dart';
import '../../utils/constants/colors.dart';
import '../../utils/extensions/text_theme_ext.dart';
import '../spacing/spacing.dart';

showPaymentSuccessDialog(
  BuildContext context,
  String message, {
  required void Function()? onPressed,
}) => showDialog(
  barrierDismissible: false,
  context: context,
  builder: (context) {
    return AlertDialog(
      alignment: Alignment(0, -0.5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(RadiusCustom.lgRadius),
      ),
      contentPadding: PaddingCustom.lgPadding,
      backgroundColor: MyColor.lynxWhite,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Lottie.asset("assets/lotties/sucess.json", width: 140),
          Text(
            "Payment Success",
            style: context.txt.titleMedium!.apply(color: MyColor.mazarineBlue),
          ),
          SpaceY(),
          SizedBox(
            width: double.infinity,
            child: Container(
              padding: PaddingCustom.mdPadding,
              decoration: BoxDecoration(
                color: MyColor.green.withOpacity(0.2),
                borderRadius: BorderRadius.circular(RadiusCustom.smRadius),
                border: BoxBorder.fromLTRB(
                  left: BorderSide(width: 10, color: MyColor.green),
                ),
              ),
              child: Text(
                message,
                style: context.txt.titleSmall!.apply(color: MyColor.green),
              ),
            ),
          ),
          SpaceY(height: 15),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: MyColor.green),
              onPressed: onPressed,
              child: Text(
                "Okay",
                style: context.txt.bodyMedium!.apply(
                  color: MyColor.lynxWhite,
                  fontWeightDelta: 1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  },
);
