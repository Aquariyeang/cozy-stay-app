import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/enum.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/widgets/images/rounded_image.dart';
import '../../../../core/widgets/spacing/spacing.dart';
import '../../domain/entities/hotel_enity.dart';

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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RoundedImage(
              width: 100,
              height: 100,
              fit: BoxFit.cover,
              padding: 0,
              imageType: ImageType.network,
              image: imageList.first.imageUrl,
            ),
            SpaceX(),
            Column(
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
          ],
        ),
      ),
    );
  }
}
