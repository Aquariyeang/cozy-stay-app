import 'package:cozy_stay/core/utils/extensions/text_theme_ext.dart';
import 'package:cozy_stay/features/booking_history/presentation/widgets/rating_widget.dart';
import 'package:flutter/cupertino.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/images.dart';
import '../../../../core/utils/extensions/color_theme_ext.dart';
import '../../../../core/utils/extensions/size_ext.dart';
import '../../../../core/utils/helpers/formatter.dart';
import '../../../../core/widgets/containers/rounded_container.dart';
import '../../../../core/widgets/icons/svg_icon.dart';
import '../../../../core/widgets/spacing/spacing.dart';
import '../../domain/entities/booking_entity.dart';

class HistoryCardInfo extends StatelessWidget {
  bool showRating;
  HistoryCardInfo({super.key, required this.booking, required this.showRating});

  final BookingItemEntity booking;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "${booking.roomTypeName}",
          style: context.txt.titleSmall,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Row(
          children: [
            MySvgIcon(
              assetIcon: IconAsset.ticket,
              size: IconSize.small.scale(context),
              color: MyColor.iconColor1(context),
            ),
            SpaceX(),
            Expanded(
              child: Text(
                "${booking.bookingCode}",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        Row(
          children: [
            MySvgIcon(
              assetIcon: IconAsset.calendar,
              size: IconSize.small.scale(context),
              color: MyColor.iconColor1(context),
            ),
            SpaceX(),
            Text("${Formatter.formatDate(booking.checkinDate)}"),
          ],
        ),
        showRating ? RatingWidget(isRated: booking.isRated) : SizedBox.shrink(),
      ],
    );
  }
}
