import 'package:cozy_stay/core/utils/entities/room_type_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/constants/shadow.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../../../core/utils/helpers/helper_functions.dart';
import '../../../../core/widgets/containers/rounded_container.dart';
import '../../../../core/widgets/spacing/spacing.dart';

class PriceSummaryCard extends StatelessWidget {
  PriceSummaryCard({super.key, required this.discount, required this.price});
  final double discount, price;

  @override
  Widget build(BuildContext context) {
    return MyRoundedContainer(
      padding: PaddingCustom.mdPadding,
      color: MyColor.white,
      boxShadow: MyShadow.shadow1,
      child: Column(
        children: [
          discount != 0
              ? Row(
                  children: [
                    Text("Discount   : "),
                    SpaceX(),
                    Text(
                      discount.toString() + "%",
                      style: context.txt.titleMedium!.apply(color: MyColor.red),
                    ),
                  ],
                )
              : SizedBox.shrink(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text("Total           : "),
                  SpaceX(),
                  Text(
                    "\$" +
                        MyHelperFunction.getDiscountPrice(
                          discount,
                          price,
                        ).toString(),
                    style: context.txt.titleMedium!.apply(color: MyColor.red),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {},
                child: Text(
                  "Check Out",
                  style: context.txt.bodyLarge!.apply(color: MyColor.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
