import 'package:flutter/cupertino.dart';
import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/images.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';

class SocialButton extends StatelessWidget {
  SocialButton({
    super.key,
    required this.text,
    required this.logoAsset,
    this.onTap,
  });
  String logoAsset;
  String text;
  void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: PaddingCustom.lgPadding,
        decoration: BoxDecoration(
          color: MyColor.lynxWhiteAndDark4(context),
          borderRadius: BorderRadius.circular(RadiusCustom.mdRadius),
        ),
        child: Row(
          spacing: CustomSpacing.mediumSpacing,
          children: [
            Image.asset(logoAsset, width: IconSize.semiBig),
            Text(text, style: context.txt.bodyLarge),
          ],
        ),
      ),
    );
  }
}
