import 'package:flutter/cupertino.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/widgets/button/primary_outline_button.dart';
import '../../domain/entities/booking_entity.dart';

class ViewDetailButton extends StatelessWidget {
  const ViewDetailButton({super.key, required this.booking});

  final BookingItemEntity booking;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        PrimaryOutlineButton(
          buttonTitle: "View Detail",
          padding: PaddingCustom.smButtonPadding,
          buttonColor: MyColor.primary,
          radius: RadiusCustom.mdRadius,
          style: context.txt.bodySmall!.apply(color: MyColor.primary),
          onPressed: () {},
        ),
        Text(
          "\$ ${booking.finalPrice}",
          style: context.txt.titleSmall!.apply(color: MyColor.red),
        ),
      ],
    );
  }
}
