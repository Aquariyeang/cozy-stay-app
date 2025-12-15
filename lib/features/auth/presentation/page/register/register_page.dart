import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/colors.dart';
import 'package:cozy_stay/core/utils/constants/images.dart';
import 'package:cozy_stay/core/utils/extensions/text_theme_ext.dart';
import 'package:cozy_stay/core/utils/helpers/validators.dart';
import 'package:cozy_stay/core/widgets/button/primary_button.dart';
import 'package:cozy_stay/core/widgets/icons/svg_icon.dart';
import 'package:cozy_stay/core/widgets/scaffold/body_scaffold.dart';
import 'package:cozy_stay/core/widgets/spacing/spacing.dart';
import 'package:cozy_stay/core/widgets/text/heading_title.dart';
import 'package:cozy_stay/core/widgets/text_field/auth_text_form_field.dart';
import 'package:cozy_stay/features/auth/presentation/controllers/auth_controller.dart';
import 'package:cozy_stay/features/auth/presentation/widgets/auth_app_bar.dart';
import 'package:cozy_stay/features/auth/presentation/widgets/auth_header_title.dart';
import 'package:cozy_stay/features/auth/presentation/widgets/social_login.dart';
import 'package:cozy_stay/features/booking_history/presentation/controllers/booking_history_controller.dart';
import 'package:cozy_stay/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});

  final _formKey = GlobalKey<FormState>();
  final authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return BodyScaffold(
      child: Stack(
        children: [
          Column(
            spacing: CustomSpacing.mediumSpacing,
            children: [
              AuthAppBar(),
              Expanded(
                child: SingleChildScrollView(
                  padding: PaddingCustom.defaultXPadding,
                  child: Obx(() {
                    final loading = authController.isLoading.value;
                    return Column(
                      spacing: CustomSpacing.mediumSpacing,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        AuthHeaderTitle(title: "Register Cozy Stay Account"),
                        Form(
                          key: _formKey,
                          child: Column(
                            spacing: CustomSpacing.mediumSpacing,
                            children: [
                              SpaceY(),
                              AuthTextFormField(
                                labelText: "Username",
                                controller: authController.nameController,
                                prefix: IconAsset.person,
                                validator: (value) => Validator.username(value),
                              ),
                              AuthTextFormField(
                                labelText: "Email",
                                controller: authController.emailController,
                                prefix: IconAsset.email,
                                validator: (value) => Validator.email(value),
                              ),
                              AuthTextFormField(
                                labelText: "Password",
                                controller: authController.passwordController,
                                prefix: IconAsset.password,
                                validator: (value) => Validator.password(value),
                              ),
                            ],
                          ),
                        ),
                        SpaceY(),
                        Container(
                          width: double.infinity,
                          child: PrimaryButton(
                            onPressed: authController.isLoading.value
                                ? null
                                : () {
                                    onRegister();
                                  },
                            buttonTitle: "Register",
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Already have an Account ? ",
                              style: context.txt.bodyMedium,
                            ),
                            TextButton(
                              onPressed: () {
                                Get.offAndToNamed(MyRoute.login);
                              },
                              child: Text(
                                "Login Now",
                                style: context.txt.bodyLarge!.apply(
                                  color: MyColor.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SocialLogin(),
                      ],
                    );
                  }),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void onRegister() {
    if (_formKey.currentState!.validate()) {
      authController.register(userData: authController.userData).then((value) {
        Get.find<BookingHistoryController>().getBookingHistory();
        Get.back();
      });
    }
  }
}
