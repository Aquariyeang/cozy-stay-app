import 'package:cozy_stay/core/utils/constants/images.dart';
import 'package:cozy_stay/core/utils/helpers/helper_functions.dart';
import 'package:cozy_stay/core/widgets/icons/svg_icon.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../utils/constants/app_dimensions.dart';
import '../../utils/constants/colors.dart';
import '../../utils/constants/enum.dart';
import '../../utils/constants/shadow.dart';
import '../../utils/extensions/text_theme_ext.dart';
import '../../utils/helpers/text_formatter.dart';
import '../containers/rounded_container.dart';
import '../images/rounded_image.dart';
import '../spacing/spacing.dart';

class RoomCard extends StatelessWidget {
  RoomCard({
    super.key,
    required this.title,
    required this.maxGuest,
    required this.beds,
    required this.price,
    required this.discount,
    required this.hotelImage,
    this.onTap,
  });
  String title, maxGuest, beds, hotelImage;
  double discount, price;
  void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final priceText = price.toStringAsFixed(2);
    final discountPrice = price - (price * discount / 100);

    return GestureDetector(
      onTap: onTap,
      child: MyRoundedContainer(
        padding: PaddingCustom.mdPadding,
        color: Theme.of(context).cardColor,
        radius: RadiusCustom.lgRadius,
        boxShadow: MyHelperFunction.isDarkMode(context)
            ? null
            : MyShadow.cardShadow,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //------------------Room Type Image-----------------//
            AspectRatio(
              aspectRatio: 5 / 4,
              child: RoundedImage(
                padding: 0,
                fit: BoxFit.cover,
                width: double.infinity,
                imageType: ImageType.network,
                image: hotelImage,
                borderRadius: RadiusCustom.smRadius,
              ),
            ),
            SpaceY(),
            //------------------Room Type Name-----------------//
            Text(
              toCapital(title),
              style: context.txt.titleSmall!.apply(fontWeightDelta: 1),
            ),
            //------------------Room Type Max Guest-----------------//
            Row(
              children: [
                MySvgIcon(
                  assetIcon: IconAsset.people,
                  color: MyColor.blueBerrySoda,
                ),
                SpaceX(),
                Text(
                  "Max Guest : $maxGuest",
                  style: context.txt.bodyMedium!.apply(
                    color: MyColor.blueBerrySoda,
                  ),
                ),
              ],
            ),

            //------------------Room Type Beds-----------------//
            Row(
              children: [
                MySvgIcon(
                  assetIcon: IconAsset.bed,
                  color: MyColor.blueBerrySoda,
                ),
                SpaceX(),
                Text(
                  "$beds Beds",
                  style: context.txt.bodyMedium!.apply(
                    color: MyColor.blueBerrySoda,
                  ),
                ),
              ],
            ),
            SpaceY(),
            //------------------Room Type Price-----------------//
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                //------------------Discount-----------------//
                discount != 0
                    ? Flexible(
                        child: MyRoundedContainer(
                          radius: RadiusCustom.smRadius,
                          padding: EdgeInsets.symmetric(
                            vertical: CommonSize.xs,
                            horizontal: CommonSize.lg,
                          ),
                          color: MyColor.red.withOpacity(0.2),
                          child: Text(
                            "${discount.toStringAsFixed(0)}% Off",
                            style: context.txt.bodyMedium!.apply(
                              color: MyColor.red,
                              fontWeightDelta: 3,
                            ),
                          ),
                        ),
                      )
                    : SizedBox(),
                //------------------Price-----------------//
                discount != 0
                    ? Column(
                        children: [
                          Text(
                            "\$ $priceText",
                            style: context.txt.bodySmall!.apply(
                              color: MyColor.red,
                              fontWeightDelta: 2,
                              decoration: TextDecoration.lineThrough,
                              decorationStyle: TextDecorationStyle.solid,
                            ),
                          ),
                          Text(
                            "\$$discountPrice",
                            style: context.txt.titleSmall!.apply(
                              color: MyColor.red,
                              fontWeightDelta: 2,
                            ),
                          ),
                        ],
                      )
                    : Text(
                        "\$ $priceText",
                        style: context.txt.titleSmall!.apply(
                          color: MyColor.red,
                          fontWeightDelta: 2,
                        ),
                      ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
