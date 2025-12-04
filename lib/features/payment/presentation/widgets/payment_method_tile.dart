import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/images.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../controllers/payment_controller.dart';

class PaymentMethodTile extends StatelessWidget {
  String bankName;
  String assetLogo;
  int index;
  void Function()? onTap;

  PaymentMethodTile({
    super.key,
    required this.assetLogo,
    required this.bankName,
    required this.index,
    this.onTap,
  });

  final paymentController = Get.find<PaymentController>();

  @override
  Widget build(BuildContext context) {
    final isSelected = paymentController.selectedIndex.value == index;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: PaddingCustom.lgPadding,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(RadiusCustom.lgRadius),
          border: BoxBorder.all(
            color: isSelected ? MyColor.primary : MyColor.blueBerryStroke,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(assetLogo, height: 50, width: 50),
            Text(bankName, style: context.txt.titleSmall),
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
