import '../../../../core/utils/models/hotel_model.dart';
import '../../../../core/utils/models/user_model.dart';
import '../../domain/entities/booking_detail_entity.dart';
import 'booking_room_model.dart';

class BookingDetailModel extends BookingDetailEntity {
  BookingDetailModel({
    required super.id,
    required super.bookingCode,
    required super.userId,
    required super.hotelId,
    required super.roomTypeId,
    required super.checkinDate,
    required super.checkoutDate,
    required super.totalAmount,
    required super.status,
    required super.paymentStatus,
    required super.expiresAt,
    required super.qrCode,
    super.verificationCode,
    required super.isVerified,
    super.verifiedAt,
    required super.isRated,
    required super.user,
    required super.bookingRooms,
    required super.hotel,
    required super.bookingDate,
    required super.roomNumber,
  });

  factory BookingDetailModel.fromJson(Map<String, dynamic> json) =>
      BookingDetailModel(
        id: json['id'],
        bookingCode: json['booking_code'],
        userId: json['user_id'],
        hotelId: json['hotel_id'],
        roomTypeId: json['room_type_id'],
        checkinDate: DateTime.parse(json['checkin_date']),
        checkoutDate: DateTime.parse(json['checkout_date']),
        totalAmount: double.parse(json['total_amount']),
        status: json['status'],
        paymentStatus: json['payment_status'],
        expiresAt: DateTime.parse(json['expires_at'] ?? ''),
        qrCode: json['qr_code'] != null ? json['qr_code'] : null,
        verificationCode: json['verification_code'],
        isVerified: json['is_verified'],
        verifiedAt: json['verified_at'] != null
            ? DateTime.parse(json['verified_at'])
            : null,
        bookingDate: DateTime.parse(json['created_at']),
        isRated: json['is_rated'],
        hotel: HotelModel.fromJson(json['hotel']),
        bookingRooms: BookingRoomModel.fromJson(json['booking_rooms']),
        user: UserModel.fromJson(json['user']),
        roomNumber: json['room']['room_number'],
      );
}
