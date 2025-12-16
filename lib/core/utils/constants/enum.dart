import 'package:cozy_stay/core/utils/helpers/text_formatter.dart';

enum ImageType { network, memory, asset }

enum LayoutType { primary, secondary }

enum PictureType { PRIMARY, SECONDARY, GENERAL }

enum PaymentMethod { ABA, ACLEDA, PAYPAL }

enum PaymentStatus { idle, verifying, success, failed }

enum BookingStatus { PENDING, COMPLETE, CANCELLED }

BookingStatus stringToBookingStatus(String status) {
  switch (status.toLowerCase()) {
    case "pending":
      return BookingStatus.PENDING;
    case "completed":
      return BookingStatus.COMPLETE;
    case "canceled":
      return BookingStatus.CANCELLED;
    default:
      return BookingStatus.PENDING;
  }
}

String pictureEnumToString(PictureType type) {
  switch (type) {
    case PictureType.PRIMARY:
      return 'primary';
    case PictureType.SECONDARY:
      return 'secondary';
    case PictureType.GENERAL:
      return 'general';
  }
}
