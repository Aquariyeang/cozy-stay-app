import 'package:cozy_stay/core/utils/constants/lottie.dart';
import 'package:cozy_stay/core/utils/constants/navigation_id.dart';
import 'package:cozy_stay/core/widgets/button/full_round_outline_button.dart';
import 'package:cozy_stay/core/widgets/dialogs/dialog_helper.dart';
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
import 'package:lottie/lottie.dart';
import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/shadow.dart';
import '../../../../core/utils/extensions/color_theme_ext.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/utils/helpers/formatter.dart';
import '../../../../core/utils/helpers/helper_functions.dart';
import '../../../../core/widgets/containers/rounded_container.dart';
import '../../../../core/widgets/spacing/spacing.dart';
import '../../../../core/widgets/status/lottie_status.dart';
import '../../../../core/widgets/status/status.dart';
import '../../../room_type_detail/domain/entities/room_type_detail_data_entity.dart';
import '../controllers/booking_controller.dart';
import 'action_button.dart';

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
    return MyRoundedContainer(
      padding: PaddingCustom.mdPadding,
      color: Theme.of(context).scaffoldBackgroundColor,
      boxShadow: MyShadow.shadow1,
      border: BoxBorder.all(
        width: 1,
        color: context.adaptive(light: MyColor.cloud, dark: MyColor.dark4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Price Summary", style: context.txt.titleSmall),
          SpaceY(),
          _StatusMessage(),
          SpaceY(),
          Row(
            children: [
              Text("Number of Nights   : "),
              SpaceX(),
              Obx(() {
                return Text(
                  "${bookingController.nights}",
                  style: context.txt.titleMedium!.apply(color: MyColor.red),
                );
              }),
            ],
          ),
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
      return LottieStatus(
        lottieAsset: response.success ? LottieAsset.thick : LottieAsset.fail,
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
        ActionButton(roomTypeId: roomTypeId, hotelId: hotelId),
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
