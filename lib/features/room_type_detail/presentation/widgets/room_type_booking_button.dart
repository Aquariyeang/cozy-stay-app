import 'package:cozy_stay/features/booking/presentation/page/booking_page.dart';
import 'package:cozy_stay/features/room_type_detail/domain/entities/room_type_detail_data_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/shadow.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/widgets/spacing/spacing.dart';

class RoomTypeBookingButton extends StatelessWidget {
  RoomTypeBookingButton({super.key, required this.roomType});
  final RoomTypeDetailDataEntity roomType;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: PaddingCustom.lgButtonPadding,
      decoration: BoxDecoration(
        color: MyColor.white,
        boxShadow: [MyShadow.shadow2],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          ElevatedButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isDismissible: false,
                isScrollControlled: true, // IMPORTANT
                useSafeArea: true, // IMPORTANT
                backgroundColor:
                    Colors.transparent, // Remove default rounded corners
                builder: (context) {
                  return BookingPage(roomTypeDetailDataEntity: roomType);
                },
              );
            },
            child: Row(
              children: [
                Text(
                  "Booking Now",
                  style: context.txt.titleSmall!.apply(
                    color: MyColor.lynxWhite,
                  ),
                ),
                SpaceX(),
                Icon(Icons.double_arrow, color: MyColor.white),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
