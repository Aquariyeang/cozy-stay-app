import 'package:flutter/cupertino.dart';

import '../../../../core/utils/constants/colors.dart';
import '../../../../core/utils/extensions/text_theme_ext.dart';

class MyRoomTypeItem extends StatelessWidget {
  MyRoomTypeItem({
    super.key,
    this.title,
    required this.icon,
    this.iconColor = MyColor.mazarineBlue,
    this.borderColor = MyColor.grey1,
  });
  Color borderColor;
  Color iconColor;
  String? title;
  Widget icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: MyColor.grey1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          icon,
          SizedBox(width: 12),
          Text(title ?? '', style: context.txt.bodyLarge),
        ],
      ),
    );
  }
}
