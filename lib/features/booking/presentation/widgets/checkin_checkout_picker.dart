import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:cozy_stay/core/utils/helpers/helper_functions.dart';
import 'package:cozy_stay/core/utils/helpers/validators.dart';
import 'package:cozy_stay/features/booking/presentation/controllers/booking_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/date_picker_config.dart';
import '../../../../core/utils/extensions/color_theme_ext.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/utils/helpers/formatter.dart';
import '../../../../core/widgets/spacing/spacing.dart';

class CheckInCheckOutPicker extends StatelessWidget {
  CheckInCheckOutPicker({super.key});

  final controller = Get.find<BookingController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final dates = controller.dateValue;
      if (dates.isNotEmpty) {
        controller.checkInTxtController.text = Formatter.formatDate(dates[0]!);
      }
      if (dates.length == 2) {
        controller.checkOutTxtController.text = Formatter.formatDate(dates[1]!);
      }
      return Container(
        padding: PaddingCustom.mdPadding,
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(RadiusCustom.smRadius),
          border: BoxBorder.all(
            width: 1,
            color: context.adaptive(light: MyColor.cloud, dark: MyColor.dark4),
          ),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Pick Your Stay Dates", style: context.txt.titleSmall),
                IconButton(
                  onPressed: () async {
                    controller.showCalendar();
                  },
                  icon: Icon(Icons.calendar_month),
                ),
              ],
            ),
            SpaceY(),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    readOnly: true,
                    controller: controller.checkInTxtController,
                    decoration: InputDecoration(labelText: "Check-In"),
                  ),
                ),
                SpaceX(),
                Expanded(
                  child: TextField(
                    readOnly: true,
                    controller: controller.checkOutTxtController,
                    decoration: InputDecoration(labelText: "Check-Out"),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}
