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
        color: MyColor.lynxWhite,
        radius: RadiusCustom.smRadius,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(5, (index) {
            return Row(
              children: [
                SpaceX(width: 5),
                MySvgIcon(
                  assetIcon: IconAsset.star,
                  size: IconSize.small.scale(context),
                ),
                SpaceX(width: 5),
              ],
            );
          }),
        ),
      ),
    );
  }
}
