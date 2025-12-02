import 'package:cozy_stay/core/utils/constants/navigation_id.dart';
import 'package:cozy_stay/core/widgets/text/heading_title.dart';
import 'package:cozy_stay/features/booking/presentation/controllers/create_booking_controller.dart';
import 'package:cozy_stay/routes/routes.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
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
import '../../../room_type_detail/domain/entities/room_type_detail_data_entity.dart';
import '../controllers/booking_controller.dart';

class PriceSummaryCard extends StatelessWidget {
  final double discount, price;
  RoomTypeDetailDataEntity roomTypeDetailDataEntity;
  final BookingController bookingController = Get.find<BookingController>();

  PriceSummaryCard({
    super.key,
    required this.discount,
    required this.price,
    required this.roomTypeDetailDataEntity,
  });

  @override
  Widget build(BuildContext context) {
    final roomType = roomTypeDetailDataEntity.data;
    return MyRoundedContainer(
      padding: PaddingCustom.mdPadding,
      color: MyColor.white,
      boxShadow: MyShadow.shadow1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Price Summary", style: context.txt.titleSmall),
          SpaceY(),
          _StatusMessage(),
          SpaceY(),
          if (discount != 0) _DiscountRow(discount: discount),
          _TotalAndActionRow(
            price: price,
            discount: discount,
            roomTypeDetailDataEntity: roomTypeDetailDataEntity,
          ),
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
      final response = bookingController.availabilityResponse.value;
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
  RoomTypeDetailDataEntity roomTypeDetailDataEntity;

  _TotalAndActionRow({
    required this.price,
    required this.discount,
    required this.roomTypeDetailDataEntity,
  });

  @override
  Widget build(BuildContext context) {
    final roomType = roomTypeDetailDataEntity.data;
    final roomTypeId = roomType.id;
    final hotelId = roomType.hotelId;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _TotalPrice(price: price, discount: discount),
        _ActionButton(roomTypeId: roomTypeId, hotelId: hotelId),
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
  final CreateBookingController createBookingController =
      Get.find<CreateBookingController>();
  final roomTypeId;
  final hotelId;
  _ActionButton({required this.roomTypeId, required this.hotelId});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final response = bookingController.availabilityResponse.value;
      // If booking is ready to checkout
      if (response.success) {
        return ElevatedButton(
          onPressed: () async {
            final bookingData = FormData.fromMap({
              "hotel_id": hotelId,
              "room_type_id": roomTypeId,
              "checkin_date": Formatter.toApiDate(
                bookingController.checkInTxtController.text,
              ).toString(),
              "checkout_date": Formatter.toApiDate(
                bookingController.checkOutTxtController.text,
              ).toString(),
            });
            await createBookingController.createBooking(
              bookingData: bookingData,
            );
            Get.toNamed(MyRoute.payment);
          },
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
            "hotel_id": hotelId,
            "room_type_id": roomTypeId,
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
