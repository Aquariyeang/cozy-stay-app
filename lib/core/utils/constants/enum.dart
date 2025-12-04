enum ImageType { network, memory, asset }

enum LayoutType { primary, secondary }

enum PictureType { PRIMARY, SECONDARY, GENERAL }

enum PaymentMethod { ABA, ACLEDA, PAYPAL }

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
