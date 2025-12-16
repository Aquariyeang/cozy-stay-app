import 'package:cozy_stay/core/utils/constants/colors.dart';
import 'package:cozy_stay/core/utils/constants/shadow.dart';
import 'package:cozy_stay/core/utils/extensions/color_theme_ext.dart';
import 'package:cozy_stay/features/booking_history/presentation/widgets/view_detail_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/extensions/size_ext.dart';
import '../../../../core/widgets/containers/rounded_container.dart';
import '../../domain/entities/booking_entity.dart';
import 'card_image.dart';
import 'history_card_info.dart';

class BookingHistoryCard extends StatelessWidget {
  bool showRating;
  BookingHistoryCard({
    super.key,
    required this.booking,
    required this.showRating,
  });

  final BookingItemEntity booking;

  @override
  Widget build(BuildContext context) {
    return MyRoundedContainer(
      color: context.card,
      margin: PaddingCustom.smPadding,
      boxShadow: context.isDarkMode ? null : MyShadow.cardShadow,
      height: 140.scale(context),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceBetween, // fill height
        children: [
          Expanded(
            child: Row(
              spacing: CommonSize.lg,
              children: [
                CardImage(booking: booking),
                Expanded(
                  child: HistoryCardInfo(
                    booking: booking,
                    showRating: showRating,
                  ),
                ),
              ],
            ),
          ),
          ViewDetailButton(booking: booking),

          // Button stays at the end
        ],
      ),
    );
  }
}
