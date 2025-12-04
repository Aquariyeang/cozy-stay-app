class BookingItemEntity {
  final int bookingId;
  final String roomTypeName;
  final String primaryImage;
  final DateTime checkinDate;
  final double ratingStars;
  final double finalPrice;
  final bool isRated;
  final String bookingCode;

  BookingItemEntity({
    required this.bookingId,
    required this.roomTypeName,
    required this.primaryImage,
    required this.checkinDate,
    required this.ratingStars,
    required this.finalPrice,
    required this.isRated,
    required this.bookingCode,
  });
}
