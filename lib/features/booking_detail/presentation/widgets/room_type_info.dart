import 'package:flutter/cupertino.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/enum.dart';
import '../../../../core/utils/constants/images.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/utils/helpers/helper_functions.dart';
import '../../../../core/utils/helpers/text_formatter.dart';
import '../../../../core/widgets/icons/icon_tile.dart';
import '../../../../core/widgets/images/rounded_image.dart';
import '../../../../core/widgets/status/status.dart';
import '../../domain/entities/booking_detail_entity.dart';

class RoomTypeInfo extends StatelessWidget {
  const RoomTypeInfo({
    super.key,
    required this.primaryImage,
    required this.bookingDetail,
  });

  final dynamic primaryImage;
  final BookingDetailEntity bookingDetail;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: CustomSpacing.defaultSpacing,
      children: [
        Expanded(
          child: AspectRatio(
            aspectRatio: 1,
            child: RoundedImage(
              padding: 0,
              borderRadius: RadiusCustom.smRadius,
              fit: BoxFit.cover,
              imageType: ImageType.network,
              image: primaryImage,
            ),
          ),
        ),
        Expanded(
          flex: 2,
          child: Column(
            spacing: CustomSpacing.smallSpacing,
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "${bookingDetail.user.name}",
                    style: context.txt.titleSmall,
                  ),
                  StatusWidget(
                    status: toCapital(
                      bookingDetail.status,
                    ),
                    color:
                    MyHelperFunction.getStatusColor(
                      bookingDetail.status,
                    ),
                  ),
                ],
              ),
              IconTile(
                svgIcon: IconAsset.location,
                title: "${bookingDetail.hotel.address}",
              ),
              IconTile(
                svgIcon: IconAsset.bed,
                title:
                "${bookingDetail.bookingRooms.roomType.numberOfBeds}" +
                    " Beds",
              ),
            ],
          ),
        ),
      ],
    );
  }
}