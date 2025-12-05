import 'package:flutter/cupertino.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/utils/helpers/formatter.dart';
import '../../domain/entities/booking_detail_entity.dart';
import 'info_tile.dart';

class UserBookingDetailInfo extends StatelessWidget {
  const UserBookingDetailInfo({super.key, required this.bookingDetail});

  final BookingDetailEntity bookingDetail;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: CustomSpacing.smallSpacing,
      children: [
        InfoTile(
          firstLabel: "Guest Name",
          firstText: bookingDetail.user.name,
          secondLabel: "Email",
          secondText: bookingDetail.user.email,
        ),
        InfoTile(
          firstLabel: "Booking Code",
          firstText: bookingDetail.bookingCode,
          secondLabel: "Booking Date",
          secondText: Formatter.formatDate(bookingDetail.bookingDate),
        ),
        InfoTile(
          firstLabel: "Room Number",
          firstText: bookingDetail.roomNumber,
          secondLabel: "Available For",
          secondText:
              bookingDetail.bookingRooms.roomType.maxGuest.toString() +
              " Poeple (MAX)",
        ),
        InfoTile(
          firstLabel: "Check In",
          firstText: Formatter.formatDate(bookingDetail.checkinDate),
          secondLabel: "Check Out",
          secondText: Formatter.formatDate(bookingDetail.checkoutDate),
        ),
      ],
    );
  }
}
