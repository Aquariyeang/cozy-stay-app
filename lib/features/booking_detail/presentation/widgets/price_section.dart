import 'package:flutter/cupertino.dart';

import '../../../../core/utils/constants/app_dimensions.dart';
import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';
import '../../domain/entities/booking_detail_entity.dart';

class PriceSection extends StatelessWidget {
  const PriceSection({super.key, required this.bookingDetail});

  final BookingDetailEntity bookingDetail;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: CustomSpacing.smallSpacing,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                children: [
                  Row(
                    spacing: CustomSpacing.mediumSpacing,
                    children: [
                      Text("Discount   :"),
                      Text(
                        "${bookingDetail.bookingRooms.discountPercentage}%",
                        style: context.txt.titleSmall!.apply(
                          color: MyColor.red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  Row(
                    spacing: CustomSpacing.mediumSpacing,
                    children: [
                      Text("Unit Price   :"),
                      Text(
                        "\$${bookingDetail.bookingRooms.unitPrice}",
                        style: context.txt.titleSmall!.apply(
                          color: MyColor.red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                children: [
                  Row(
                    spacing: CustomSpacing.mediumSpacing,
                    children: [
                      Text("Nights   :"),
                      Text(
                        "${bookingDetail.bookingRooms.nights}",
                        style: context.txt.titleSmall!.apply(
                          color: MyColor.red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  Row(
                    spacing: CustomSpacing.mediumSpacing,
                    children: [
                      Text("Total   :"),
                      Text(
                        "\$${bookingDetail.bookingRooms.subtotal}",
                        style: context.txt.titleSmall!.apply(
                          color: MyColor.red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
