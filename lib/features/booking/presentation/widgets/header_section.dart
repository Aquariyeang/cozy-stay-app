import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../../../core/utils/extensions/text_theme_ext.dart';

class BookingDetailHeader extends StatelessWidget {
  const BookingDetailHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: Text("Booking Detail", style: context.txt.titleMedium)),
        IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.cancel),
        ),
      ],
    );
  }
}
