import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';

import '../../../../core/widgets/containers/rounded_container.dart';
import '../../domain/entities/booking_entity.dart';
import '../controllers/booking_history_controller.dart';
import '../widgets/booking_history_card.dart';

class ListCanceledBookingsScreen extends StatelessWidget {
  ListCanceledBookingsScreen({super.key});
  final bookingHistoryController = Get.find<BookingHistoryController>();

  @override
  Widget build(BuildContext context) {
    final List<BookingItemEntity>? item =
        bookingHistoryController.bookingHistory.value.bookings['canceled'];

    if (item == null || item.isEmpty) {
      return Center(child: Text('No pending bookings.'));
    }

    return ListView.builder(
      itemCount: item.length,
      itemBuilder: (context, index) {
        final booking = item[index];
        return BookingHistoryCard(booking: booking, showRating: false);
      },
    );
  }
}
