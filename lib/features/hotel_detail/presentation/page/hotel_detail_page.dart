import 'package:cozy_stay/core/utils/constants/colors.dart';
import 'package:cozy_stay/core/utils/constants/navigation_id.dart';
import 'package:cozy_stay/core/widgets/appbars/tool_bar_content_widget.dart';
import 'package:cozy_stay/features/hotel_detail/presentation/controller/hotel_detail_controllers.dart';
import 'package:cozy_stay/features/hotel_detail/presentation/widgets/room_type_gridview_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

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
        appBar: ToolBarContentWidget(
          controller: roomTypeController.toolBar,
          title: hotelName,
          navId: MyNavIDs.home,
        ),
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
