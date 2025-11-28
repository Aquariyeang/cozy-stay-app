import 'package:cozy_stay/features/hotel_detail/presentation/controller/hotel_detail_controller.dart';
import 'package:cozy_stay/features/hotel_detail/presentation/controller/room_type_controller.dart';
import 'package:cozy_stay/features/hotel_detail/presentation/widgets/room_type_gridview_widget.dart';
import 'package:cozy_stay/features/list_hotels/presentation/widgets/hotel_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import '../widgets/app_bar.dart';
import '../widgets/hotel_header_section.dart';

class HotelDetailPage extends StatelessWidget {
  HotelDetailPage({
    super.key,
    required this.cover,
    required this.profile,
    required this.hotelName,
  });
  final String cover;
  final String profile;
  final String hotelName;
  final roomTypeController = Get.find<RoomTypeController>();
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: roomTypeController.onRefresh,
      child: Scaffold(
        extendBody: true,
        extendBodyBehindAppBar: true,
        appBar: HotelDetailAppBar(controller: roomTypeController),
        body: SingleChildScrollView(
          controller: roomTypeController.scrollingController,
          child: Column(
            children: [
              HotelHeaderSection(
                cover: cover,
                profile: profile,
                hotelName: hotelName,
              ),
              RoomTypeGridviewWidget(controller: roomTypeController),
            ],
          ),
        ),
      ),
    );
  }
}
