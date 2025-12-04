import 'package:flutter/cupertino.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/enum.dart';
import '../../../../core/widgets/images/rounded_image.dart';
import '../../domain/entities/booking_entity.dart';

class CardImage extends StatelessWidget {
  const CardImage({super.key, required this.booking});

  final BookingItemEntity booking;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: AspectRatio(
        aspectRatio: 1,
        child: RoundedImage(
          padding: 0,
          borderRadius: RadiusCustom.mdRadius,
          fit: BoxFit.cover,
          imageType: ImageType.network,
          image: booking.primaryImage,
        ),
      ),
    );
  }
}
