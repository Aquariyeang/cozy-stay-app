import 'package:cozy_stay/core/utils/entities/room_type_entity.dart';

class BookingRoomEntity {
  final int id;
  final int bookingId;
  final int roomId;
  final int roomTypeId;
  final String unitPrice;
  final int nights;
  final String discountPercentage;
  final String priceAfterDiscount;
  final String subtotal;
  final RoomTypeEntity roomType;

  BookingRoomEntity({
    required this.id,
    required this.bookingId,
    required this.roomId,
    required this.roomTypeId,
    required this.unitPrice,
    required this.nights,
    required this.discountPercentage,
    required this.priceAfterDiscount,
    required this.subtotal,
    required this.roomType,
  });
}
