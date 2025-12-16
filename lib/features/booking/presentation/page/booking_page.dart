import 'package:cached_network_image/cached_network_image.dart';
import 'package:cozy_stay/core/utils/constants/lottie.dart';
import 'package:cozy_stay/core/utils/controllers/bottom_nav_bar_controller.dart';
import 'package:cozy_stay/core/widgets/scaffold/body_scaffold.dart';
import 'package:cozy_stay/features/booking/presentation/widgets/booking_info.dart';
import 'package:cozy_stay/features/booking/presentation/widgets/checkin_checkout_picker.dart';
import 'package:cozy_stay/features/booking/presentation/widgets/header_section.dart';
import 'package:cozy_stay/features/booking/presentation/widgets/price_summary_card.dart';
import 'package:cozy_stay/features/room_type_detail/domain/entities/room_type_detail_data_entity.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/widgets/spacing/spacing.dart';

class BookingPage extends StatelessWidget {
  BookingPage({super.key, required this.roomTypeDetailDataEntity});
  RoomTypeDetailDataEntity roomTypeDetailDataEntity;
  @override
  Widget build(BuildContext context) {
    final roomType = roomTypeDetailDataEntity.data;
    return Container(
      width: MediaQuery.of(context).size.width, // FULL WIDTH
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Padding(
        padding: EdgeInsets.all(CommonSize.lg),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BookingDetailHeader(),
              SpaceY(),
              BookingInfo(roomTypeDetailDataEntity: roomTypeDetailDataEntity),
              SpaceY(),
              CheckInCheckOutPicker(),
              SpaceY(),
              PriceSummaryCard(
                discount: roomType.discountPercentage,
                price: roomType.unitPrice,
                roomTypeDetailDataEntity: roomTypeDetailDataEntity,
              ),
              SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
