import 'dart:convert';

import 'package:cozy_stay/core/widgets/curve_edge/curve_image.dart';
import 'package:cozy_stay/core/widgets/images/rounded_image.dart';
import 'package:cozy_stay/core/widgets/scaffold/body_scaffold.dart';
import 'package:cozy_stay/core/widgets/templates/primary_layout.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import '../../../../core/utils/constants/enum.dart';
import '../../../../core/utils/constants/images.dart';
import '../../../../core/widgets/dialogs/success_dialog.dart';
import '../../../booking_history/presentation/controllers/booking_history_controller.dart';
import '../controllers/bakong_controller.dart';

class BakongPage extends StatefulWidget {
  BakongPage({super.key, required this.bookingId, this.navId});
  int bookingId;
  int? navId;

  @override
  State<BakongPage> createState() => _BakongPageState();
}

class _BakongPageState extends State<BakongPage> {
  final bakongController = Get.find<BakongController>();
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      bakongController.checkout(bookingId: widget.bookingId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BodyScaffold(
      child: MyPrimaryLayout(
        showBackIcon: true,
        NavID: widget.navId,
        curveImage: MyCurveImage(
          imageType: ImageType.asset,
          image: MyImageAsset.angkor,
        ),
        child: Obx(() {
          final data = bakongController.bakongData.value;
          if (data == null) {
            return SizedBox();
          }
          bakongController.startPolling(
            md5: data.md5,
            bookingId: widget.bookingId,
            navId: widget.navId,
          );

          return Container(
            child: Center(
              child: RoundedImage(
                borderRadius: 0,
                padding: 0,
                width: 150,
                height: 150,
                imageType: ImageType.memory,
                bytes: base64Decode(data.qrImage),
              ),
            ),
          );
        }),
      ),
    );
  }
}
