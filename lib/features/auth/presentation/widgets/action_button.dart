import 'package:cozy_stay/features/auth/presentation/controllers/auth_controller.dart';
import 'package:flutter/cupertino.dart';

import '../../../../core/widgets/button/primary_button.dart';

class AuthActionButton extends StatelessWidget {
  AuthActionButton({
    super.key,
    required this.authController,
    required this.action,
    required this.title,
  });
  AuthController authController;
  void Function() action;
  String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: PrimaryButton(
        buttonTitle: title,
        onPressed: authController.isLoading.value ? null : action,
      ),
    );
  }
}
