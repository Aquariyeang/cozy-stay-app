import 'package:cozy_stay/core/utils/extensions/color_theme_ext.dart';
import 'package:cozy_stay/features/booking/presentation/controllers/booking_controller.dart';
import 'package:cozy_stay/features/booking/presentation/page/booking_page.dart';
import 'package:cozy_stay/features/room_type_detail/domain/entities/room_type_detail_data_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';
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
        color: context.card,
        boxShadow: [MyShadow.shadow2],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          ElevatedButton(
            onPressed: () {
              Get.bottomSheet(
                BookingPage(roomTypeDetailDataEntity: roomType),

                isScrollControlled: true,
                isDismissible: false,
                backgroundColor: Colors.transparent,
              );
            },
            child: Row(
              children: [
                Text(
                  "Booking Now",
                  style: context.txt.bodyMedium!.apply(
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
