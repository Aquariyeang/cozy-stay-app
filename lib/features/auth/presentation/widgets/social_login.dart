import 'package:cozy_stay/features/auth/presentation/widgets/social_button.dart';
import 'package:flutter/cupertino.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/images.dart';

class SocialLogin extends StatelessWidget {
  const SocialLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: CustomSpacing.mediumSpacing,
      children: [
        Expanded(
          child: SocialButton(text: "Google", logoAsset: LogoAsset.google),
        ),
        Expanded(
          child: SocialButton(text: "Facebook", logoAsset: LogoAsset.facebook),
        ),
      ],
    );
  }
}
