import 'package:cozy_stay/core/utils/entities/hotel_entity.dart';
import 'package:cozy_stay/core/utils/entities/user_entity.dart';

import 'booking_room_entity.dart';

class BookingDetailEntity {
  final int id;
  final String bookingCode;
  final String roomNumber;
  final int userId;
  final int hotelId;
  final int roomTypeId;
  final DateTime checkinDate;
  final DateTime checkoutDate;
  final double totalAmount;
  final String status;
  final String paymentStatus;
  final DateTime? expiresAt;
  final DateTime bookingDate;
  final String? qrCode;
  final String? verificationCode;
  final bool isVerified;
  final DateTime? verifiedAt;
  final bool isRated;
  final HotelEntity hotel;
  final BookingRoomEntity bookingRooms;
  final UserEntity user;

  BookingDetailEntity({
    required this.id,
    required this.bookingCode,
    required this.userId,
    required this.hotelId,
    required this.roomTypeId,
    required this.checkinDate,
    required this.checkoutDate,
    required this.totalAmount,
    required this.status,
    required this.paymentStatus,
    required this.expiresAt,
    this.qrCode,
    this.verificationCode,
    required this.isVerified,
    this.verifiedAt,
    required this.isRated,
    required this.hotel,
    required this.bookingRooms,
    required this.user,
    required this.bookingDate,
    required this.roomNumber,
  });
}
