import 'package:cozy_stay/core/utils/entities/room_type_entity.dart';

class BookingEntity {
  final int id;
  final int userId;
  final int hotelId;
  final DateTime checkinDate;
  final DateTime checkoutDate;
  final double totalAmount;
  final String status;
  final String expiresAt;
  final String? qrCode;
  final String? verificationCode;
  final bool isVerified;
  final DateTime? verifiedAt;
  final bool isRated;
  final RoomTypeEntity roomType;

  BookingEntity({
    required this.id,
    required this.userId,
    required this.hotelId,
    required this.checkinDate,
    required this.checkoutDate,
    required this.totalAmount,
    required this.status,
    required this.expiresAt,
    this.qrCode,
    this.verificationCode,
    required this.isVerified,
    this.verifiedAt,
    required this.isRated,
    required this.roomType,
  });
}
