import '../entities/booking_entity.dart';
import '../entities/room_type_entity.dart';

class BookingModel extends BookingEntity {
  BookingModel({
    required int id,
    required int userId,
    required int hotelId,
    required DateTime checkinDate,
    required DateTime checkoutDate,
    required double totalAmount,
    required String status,
    required String expiresAt,
    String? qrCode,
    String? verificationCode,
    required bool isVerified,
    DateTime? verifiedAt,
    required bool isRated,
    required RoomTypeEntity roomType,
  }) : super(
         id: id,
         userId: userId,
         hotelId: hotelId,
         checkinDate: checkinDate,
         checkoutDate: checkoutDate,
         totalAmount: totalAmount,
         status: status,
         expiresAt: expiresAt,
         qrCode: qrCode,
         verificationCode: verificationCode,
         isVerified: isVerified,
         verifiedAt: verifiedAt,
         isRated: isRated,
         roomType: roomType,
       );

  // From JSON
  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'],
      userId: json['user_id'],
      hotelId: json['hotel_id'],
      checkinDate: DateTime.parse(json['checkin_date']),
      checkoutDate: DateTime.parse(json['checkout_date']),
      totalAmount: double.parse(json['total_amount'].toString()),
      status: json['status'],
      expiresAt: json['expires_at'],
      qrCode: json['qr_code'],
      verificationCode: json['verification_code'],
      isVerified: json['is_verified'],
      verifiedAt: json['verified_at'] != null
          ? DateTime.parse(json['verified_at'])
          : null,
      isRated: json['is_rated'],
      roomType: json['room_types'],
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'hotel_id': hotelId,
      'checkin_date': checkinDate.toIso8601String(),
      'checkout_date': checkoutDate.toIso8601String(),
      'total_amount': totalAmount.toStringAsFixed(2),
      'status': status,
      'expires_at': expiresAt,
      'qr_code': qrCode,
      'verification_code': verificationCode,
      'is_verified': isVerified,
      'verified_at': verifiedAt?.toIso8601String(),
      'is_rated': isRated,
    };
  }
}
