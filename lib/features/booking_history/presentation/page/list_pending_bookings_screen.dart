import 'package:cozy_stay/core/utils/constants/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/entities/booking_entity.dart';
import '../controllers/booking_history_controller.dart';
import '../widgets/booking_history_card.dart';

class ListPendingBookingsScreen extends StatelessWidget {
  ListPendingBookingsScreen({super.key});
  final bookingHistoryController = Get.find<BookingHistoryController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final List<BookingItemEntity>? item =
          bookingHistoryController.bookingHistory.value.bookings['pending'];
      if (item == null || item.isEmpty) {
        return Center(child: Text('No pending bookings.'));
      }
      return Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
        ),
        child: ListView.builder(
          itemCount: item.length,
          itemBuilder: (context, index) {
            final booking = item[index];
            return BookingHistoryCard(booking: booking, showRating: true);
          },
        ),
      );
    });
  }
}
