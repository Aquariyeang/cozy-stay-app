import '../../../../core/utils/models/room_type_model.dart';
import '../../domain/entities/booking_room_entity.dart';

class BookingRoomModel extends BookingRoomEntity {
  BookingRoomModel({
    required super.id,
    required super.bookingId,
    required super.roomId,
    required super.roomTypeId,
    required super.unitPrice,
    required super.nights,
    required super.discountPercentage,
    required super.priceAfterDiscount,
    required super.subtotal,
    required super.roomType,
  });

  factory BookingRoomModel.fromJson(Map<String, dynamic> json) =>
      BookingRoomModel(
        id: json['id'],
        bookingId: json['booking_id'],
        roomId: json['room_id'],
        roomTypeId: json['room_type_id'],
        unitPrice: json['unit_price'],
        nights: json['nights'],
        discountPercentage: json['discount_percentage'],
        priceAfterDiscount: json['price_after_discount'],
        subtotal: json['subtotal'],
        roomType: RoomTypeModel.fromJson(json['room_type']),
      );
}
