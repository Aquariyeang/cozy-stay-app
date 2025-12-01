import 'package:flutter/cupertino.dart';

import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';

class RoomTypePrice extends StatelessWidget {
  const RoomTypePrice({super.key, required this.price});

  final String price;

  @override
  Widget build(BuildContext context) {
    return Text(
      "\$" + price,
      style: context.txt.titleMedium!.apply(color: MyColor.red),
    );
  }
}
