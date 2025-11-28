import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../utils/constants/app_dimensions.dart';
import '../../utils/constants/colors.dart';
import '../../utils/constants/enum.dart';
import '../../utils/constants/shadow.dart';
import '../../utils/extensions/text_theme_ext.dart';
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
    this.discount = "",
    required this.hotelImage,
  });
  String title, maxGuest, beds, price, hotelImage;
  String? discount;

  @override
  Widget build(BuildContext context) {
    return MyRoundedContainer(
      padding: PaddingCustom.mdPadding,
      color: MyColor.white,
      boxShadow: MyShadow.cardShadow,
      radius: RadiusCustom.smRadius,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //------------------Room Type Image-----------------//
          RoundedImage(
            padding: 0,
            fit: BoxFit.cover,
            width: double.infinity,
            height: 130,
            imageType: ImageType.network,
            image: hotelImage,
            borderRadius: RadiusCustom.smRadius,
          ),
          SpaceY(),
          //------------------Room Type Name-----------------//
          Text(title, style: context.txt.titleSmall!.apply(fontWeightDelta: 1)),
          //------------------Room Type Max Guest-----------------//
          Row(
            children: [
              Icon(Icons.person_outline_rounded, color: MyColor.blueBerrySoda),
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
              Icon(Icons.bed_rounded, color: MyColor.blueBerrySoda),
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
              MyRoundedContainer(
                radius: RadiusCustom.smRadius,
                padding: EdgeInsets.symmetric(
                  vertical: CommonSize.xs,
                  horizontal: CommonSize.lg,
                ),
                color: MyColor.red.withOpacity(0.2),
                child: Text(
                  "$discount %",
                  style: context.txt.bodyMedium!.apply(
                    color: MyColor.red,
                    fontWeightDelta: 3,
                  ),
                ),
              ),
              //------------------Price-----------------//
              Text(
                "\$" + price,
                style: context.txt.titleSmall!.apply(
                  color: MyColor.red,
                  fontWeightDelta: 2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
    ;
  }
}
