import 'package:cozy_stay/core/utils/extensions/color_theme_ext.dart';
import 'package:cozy_stay/core/widgets/dialogs/error_dialog.dart';
import 'package:flutter/cupertino.dart';
import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/images.dart';
import '../../../../core/utils/extensions/size_ext.dart';
import '../../../../core/widgets/containers/rounded_container.dart';
import '../../../../core/widgets/icons/svg_icon.dart';
import '../../../../core/widgets/spacing/spacing.dart';

class RatingWidget extends StatelessWidget {
  RatingWidget({super.key, required this.isRated});
  bool isRated;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (isRated) {
          return;
        }
        showErrorDialog(context, "Rating");
      },
      child: MyRoundedContainer(
        padding: PaddingCustom.smPadding,
        color: context.adaptive(
          light: MyColor.lynxWhite,
          dark: Color(0xff2f3542).withValues(alpha: 0.7),
        ),
        radius: RadiusCustom.smRadius,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: CustomSpacing.mediumSpacing,
          children: List.generate(5, (index) {
            return MySvgIcon(
              assetIcon: IconAsset.star,
              size: IconSize.small.scale(context),
            );
          }),
        ),
      ),
    );
  }
}
