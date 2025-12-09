import 'package:cozy_stay/core/bindings/booking_detail_binding.dart';
import 'package:cozy_stay/core/bindings/room_type_detail_binding.dart';
import 'package:cozy_stay/features/booking_detail/presentation/page/booking_detail_page.dart';
import 'package:cozy_stay/features/room_type_detail/presentation/page/room_type_detail_page.dart';
import 'package:cozy_stay/routes/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/routes/default_route.dart';

import '../core/bindings/booking_history_binding.dart';
import '../core/utils/constants/navigation_id.dart';
import '../features/booking_history/presentation/page/booking_history_page.dart';

class BookingRoutes extends StatelessWidget {
  const BookingRoutes({super.key});

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: Get.nestedKey(MyNavIDs.booking),
      initialRoute: MyRoute.booking,
      onGenerateRoute: (setting) {
        switch (setting.name) {
          case MyRoute.booking:
            {
              return GetPageRoute(
                settings: setting,
                binding: BookingHistoryBinding(),
                page: () => BookingHistoryPage(),
              );
            }
          case MyRoute.bookingDetail:
            {
              return GetPageRoute(
                settings: setting,
                binding: BookingDetailBinding(),
                page: () => BookingDetailPage(
                  arguments: setting.arguments as Map<String, dynamic>,
                ),
              );
            }
        }

        return null;
      },
    );
  }
}
