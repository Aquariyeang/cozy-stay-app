import 'package:cozy_stay/features/auth/presentation/controllers/register_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/utils/constants/app_dimensions.dart';
import '../../../../../../core/utils/constants/colors.dart';
import '../../../../../../core/widgets/icons/svg_icon.dart';

class AuthTextFormField extends StatelessWidget {
  AuthTextFormField({
    super.key,
    required this.controller,
    required this.prefix,
    this.labelText,
    this.validator,
    this.suffixIcon,
  });

  TextEditingController controller;
  String prefix;
  Widget? suffixIcon;
  String? labelText;
  String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        prefixIcon: Padding(
          padding: PaddingCustom.lgPadding,
          child: MySvgIcon(assetIcon: prefix),
        ),
        suffixIcon: suffixIcon,
        labelText: labelText,
        filled: true,
        enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
        fillColor: MyColor.lynxWhite,
      ),
      validator: validator,
    );
  }
}
