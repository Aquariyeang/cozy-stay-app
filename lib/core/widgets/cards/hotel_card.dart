import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/enum.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/widgets/images/rounded_image.dart';
import '../../../../core/widgets/spacing/spacing.dart';
import '../../utils/entities/hotel_entity.dart';

class HotelCard extends StatelessWidget {
  HotelCard({super.key, required this.data, this.onTap});
  HotelEntity data;
  void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    var imageList = data.hotelImages.where((e) => e.imageType == 'profile');
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: CommonSize.md),
        child: Row(
          spacing: CustomSpacing.mediumSpacing,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AspectRatio(
                aspectRatio: 4 / 5,
                child: RoundedImage(
                  borderRadius: RadiusCustom.smRadius,
                  fit: BoxFit.cover,
                  padding: 0,
                  imageType: ImageType.network,
                  image: imageList.first.imageUrl,
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(data.name.toString(), style: context.txt.titleSmall),
                  SpaceY(),
                  Text(data.address.toString()),
                  SpaceY(),
                  Icon(Icons.star, color: MyColor.orange),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
