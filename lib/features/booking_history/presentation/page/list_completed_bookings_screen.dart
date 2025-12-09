import 'package:cached_network_image/cached_network_image.dart';
import 'package:cozy_stay/core/utils/constants/app_dimensions.dart';
import 'package:cozy_stay/core/utils/constants/enum.dart';
import 'package:cozy_stay/core/utils/constants/images.dart';
import 'package:cozy_stay/core/utils/constants/shadow.dart';
import 'package:cozy_stay/core/utils/extensions/size_ext.dart';
import 'package:cozy_stay/core/utils/extensions/text_theme_ext.dart';
import 'package:cozy_stay/core/utils/helpers/formatter.dart';
import 'package:cozy_stay/core/widgets/button/primary_button.dart';
import 'package:cozy_stay/core/widgets/button/primary_outline_button.dart';
import 'package:cozy_stay/core/widgets/icons/svg_icon.dart';
import 'package:cozy_stay/core/widgets/images/rounded_image.dart';
import 'package:cozy_stay/core/widgets/spacing/spacing.dart';
import 'package:cozy_stay/features/booking_history/presentation/widgets/card_image.dart';
import 'package:cozy_stay/features/booking_history/presentation/widgets/history_card_info.dart';
import 'package:cozy_stay/features/booking_history/presentation/widgets/view_detail_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';

import '../../../../core/widgets/containers/rounded_container.dart';
import '../../domain/entities/booking_entity.dart';
import '../controllers/booking_history_controller.dart';
import '../widgets/booking_history_card.dart';

class ListCompletedBookingsScreen extends StatelessWidget {
  ListCompletedBookingsScreen({super.key});
  final bookingHistoryController = Get.find<BookingHistoryController>();

  @override
  Widget build(BuildContext context) {
    final List<BookingItemEntity>? item =
        bookingHistoryController.bookingHistory.value.bookings['completed'];

    if (item == null || item.isEmpty) {
      return Center(child: Text('No pending bookings.'));
    }

    if (bookingHistoryController.isLoading.value) {
      return Center(child: CircularProgressIndicator());
    }

    return ListView.builder(
      itemCount: item.length,
      itemBuilder: (context, index) {
        final booking = item[index];
        return BookingHistoryCard(booking: booking, showRating: true);
      },
    );
  }
}
