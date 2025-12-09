import 'package:cached_network_image/cached_network_image.dart';
import 'package:cozy_stay/core/utils/constants/images.dart';
import 'package:cozy_stay/core/widgets/icons/svg_icon.dart';
import 'package:cozy_stay/features/room_type_detail/domain/entities/room_type_detail_data_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/widgets/spacing/spacing.dart';

class BookingInfo extends StatelessWidget {
  BookingInfo({super.key, required this.roomTypeDetailDataEntity});
  RoomTypeDetailDataEntity roomTypeDetailDataEntity;
  @override
  Widget build(BuildContext context) {
    final roomType = roomTypeDetailDataEntity.data;
    final images = roomTypeDetailDataEntity.images;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Flexible(
          child: AspectRatio(
            aspectRatio: 1,
            child: CachedNetworkImage(
              imageUrl: images.primary.first.imageUrl,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(left: CommonSize.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(roomType.name, style: context.txt.titleSmall),
                SpaceY(),
                Row(
                  children: [
                    MySvgIcon(
                      assetIcon: IconAsset.bed,
                      size: IconSize.semiNormal,
                    ),
                    SpaceX(),
                    Text("${roomType.numberOfBeds} Beds"),
                  ],
                ),
                SpaceY(),
                Row(
                  children: [
                    MySvgIcon(
                      assetIcon: IconAsset.people,
                      size: IconSize.semiNormal,
                    ),
                    SpaceX(),
                    Text("${roomType.maxGuest} (Max)"),
                  ],
                ),
                SpaceY(),
                Row(
                  children: [
                    MySvgIcon(
                      assetIcon: IconAsset.location,
                      size: IconSize.semiNormal,
                    ),
                    SpaceX(),
                    Flexible(
                      child: Text(
                        roomType.hotel.address.toString(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
