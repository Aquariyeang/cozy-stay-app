import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/date_picker_config.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/utils/helpers/formatter.dart';
import '../../../../core/widgets/spacing/spacing.dart';

class CheckInCheckOutPicker extends StatelessWidget {
  const CheckInCheckOutPicker({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: PaddingCustom.mdPadding,
      decoration: BoxDecoration(
        color: MyColor.white,
        borderRadius: BorderRadius.circular(RadiusCustom.smRadius),
        border: BoxBorder.all(width: 1, color: MyColor.cloud),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Pick Your Stay Dates", style: context.txt.bodyLarge),
              IconButton(
                onPressed: () async {
                  final value = await showCalendarDatePicker2Dialog(
                    context: context,
                    config: config,
                    dialogSize: Size(400, 400),
                  );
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
                  controller: TextEditingController(
                    text: Formatter.formatDate(DateTime.now()),
                  ),
                  decoration: InputDecoration(labelText: "Check-In"),
                ),
              ),
              SpaceX(),
              Expanded(
                child: TextField(
                  readOnly: true,
                  controller: TextEditingController(
                    text: Formatter.formatDate(
                      DateTime.now().add(Duration(days: 1)),
                    ),
                  ),
                  decoration: InputDecoration(labelText: "Check-Out"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
