import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/colors.dart';
import 'package:cozy_stay/core/utils/constants/images.dart';
import 'package:cozy_stay/core/utils/extensions/text_theme_ext.dart';
import 'package:cozy_stay/core/utils/helpers/validators.dart';
import 'package:cozy_stay/core/widgets/button/primary_button.dart';
import 'package:cozy_stay/core/widgets/icons/svg_icon.dart';
import 'package:cozy_stay/core/widgets/spacing/spacing.dart';
import 'package:cozy_stay/core/widgets/text/heading_title.dart';
import 'package:cozy_stay/core/widgets/text_field/auth_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import '../../../../../core/widgets/dialogs/dialog_helper.dart';
import '../../controllers/register_controller.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});

  final _formKey = GlobalKey<FormState>();
  final registerController = Get.find<RegisterController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Obx(() {
          final loading = registerController.isLoading.value;
          return Column(
            spacing: CustomSpacing.mediumSpacing,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(MyImageAsset.owl3D, width: 120),
                  HeadingTitle(title: "Register Account "),
                  SizedBox(width: 120),
                ],
              ),
              Form(
                key: _formKey,
                child: Padding(
                  padding: PaddingCustom.defaultXPadding,
                  child: Column(
                    spacing: CustomSpacing.mediumSpacing,
                    children: [
                      SpaceY(),
                      AuthTextFormField(
                        labelText: "Username",
                        controller: registerController.nameController,
                        prefix: IconAsset.person,
                        validator: (value) => Validator.username(value),
                      ),
                      AuthTextFormField(
                        labelText: "Email",
                        controller: registerController.emailController,
                        prefix: IconAsset.email,
                        validator: (value) => Validator.email(value),
                      ),
                      AuthTextFormField(
                        labelText: "Password",
                        controller: registerController.passwordController,
                        prefix: IconAsset.password,
                        validator: (value) => Validator.password(value),
                      ),
                    ],
                  ),
                ),
              ),
              SpaceY(),
              Container(
                margin: PaddingCustom.defaultXPadding,
                width: double.infinity,
                child: PrimaryButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      registerController.register(
                        userData: registerController.userData,
                      );
                    }
                  },
                  buttonTitle: "Submit",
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
                    onPressed: () {},
                    child: Text(
                      "Login Now",
                      style: context.txt.bodyLarge!.apply(
                        color: MyColor.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        }),
      ),
    );
  }
}
