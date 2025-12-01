import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/shadow.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/utils/helpers/formatter.dart';
import '../../../../core/utils/helpers/helper_functions.dart';
import '../../../../core/widgets/containers/rounded_container.dart';
import '../../../../core/widgets/spacing/spacing.dart';
import '../../../../core/widgets/status/status.dart';
import '../controllers/booking_controller.dart';

class PriceSummaryCard extends StatelessWidget {
  final double discount, price;
  final int roomTypeId;
  final BookingController bookingController = Get.find<BookingController>();

  PriceSummaryCard({
    super.key,
    required this.discount,
    required this.price,
    required this.roomTypeId,
  });

  @override
  Widget build(BuildContext context) {
    return MyRoundedContainer(
      padding: PaddingCustom.mdPadding,
      color: MyColor.white,
      boxShadow: MyShadow.shadow1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _StatusMessage(),
          SpaceY(),
          if (discount != 0) _DiscountRow(discount: discount),
          _TotalAndActionRow(price: price, discount: discount),
        ],
      ),
    );
  }
}

class _StatusMessage extends StatelessWidget {
  final BookingController bookingController = Get.find<BookingController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final response = bookingController.responseEntity.value;
      if (response.message.isEmpty) return SizedBox.shrink();
      return StatusWidget(
        status: response.message,
        color: response.success ? MyColor.green : MyColor.red,
      );
    });
  }
}

class _DiscountRow extends StatelessWidget {
  final double discount;

  const _DiscountRow({required this.discount});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text("Discount   : "),
        SpaceX(),
        Text(
          "$discount%",
          style: context.txt.titleMedium!.apply(color: MyColor.red),
        ),
      ],
    );
  }
}

class _TotalAndActionRow extends StatelessWidget {
  final double price, discount;
  final BookingController bookingController = Get.find<BookingController>();

  _TotalAndActionRow({required this.price, required this.discount});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _TotalPrice(price: price, discount: discount),
        _ActionButton(),
      ],
    );
  }
}

class _TotalPrice extends StatelessWidget {
  final double price, discount;
  final BookingController bookingController = Get.find<BookingController>();

  _TotalPrice({required this.price, required this.discount});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text("Total           : "),
        SpaceX(),
        Obx(() {
          final total =
              MyHelperFunction.getDiscountPrice(discount, price) *
              bookingController.nights;
          return Text(
            "\$$total",
            style: context.txt.titleMedium!.apply(color: MyColor.red),
          );
        }),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final BookingController bookingController = Get.find<BookingController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final response = bookingController.responseEntity.value;

      // If booking is ready to checkout
      if (response.success) {
        return ElevatedButton(
          onPressed: () {},
          child: Text(
            "Checkout Now",
            style: context.txt.bodyMedium!.apply(color: MyColor.white),
          ),
        );
      }

      // Check availability button
      return ElevatedButton(
        onPressed: () {
          final bookingData = FormData.fromMap({
            "hotel_id": 1,
            "room_type_id": 1,
            "checkin_date": Formatter.toApiDate(
              bookingController.checkInTxtController.text,
            ).toString(),
            "checkout_date": Formatter.toApiDate(
              bookingController.checkOutTxtController.text,
            ).toString(),
          });

          // Debug: print form data
          for (var field in bookingData.fields) {
            print('${field.key}: ${field.value}');
          }

          bookingController.checkAvailability(bookingData);
        },
        child: bookingController.isLoading.value
            ? SizedBox(
                width: 15,
                height: 15,
                child: CircularProgressIndicator(
                  color: MyColor.white,
                  strokeWidth: 3,
                ),
              )
            : Text(
                "Check Availability",
                style: context.txt.bodyMedium!.apply(color: MyColor.white),
              ),
      );
    });
  }
}
