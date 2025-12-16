import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';

class AuthRedirectText extends StatelessWidget {
  final String questionText;
  final String actionText;
  final VoidCallback onTap;

  const AuthRedirectText({
    super.key,
    required this.questionText,
    required this.actionText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(questionText, style: context.txt.bodyMedium),
        TextButton(
          onPressed: onTap,
          child: Text(
            actionText,
            style: context.txt.bodyLarge!.apply(
              color: MyColor.primary,
              fontWeightDelta: 1,
            ),
          ),
        ),
      ],
    );
  }
}
