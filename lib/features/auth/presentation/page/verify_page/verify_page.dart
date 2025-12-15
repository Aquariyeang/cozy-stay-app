import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/colors.dart';
import 'package:cozy_stay/core/utils/constants/images.dart';
import 'package:cozy_stay/core/utils/constants/navigation_id.dart';
import 'package:cozy_stay/core/utils/controllers/loading_controller.dart';
import 'package:cozy_stay/core/utils/extensions/text_theme_ext.dart';
import 'package:cozy_stay/core/utils/helpers/helper_functions.dart';
import 'package:cozy_stay/core/widgets/button/outline_button_tile.dart';
import 'package:cozy_stay/core/widgets/button/primary_button_tile.dart';
import 'package:cozy_stay/core/widgets/icons/svg_icon.dart';
import 'package:cozy_stay/core/widgets/scaffold/body_scaffold.dart';
import 'package:cozy_stay/core/widgets/spacing/spacing.dart';
import 'package:cozy_stay/core/widgets/text/heading_title.dart';
import 'package:cozy_stay/features/auth/presentation/controllers/auth_controller.dart';
import 'package:cozy_stay/features/auth/presentation/controllers/verify_code_controller.dart';
import 'package:cozy_stay/features/auth/presentation/page/verify_page/widgets/verification_code_text_field.dart';
import 'package:cozy_stay/features/auth/presentation/widgets/auth_app_bar.dart';
import 'package:cozy_stay/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

class VerifyPage extends StatelessWidget {
  VerifyPage({super.key, this.navId, required this.email});
  int? navId;
  String email;
  final verifyCodeController = Get.find<VerifyCodeController>();
  final authController = Get.find<AuthController>();
  final _formKey = GlobalKey<FormState>();
  //----------------------------------------\\
  /*---------------Function----------------*/
  //-----------------------------------------\\
  void onVerify(email) {
    if (_formKey.currentState!.validate()) {
      final otpCode = verifyCodeController.onVerify();
      Get.find<LoadingController>().showLoading();
      authController.verifyOtp(email: email, otp: otpCode).then((value) {
        Get.find<LoadingController>().hideLoading();
        Get.nestedKey(navId)?.currentState?.popUntil((route) => route.isFirst);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BodyScaffold(
      child: Stack(
        children: [
          Column(
            spacing: CustomSpacing.mediumSpacing,
            children: [
              AuthAppBar(navId: navId),
              Expanded(
                child: SingleChildScrollView(
                  padding: PaddingCustom.defaultXPadding,
                  child: Column(
                    spacing: CustomSpacing.mediumSpacing,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        spacing: CustomSpacing.largeSpacing,
                        children: [
                          Image.asset(
                            MyImageAsset.logo,
                            width: CustomSizing.profile,
                          ),
                          HeadingTitle(title: "Verification Code"),
                        ],
                      ),
                      Text(
                        "We have sent the verification code to",
                        style: context.txt.bodyMedium!.apply(
                          color: MyColor.blueBerrySoda,
                        ),
                      ),
                      Text(email, style: context.txt.bodyLarge),
                      SpaceY(),
                      Form(
                        key: _formKey,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            VerificationCodeTextField(
                              controller: verifyCodeController.otp1,
                            ),
                            VerificationCodeTextField(
                              controller: verifyCodeController.otp2,
                            ),
                            VerificationCodeTextField(
                              controller: verifyCodeController.otp3,
                            ),
                            VerificationCodeTextField(
                              controller: verifyCodeController.otp4,
                            ),
                            VerificationCodeTextField(
                              controller: verifyCodeController.otp5,
                            ),
                            VerificationCodeTextField(
                              controller: verifyCodeController.otp6,
                            ),
                          ],
                        ),
                      ),

                      SpaceY(height: 30),
                      Row(
                        spacing: CustomSpacing.mediumSpacing,
                        children: [
                          Expanded(
                            child: OutlineButtonTile(
                              buttonColor: MyColor.red,
                              buttonTitle: "Send Code",
                              onPressed: () {},
                              icon: MySvgIcon(
                                assetIcon: IconAsset.logout,
                                color: MyColor.red,
                                size: IconSize.normal,
                              ),
                            ),
                          ),
                          Expanded(
                            child: PrimaryButtonTile(
                              buttonTitle: "Verify",
                              onPressed: () {
                                onVerify(email);
                              },
                              icon: MySvgIcon(
                                assetIcon: IconAsset.logout,
                                color: MyColor.white,
                                size: IconSize.normal,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
