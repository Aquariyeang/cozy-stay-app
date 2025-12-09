import '../entities/booking_entity.dart';

class BookingModel extends BookingEntity {
  BookingModel({
    required super.id,
    required super.userId,
    required super.hotelId,
    required super.checkinDate,
    required super.checkoutDate,
    required super.totalAmount,
    required super.status,
    super.expiresAt,
    super.qrCode,
    super.verificationCode,
    required super.isVerified,
    super.verifiedAt,
    required super.isRated,
    required super.roomTypeId,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: _toInt(json['id']),
      userId: _toInt(json['user_id']),
      hotelId: _toInt(json['hotel_id']),

      checkinDate: _toDate(json['checkin_date']),
      checkoutDate: _toDate(json['checkout_date']),

      totalAmount: _toDouble(json['total_amount']),
      status: json['status'] ?? "",

      expiresAt: _toNullableDate(json['expires_at']),
      qrCode: json['qr_code'],
      verificationCode: json['verification_code'],

      isVerified: json['is_verified'] ?? false,
      verifiedAt: _toNullableDate(json['verified_at']),

      isRated: json['is_rated'] ?? false,
      roomTypeId: _toInt(json['room_type_id']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'hotel_id': hotelId,
      'checkin_date': checkinDate.toIso8601String(),
      'checkout_date': checkoutDate.toIso8601String(),
      'total_amount': totalAmount,
      'status': status,
      'expires_at': expiresAt?.toIso8601String(),
      'qr_code': qrCode,
      'verification_code': verificationCode,
      'is_verified': isVerified,
      'verified_at': verifiedAt?.toIso8601String(),
      'is_rated': isRated,
      'room_type_id': roomTypeId,
    };
  }
}

/// ---------- PARSER HELPERS (SAFE CONVERSIONS) ----------

double _toDouble(dynamic v) {
  if (v == null) return 0.0;
  if (v is double) return v;
  if (v is int) return v.toDouble();
  if (v is String) return double.tryParse(v) ?? 0.0;
  return 0.0;
}

int _toInt(dynamic v) {
  if (v == null) return 0;
  if (v is int) return v;
  if (v is double) return v.toInt();
  if (v is String) return int.tryParse(v) ?? 0;
  return 0;
}

DateTime _toDate(dynamic v) {
  if (v == null) return DateTime.now();
  return DateTime.tryParse(v.toString()) ?? DateTime.now();
}

DateTime? _toNullableDate(dynamic v) {
  if (v == null || v == "") return null;
  return DateTime.tryParse(v.toString());
}
